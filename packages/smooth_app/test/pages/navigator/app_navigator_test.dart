import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/pages/navigator/app_navigator.dart';
import 'package:smooth_app/pages/onboarding/onboarding_flow_navigator.dart';
import 'package:smooth_app/query/product_query.dart';

import '../../tests_utils/mocks.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    await mockMatomo();
  });

  test('AppRoutes.HUNGER_GAMES matches internal route path', () {
    expect(AppRoutes.HUNGER_GAMES, '/_hunger_games');
  });

  testWidgets('deep link /hunger-games redirects to AppRoutes.HUNGER_GAMES', (
    WidgetTester tester,
  ) async {
    final UserPreferences userPreferences =
        await UserPreferences.getUserPreferences();
    await ProductQuery.setCountry(userPreferences, 'fr');
    await userPreferences.setLastVisitedOnboardingPage(
      OnboardingPage.ONBOARDING_COMPLETE,
    );
    final AppNavigator appNavigator = AppNavigator(
      child: const SizedBox.shrink(),
    );
    final GoRouter router = appNavigator.router as GoRouter;

    await tester.pumpWidget(
      ChangeNotifierProvider<UserPreferences>.value(
        value: userPreferences,
        child: Builder(
          builder: (BuildContext context) {
            final bool hasHungerGamesRoute = router.configuration.routes
                .whereType<GoRoute>()
                .expand((GoRoute r) => r.routes)
                .whereType<GoRoute>()
                .any((GoRoute r) => r.path == '_hunger_games');
            expect(hasHungerGamesRoute, isTrue);

            final RouteMatchList redirected = router.configuration.redirect(
              context,
              router.configuration.findMatch(
                Uri.parse('/hunger-games'),
              ),
              redirectHistory: <RouteMatchList>[],
            ) as RouteMatchList;
            expect(redirected.uri.path, '/_hunger_games');
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  });
}
