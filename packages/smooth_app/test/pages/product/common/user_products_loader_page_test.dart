import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/helpers/app_localizations_delegates.dart';
import 'package:smooth_app/pages/navigator/error_page.dart';
import 'package:smooth_app/pages/product/common/user_products_loader_page.dart';
import 'package:smooth_app/query/paged_user_product_query.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/smooth_theme.dart';
import 'package:smooth_app/themes/theme_provider.dart';

import '../../../tests_utils/mocks.dart';

class _TestUserManagementProvider extends UserManagementProvider {
  void setUser(User? user) {
    OpenFoodAPIConfiguration.globalUser = user;
    notifyListeners();
  }
}

void main() {
  const User userA = User(userId: 'user_a', password: 'pw_a');
  const User userB = User(userId: 'user_b', password: 'pw_b');

  late UserPreferences userPreferences;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    userPreferences = await UserPreferences.getUserPreferences();
  });

  tearDown(() {
    OpenFoodAPIConfiguration.globalUser = null;
  });

  Widget wrap({
    required _TestUserManagementProvider userProvider,
    Widget? home,
    GoRouter? router,
  }) {
    final ThemeProvider themeProvider = ThemeProvider(userPreferences);
    final ColorProvider colorProvider = ColorProvider(userPreferences);
    final TextContrastProvider textContrastProvider = TextContrastProvider(
      userPreferences,
    );
    final ThemeData themeData = SmoothTheme.getThemeData(
      Brightness.light,
      themeProvider,
      () => colorProvider,
      () => textContrastProvider,
    );

    final Widget app = router != null
        ? MaterialApp.router(
            localizationsDelegates: appLocalizationsDelegates,
            theme: themeData,
            routerConfig: router,
          )
        : MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            theme: themeData,
            home: home,
          );

    return MultiProvider(
      providers: <ChangeNotifierProvider<ChangeNotifier>>[
        ChangeNotifierProvider<UserManagementProvider>.value(
          value: userProvider,
        ),
        ChangeNotifierProvider<ThemeProvider>.value(value: themeProvider),
        ChangeNotifierProvider<ColorProvider>.value(value: colorProvider),
        ChangeNotifierProvider<TextContrastProvider>.value(
          value: textContrastProvider,
        ),
      ],
      child: app,
    );
  }

  group('UserProductsLoaderPage', () {
    testWidgets(
      'recreates loader when switching GoRouter route from CONTRIBUTOR to PHOTOGRAPHER',
      (WidgetTester tester) async {
        OpenFoodAPIConfiguration.globalUser = userA;
        final _TestUserManagementProvider userProvider =
            _TestUserManagementProvider();
        final List<(String, UserSearchType, String)> calls =
            <(String, UserSearchType, String)>[];

        final GoRouter router = GoRouter(
          initialLocation: '/_user_products/CONTRIBUTOR',
          routes: <RouteBase>[
            GoRoute(
              path: '/_user_products/:type',
              builder: (BuildContext context, GoRouterState state) {
                final UserSearchType type = UserSearchType.values.byName(
                  state.pathParameters['type']!,
                );
                return UserProductsLoaderPage(
                  key: ValueKey<UserSearchType>(type),
                  type: type,
                  pageLoader:
                      ({
                        required BuildContext context,
                        required String userId,
                        required UserSearchType type,
                        required String title,
                      }) async {
                        calls.add((userId, type, title));
                        return Text('${type.name}:$title');
                      },
                );
              },
            ),
          ],
        );

        await tester.pumpWidget(
          wrap(userProvider: userProvider, router: router),
        );
        await tester.pumpAndSettle();

        expect(calls, hasLength(1));
        expect(calls[0].$1, userA.userId);
        expect(calls[0].$2, UserSearchType.CONTRIBUTOR);
        expect(find.text('CONTRIBUTOR:${calls[0].$3}'), findsOneWidget);

        router.go('/_user_products/PHOTOGRAPHER');
        await tester.pumpAndSettle();

        expect(calls, hasLength(2));
        expect(calls[1].$1, userA.userId);
        expect(calls[1].$2, UserSearchType.PHOTOGRAPHER);
        expect(calls[1].$3, isNot(equals(calls[0].$3)));
        expect(find.text('PHOTOGRAPHER:${calls[1].$3}'), findsOneWidget);
        expect(find.text('CONTRIBUTOR:${calls[0].$3}'), findsNothing);
      },
    );

    testWidgets(
      'ignores rebuilds with the same type and does not duplicate requests',
      (WidgetTester tester) async {
        OpenFoodAPIConfiguration.globalUser = userA;
        final _TestUserManagementProvider userProvider =
            _TestUserManagementProvider();
        int calls = 0;

        Future<Widget> loader({
          required BuildContext context,
          required String userId,
          required UserSearchType type,
          required String title,
        }) async {
          calls++;
          return Text('${type.name}:$userId');
        }

        await tester.pumpWidget(
          wrap(
            userProvider: userProvider,
            home: UserProductsLoaderPage(
              type: UserSearchType.CONTRIBUTOR,
              pageLoader: loader,
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(calls, 1);

        await tester.pumpWidget(
          wrap(
            userProvider: userProvider,
            home: UserProductsLoaderPage(
              type: UserSearchType.CONTRIBUTOR,
              pageLoader: loader,
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(calls, 1);
      },
    );

    testWidgets(
      'reloads on direct type update and discards a stale in-flight future',
      (WidgetTester tester) async {
        OpenFoodAPIConfiguration.globalUser = userA;
        final _TestUserManagementProvider userProvider =
            _TestUserManagementProvider();
        final Completer<Widget> contributorCompleter = Completer<Widget>();
        final Completer<Widget> photographerCompleter = Completer<Widget>();

        Future<Widget> loader({
          required BuildContext context,
          required String userId,
          required UserSearchType type,
          required String title,
        }) => type == UserSearchType.CONTRIBUTOR
            ? contributorCompleter.future
            : photographerCompleter.future;

        await tester.pumpWidget(
          wrap(
            userProvider: userProvider,
            home: UserProductsLoaderPage(
              type: UserSearchType.CONTRIBUTOR,
              pageLoader: loader,
            ),
          ),
        );
        await tester.pump();

        // Update type without changing key while the first load is in flight.
        await tester.pumpWidget(
          wrap(
            userProvider: userProvider,
            home: UserProductsLoaderPage(
              type: UserSearchType.PHOTOGRAPHER,
              pageLoader: loader,
            ),
          ),
        );
        await tester.pump();

        // Resolve the stale contributor request first; it must not appear.
        contributorCompleter.complete(const Text('stale-contributor'));
        await tester.pump();
        expect(find.text('stale-contributor'), findsNothing);

        photographerCompleter.complete(const Text('fresh-photographer'));
        await tester.pump();
        expect(find.text('fresh-photographer'), findsOneWidget);
      },
    );

    testWidgets(
      'shows ErrorPage instead of stale list if session is invalidated mid-load',
      (WidgetTester tester) async {
        OpenFoodAPIConfiguration.globalUser = userA;
        final _TestUserManagementProvider userProvider =
            _TestUserManagementProvider();
        final Completer<Widget> completer = Completer<Widget>();

        await tester.pumpWidget(
          wrap(
            userProvider: userProvider,
            home: UserProductsLoaderPage(
              type: UserSearchType.CONTRIBUTOR,
              pageLoader: ({
                required BuildContext context,
                required String userId,
                required UserSearchType type,
                required String title,
              }) => completer.future,
            ),
          ),
        );
        await tester.pump();

        // Simulate unawaited checkUserLoginValidity() clearing globalUser
        // without notifying the provider tree.
        OpenFoodAPIConfiguration.globalUser = null;
        completer.complete(const Text('stale-user-a-list'));
        await tester.pump();

        expect(find.text('stale-user-a-list'), findsNothing);
        expect(find.byType(ErrorPage), findsOneWidget);
      },
    );

    testWidgets(
      'shows ErrorPage when UserManagementProvider switches account or logs out',
      (WidgetTester tester) async {
        OpenFoodAPIConfiguration.globalUser = userA;
        final _TestUserManagementProvider userProvider =
            _TestUserManagementProvider();

        await tester.pumpWidget(
          wrap(
            userProvider: userProvider,
            home: UserProductsLoaderPage(
              type: UserSearchType.CONTRIBUTOR,
              pageLoader: ({
                required BuildContext context,
                required String userId,
                required UserSearchType type,
                required String title,
              }) async => Text('list-$userId'),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('list-user_a'), findsOneWidget);

        userProvider.setUser(userB);
        await tester.pump();
        expect(find.text('list-user_a'), findsNothing);
        expect(find.byType(ErrorPage), findsOneWidget);

        userProvider.setUser(null);
        await tester.pump();
        expect(find.text('list-user_a'), findsNothing);
        expect(find.byType(ErrorPage), findsOneWidget);
      },
    );

    testWidgets(
      'shows ErrorPage immediately when logged out or when loader fails',
      (WidgetTester tester) async {
        final _TestUserManagementProvider userProvider =
            _TestUserManagementProvider();
        int calls = 0;

        OpenFoodAPIConfiguration.globalUser = null;
        await tester.pumpWidget(
          wrap(
            userProvider: userProvider,
            home: UserProductsLoaderPage(
              type: UserSearchType.CONTRIBUTOR,
              pageLoader:
                  ({
                    required BuildContext context,
                    required String userId,
                    required UserSearchType type,
                    required String title,
                  }) async {
                    calls++;
                    return const Text('unexpected');
                  },
            ),
          ),
        );
        await tester.pump();
        expect(calls, 0);
        expect(find.byType(ErrorPage), findsOneWidget);

        OpenFoodAPIConfiguration.globalUser = userA;
        final Completer<Widget> failingCompleter = Completer<Widget>();
        await tester.pumpWidget(
          wrap(
            userProvider: userProvider,
            home: UserProductsLoaderPage(
              key: const ValueKey<String>('failing'),
              type: UserSearchType.PHOTOGRAPHER,
              pageLoader: ({
                required BuildContext context,
                required String userId,
                required UserSearchType type,
                required String title,
              }) => failingCompleter.future,
            ),
          ),
        );
        failingCompleter.completeError(Exception('boom'));
        await tester.pump();
        expect(find.byType(ErrorPage), findsOneWidget);
      },
    );
  });
}
