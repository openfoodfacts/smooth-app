import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/pages/product/product_page/header/product_page_tabs.dart';
import 'package:smooth_app/pages/product/product_page/header/product_page_tabs_order.dart';
import 'package:smooth_app/pages/product/product_page/header/product_page_tabs_settings.dart';
import 'package:smooth_app/pages/product/product_page/product_page_tab_controller.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';

import '../../tests_utils/mocks.dart';

void main() {
  late UserPreferences userPreferences;
  late ProductPreferences productPreferences;
  late ThemeProvider themeProvider;
  late ColorProvider colorProvider;
  late TextContrastProvider textContrastProvider;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    userPreferences = await UserPreferences.getUserPreferences();
    productPreferences = ProductPreferences(
      ProductPreferencesSelection(
        setImportance: userPreferences.setImportance,
        getImportance: userPreferences.getImportance,
        notify: () => productPreferences.notifyListeners(),
      ),
    );
    await productPreferences.init(PlatformAssetBundle());
    await userPreferences.init(productPreferences);
    await ProductQuery.setCountry(userPreferences, 'fr');
    themeProvider = ThemeProvider(userPreferences);
    colorProvider = ColorProvider(userPreferences);
    textContrastProvider = TextContrastProvider(userPreferences);
  });

  late List<ProductPageTab> tabs;
  late TabController controller;

  Widget wrap(
    Product product, {
    Widget Function(List<ProductPageTab>, TabController)? childBuilder,
  }) => MockSmoothApp(
    userPreferences,
    UserManagementProvider(),
    productPreferences,
    themeProvider,
    textContrastProvider,
    colorProvider,
    Material(
      child: ProductPageTabController(
        product: product,
        childBuilder: (List<ProductPageTab> t, TabController c) {
          tabs = t;
          controller = c;
          if (childBuilder != null) {
            return childBuilder(t, c);
          }
          return Column(
            children: <Widget>[
              ProductPageTabsSettingsButton(t),
              // Every tab suffix is mounted: they start network futures that
              // would otherwise end unhandled.
              for (final ProductPageTab tab in t) ?tab.suffix,
              Expanded(
                child: TabBarView(
                  controller: c,
                  children: t
                      .map((ProductPageTab tab) => const SizedBox.expand())
                      .toList(),
                ),
              ),
            ],
          );
        },
      ),
    ),
  );

  Product product() => Product(barcode: '0000000000000');

  tearDown(() => userPreferences.setProductPageTabs(<String>[]));

  List<String> tabIds() =>
      tabs.map((ProductPageTab tab) => tab.id).toList(growable: false);

  group('order', () {
    const List<String> defaultOrder = <String>[
      'for_me',
      'health_card',
      'environment_card',
      'prices',
      'folksonomy',
    ];

    test('a tab that is not in the saved order stays after its neighbor', () {
      expect(
        ProductPageTabsOrder.merge(<String>[
          'prices',
          'folksonomy',
          'for_me',
        ], defaultOrder),
        <String>[
          'prices',
          'folksonomy',
          'for_me',
          'health_card',
          'environment_card',
        ],
      );
      expect(
        ProductPageTabsOrder.merge(<String>['prices'], defaultOrder),
        defaultOrder,
      );
    });

    test('a complete order is unchanged', () {
      final List<String> order = defaultOrder.reversed.toList();
      expect(ProductPageTabsOrder.merge(order, defaultOrder), order);
    });

    test('the simplified panels have the same order as the standard ones', () {
      ProductPageTab tab(String id, int position) => ProductPageTab(
        id: id,
        labelBuilder: (_) => id,
        builder: (_, _) => const SizedBox(),
      )..defaultPosition = position;
      expect(
        ProductPageTabsOrder.sort(
          <ProductPageTab>[tab('for_me', 0), tab('health_card_simplified', 1)],
          <String>['health_card', 'for_me'],
        ).map((ProductPageTab tab) => tab.id),
        <String>['health_card_simplified', 'for_me'],
      );
    });
  });

  testWidgets('a new order is displayed at once, with the same selected tab', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(wrap(product()));
    await tester.pumpAndSettle();
    controller.animateTo(1);
    await tester.pumpAndSettle();
    expect(tabs[controller.index].id, 'prices');
    final Set<ProductPageTab> before = tabs.toSet();

    await userPreferences.setProductPageTabs(<String>[
      'folksonomy',
      'for_me',
      'prices',
    ]);
    await tester.pumpAndSettle();

    expect(tabIds(), <String>['folksonomy', 'for_me', 'prices']);
    expect(tabs[controller.index].id, 'prices');
    // Same tabs: their counters are not downloaded again.
    expect(tabs.toSet(), before);
  });

  testWidgets('the settings button stays after the last tab', (
    WidgetTester tester,
  ) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(320, 800);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      wrap(
        product(),
        childBuilder: (List<ProductPageTab> t, TabController c) =>
            CustomScrollView(
              slivers: <Widget>[ProductPageTabBar(tabController: c, tabs: t)],
            ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.drag(find.byType(TabBar), const Offset(-1000, 0));
    await tester.pumpAndSettle();
    final Finder button = find.byType(ProductPageTabsSettingsButton);
    expect(
      tester.getRect(button).left,
      greaterThan(tester.getRect(find.text('Folksonomy')).right),
    );

    // The tabs go back to the start, where the selected tab is.
    await userPreferences.setProductPageTabs(<String>[
      'for_me',
      'folksonomy',
      'prices',
    ]);
    await tester.pumpAndSettle();
    expect(tester.getRect(find.text('For me')).left, greaterThan(0));
    expect(button, findsNothing);
  });

  group('settings', () {
    Future<void> openSettings(WidgetTester tester) async {
      await tester.pumpWidget(wrap(product()));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(ProductPageTabsSettingsButton));
      await tester.pumpAndSettle();
      expect(find.text('Edit tabs'), findsOneWidget);
    }

    testWidgets('move a tab, then restore the default order', (
      WidgetTester tester,
    ) async {
      await openSettings(tester);

      await tester.tap(find.byTooltip('Move up').at(2));
      await tester.pumpAndSettle();
      expect(tabIds(), <String>['for_me', 'folksonomy', 'prices']);
      expect(userPreferences.productPageTabs, tabIds());

      await tester.tap(find.byTooltip('Move down').first);
      await tester.pumpAndSettle();
      expect(tabIds(), <String>['folksonomy', 'for_me', 'prices']);

      await tester.tap(find.text('Restore the default order'));
      await tester.pumpAndSettle();
      expect(tabIds(), <String>['for_me', 'prices', 'folksonomy']);
      expect(userPreferences.productPageTabs, isEmpty);
    });

    testWidgets('the first tab cannot move up, nor the last one down', (
      WidgetTester tester,
    ) async {
      await openSettings(tester);

      await tester.tap(find.byTooltip('Move up').first);
      await tester.tap(find.byTooltip('Move down').last);
      await tester.pumpAndSettle();

      expect(userPreferences.productPageTabs, isEmpty);
    });

    testWidgets('fast taps keep all the tabs visible', (
      WidgetTester tester,
    ) async {
      await openSettings(tester);

      final Offset moveUp = tester.getCenter(find.byTooltip('Move up').at(1));
      for (int i = 0; i < 3; i++) {
        await tester.tapAt(moveUp);
        await tester.pump(const Duration(milliseconds: 50));
      }
      await tester.pumpAndSettle();

      expect(tabIds().toSet(), <String>{'for_me', 'prices', 'folksonomy'});
      for (final String label in <String>['For me', 'Prices', 'Folksonomy']) {
        expect(find.text(label), findsOneWidget);
      }
      expect(
        tester
            .widgetList<Opacity>(find.byType(Opacity))
            .where((Opacity widget) => widget.opacity == 0),
        isEmpty,
      );
    });

    testWidgets('moving another tab during the animation', (
      WidgetTester tester,
    ) async {
      await openSettings(tester);

      final Offset second = tester.getCenter(find.byTooltip('Move up').at(1));
      final Offset third = tester.getCenter(find.byTooltip('Move up').at(2));
      await tester.tapAt(second);
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pump(const Duration(milliseconds: 50));
      await tester.tapAt(third);
      await tester.pumpAndSettle();

      final List<String> order = tabIds();
      expect(userPreferences.productPageTabs, order);
      const Map<String, String> labels = <String, String>{
        'for_me': 'For me',
        'prices': 'Prices',
        'folksonomy': 'Folksonomy',
      };
      final List<String> displayed = labels.keys.toList()
        ..sort(
          (String a, String b) => tester
              .getTopLeft(find.text(labels[a]!))
              .dy
              .compareTo(tester.getTopLeft(find.text(labels[b]!)).dy),
        );
      expect(displayed, order);
      expect(
        tester
            .widgetList<Opacity>(find.byType(Opacity))
            .where((Opacity widget) => widget.opacity == 0),
        isEmpty,
      );
    });

    testWidgets('the buttons can be activated by a screen reader', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      bool canTap(Finder finder) => tester
          .getSemantics(finder)
          .getSemanticsData()
          .hasAction(SemanticsAction.tap);

      await tester.pumpWidget(wrap(product()));
      await tester.pumpAndSettle();
      expect(canTap(find.bySemanticsLabel('Reorder tabs')), isTrue);

      await tester.tap(find.byType(ProductPageTabsSettingsButton));
      await tester.pumpAndSettle();
      expect(canTap(find.bySemanticsLabel('Move up').first), isFalse);
      expect(canTap(find.bySemanticsLabel('Move up').last), isTrue);
      expect(canTap(find.bySemanticsLabel('Move down').first), isTrue);
      handle.dispose();
    });

    testWidgets('the order of the tabs of other products can be restored', (
      WidgetTester tester,
    ) async {
      await userPreferences.setProductPageTabs(<String>[
        'environment_card',
        'for_me',
        'health_card',
        'prices',
        'folksonomy',
      ]);
      await openSettings(tester);

      await tester.tap(find.text('Restore the default order'));
      await tester.pumpAndSettle();
      expect(userPreferences.productPageTabs, isEmpty);
    });

    testWidgets('the position of the tabs of other products is kept', (
      WidgetTester tester,
    ) async {
      await userPreferences.setProductPageTabs(<String>[
        'health_card',
        'for_me',
        'environment_card',
        'prices',
        'folksonomy',
      ]);
      await openSettings(tester);

      await tester.tap(find.byTooltip('Move up').at(2));
      await tester.pumpAndSettle();

      expect(userPreferences.productPageTabs, <String>[
        'health_card',
        'for_me',
        'environment_card',
        'folksonomy',
        'prices',
      ]);
    });
  });
}
