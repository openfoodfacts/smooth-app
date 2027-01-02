import 'dart:async';
import 'dart:io' show Directory;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:rive/rive.dart' show File, FileLoader;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/continuous_scan_model.dart';
import 'package:smooth_app/data_models/news_feed/newsfeed_model.dart';
import 'package:smooth_app/data_models/news_feed/newsfeed_provider.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/up_to_date_product_list_provider.dart';
import 'package:smooth_app/data_models/up_to_date_product_provider.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/database/dao_product_list.dart';
import 'package:smooth_app/database/dao_string_list.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/helpers/app_localizations_delegates.dart';
import 'package:smooth_app/helpers/camera_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/app_review.dart';
import 'package:smooth_app/pages/navigator/app_navigator.dart';
import 'package:smooth_app/pages/onboarding/onboarding_flow_navigator.dart';
import 'package:smooth_app/pages/page_manager.dart';
import 'package:smooth_app/pages/scan/carousel/main_card/scan_main_card.dart';
import 'package:smooth_app/pages/scan/carousel/main_card/top_card/scan_search_card.dart';
import 'package:smooth_app/pages/search/search_page.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/smooth_theme.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/smooth_navigation_bar.dart';
import 'package:smooth_app/widgets/tab_navigator.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../tests_utils/local_database_mock.dart';
import '../tests_utils/mocks.dart';

/// No news, and no attempt to download them.
class _NoNewsProvider extends AppNewsProvider {
  _NoNewsProvider(super.preferences);

  @override
  Future<void> loadLatestNews({bool forceUpdate = false}) async {}
}

/// A news that is much longer than the screen.
class _LongNewsProvider extends _NoNewsProvider {
  _LongNewsProvider(super.preferences);

  static final AppNewsItem _news = AppNewsItem(
    id: 'news',
    title: 'title',
    message: 'A long message. ' * 200,
    url: 'https://example.com',
  );

  @override
  AppNewsState get state => AppNewsStateLoaded(
    AppNews(
      news: AppNewsList(<String, AppNewsItem>{'news': _news}),
      feed: AppNewsFeed(<AppNewsFeedItem>[AppNewsFeedItem(news: _news)]),
    ),
    DateTime.now(),
  );
}

/// The animations never load.
class _NoRiveFile implements FileLoader {
  @override
  Future<File> file() => Completer<File>().future;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Several products were already scanned, and are still loading.
class _FakeScanModel extends ContinuousScanModel {
  @override
  List<String> getBarcodes() => <String>['1111', '2222', '3333', '4444'];

  @override
  ScannedProductState? getBarcodeState(String barcode) =>
      ScannedProductState.LOADING;
}

class _FakeLocalDatabase extends MockLocalDatabase {
  @override
  late final UpToDateProductProvider upToDate = UpToDateProductProvider(this);

  @override
  late final UpToDateProductListProvider upToDateProductList =
      UpToDateProductListProvider(this);
}

void main() {
  VisibilityDetectorController.instance.updateInterval = Duration.zero;

  late Directory directory;
  late UserPreferences userPreferences;
  late ContinuousScanModel scanModel;

  setUp(() => scanModel = _FakeScanModel());

  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('page_manager_test');
    Hive.init(directory.path);
    final LocalDatabase localDatabase = _FakeLocalDatabase();
    final DaoProductList daoProductList = DaoProductList(localDatabase);
    daoProductList.registerAdapter();
    await daoProductList.init();
    await DaoStringList(localDatabase).init();

    SharedPreferences.setMockInitialValues(<String, Object>{
      ...mockSharedPreferences(),
      'lastVisitedOnboardingPage': OnboardingPage.ONBOARDING_COMPLETE.index,
    });
    userPreferences = await UserPreferences.getUserPreferences();
    await ProductQuery.setCountry(userPreferences, 'fr');
    await mockMatomo();

    // A device without a camera: the Scan tab only displays the carousel
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    await CameraHelper.init();
    debugDefaultTargetPlatformOverride = null;
  });

  tearDownAll(() async {
    await Hive.close();
    Hive.resetAdapters();
    await directory.delete(recursive: true);
  });

  /// Opens the app on the Scan tab.
  Future<void> pumpApp(WidgetTester tester, {bool longNews = false}) async {
    tester.view.physicalSize = const Size(400.0, 800.0);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final ThemeProvider themeProvider = ThemeProvider(userPreferences);
    final ColorProvider colorProvider = ColorProvider(userPreferences);
    final TextContrastProvider contrastProvider = TextContrastProvider(
      userPreferences,
    );
    await tester.pumpWidget(
      MultiProvider(
        providers: <SingleChildWidget>[
          ChangeNotifierProvider<UserPreferences>.value(value: userPreferences),
          ChangeNotifierProvider<ProductPreferences>(
            create: (_) => ProductPreferences(
              ProductPreferencesSelection(
                setImportance: userPreferences.setImportance,
                getImportance: userPreferences.getImportance,
                notify: () {},
              ),
            ),
          ),
          ChangeNotifierProvider<UserManagementProvider>(
            create: (_) => UserManagementProvider(),
          ),
          ChangeNotifierProvider<LocalDatabase>(
            create: (_) => _FakeLocalDatabase(),
          ),
          ChangeNotifierProvider<ThemeProvider>.value(value: themeProvider),
          ChangeNotifierProvider<ContinuousScanModel>.value(value: scanModel),
          Provider<FileLoader>.value(value: _NoRiveFile()),
          ChangeNotifierProvider<AppNewsProvider>(
            create: (_) => longNews
                ? _LongNewsProvider(userPreferences)
                : _NoNewsProvider(userPreferences),
          ),
          ChangeNotifierProvider<AppReviewProvider>(
            create: (_) => AppReviewProvider(userPreferences),
          ),
        ],
        child: AppNavigator(
          child: Builder(
            builder: (BuildContext context) => MaterialApp.router(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              theme: SmoothTheme.getThemeData(
                Brightness.light,
                themeProvider,
                () => colorProvider,
                () => contrastProvider,
              ),
              routerConfig: AppNavigator.of(context).router,
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    // The router is shared: close what the previous test opened
    AppNavigator.of(
      tester.element(find.byType(PageManager, skipOffstage: false)),
    ).clearStack();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> waitForPage(WidgetTester tester) async {
    // Frame by frame: the focus is requested at the end of the animation
    for (int i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> tapTab(WidgetTester tester, String label) async {
    await tester.tap(
      find.descendant(
        of: find.byType(SmoothNavigationBar),
        matching: find.text(label),
      ),
    );
    await waitForPage(tester);
  }

  testWidgets('Scan, when already there, opens the search with the keyboard', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester);
    expect(find.byType(SearchPage), findsNothing);

    await tapTab(tester, 'Scan');
    expect(find.byType(SearchPage), findsOneWidget);
    expect(tester.testTextInput.isVisible, isTrue);
  });

  testWidgets('Scan, after having scanned products, opens it too', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester);
    scanModel.lastConsultedBarcode = '4444';
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(ScanSearchCard), findsNothing);

    await tapTab(tester, 'Scan');
    expect(find.byType(SearchPage), findsOneWidget);
    expect(tester.testTextInput.isVisible, isTrue);
  });

  testWidgets('Scan, with the news scrolled down, opens it too', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester, longNews: true);
    final Finder card = find.byType(ScanSearchCard, skipOffstage: false);
    expect(card, findsOneWidget);
    // Far enough for the search card not to be built anymore
    await tester.drag(find.byType(ScanMainCard), const Offset(0.0, -1200.0));
    await tester.pump(const Duration(seconds: 1));
    expect(card, findsNothing);

    await tapTab(tester, 'Scan');
    expect(find.byType(SearchPage), findsOneWidget);
    expect(tester.testTextInput.isVisible, isTrue);
  });

  testWidgets('Scan, from another tab, only goes to the tab', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester);

    await tapTab(tester, 'Lists');
    await tapTab(tester, 'Scan');
    expect(find.byType(SearchPage), findsNothing);
  });

  testWidgets('Scan, with a page opened in the tab, only closes the page', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester);
    final NavigatorState navigator = tester.state<NavigatorState>(
      find.descendant(
        of: find.byWidgetPredicate(
          (Widget widget) =>
              widget is TabNavigator &&
              widget.tabItem == BottomNavigationTab.Scan,
        ),
        matching: find.byType(Navigator),
      ),
    );
    navigator.push<void>(
      MaterialPageRoute<void>(builder: (_) => const Text('page in the tab')),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('page in the tab'), findsOneWidget);

    await tapTab(tester, 'Scan');
    expect(find.text('page in the tab'), findsNothing);
    expect(find.byType(SearchPage), findsNothing);
  });
}
