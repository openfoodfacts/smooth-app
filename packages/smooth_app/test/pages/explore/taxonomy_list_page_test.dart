import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/generic_lib/empty_screen_layout.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/explore/taxonomy_facets.dart';
import 'package:smooth_app/pages/explore/taxonomy_list_page.dart';
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';

void main() {
  late ThemeProvider themeProvider;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final UserPreferences userPreferences =
        await UserPreferences.getUserPreferences();
    themeProvider = ThemeProvider(userPreferences);
    OpenFoodAPIConfiguration.globalLanguages = <OpenFoodFactsLanguage>[
      OpenFoodFactsLanguage.ENGLISH,
    ];
  });

  setUp(() {
    OpenFoodAPIConfiguration.globalLanguages = <OpenFoodFactsLanguage>[
      OpenFoodFactsLanguage.ENGLISH,
    ];
  });

  Widget buildTestApp(Widget home) {
    return ChangeNotifierProvider<ThemeProvider>.value(
      value: themeProvider,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        theme: ThemeData(
          extensions: <ThemeExtension<dynamic>>[
            SmoothColorsThemeExtension.defaultValues(true),
          ],
        ),
        home: home,
      ),
    );
  }

  group('label builders', () {
    test('categoryLabel prefers current language, then any name, then tag', () {
      expect(
        categoryLabel(
          <OpenFoodFactsLanguage, String>{
            OpenFoodFactsLanguage.ENGLISH: 'Beverages',
            OpenFoodFactsLanguage.FRENCH: 'Boissons',
          },
          'en:beverages',
        ),
        equals('Beverages'),
      );
      expect(
        categoryLabel(
          <OpenFoodFactsLanguage, String>{
            OpenFoodFactsLanguage.FRENCH: 'Boissons',
          },
          'en:beverages',
        ),
        equals('Boissons'),
      );
      expect(categoryLabel(null, 'en:beverages'), equals('en:beverages'));
    });

    test('labelLabel prefers current language, then any name, then tag', () {
      expect(
        labelLabel(
          <OpenFoodFactsLanguage, String>{
            OpenFoodFactsLanguage.ENGLISH: 'Organic',
            OpenFoodFactsLanguage.FRENCH: 'Bio',
          },
          'en:organic',
        ),
        equals('Organic'),
      );
      expect(
        labelLabel(
          <OpenFoodFactsLanguage, String>{OpenFoodFactsLanguage.FRENCH: 'Bio'},
          'en:organic',
        ),
        equals('Bio'),
      );
      expect(labelLabel(null, 'en:organic'), equals('en:organic'));
    });

    test(
      'ingredientLabel prefers current language, then any name, then tag',
      () {
        expect(
          ingredientLabel(
            <OpenFoodFactsLanguage, String>{
              OpenFoodFactsLanguage.ENGLISH: 'Sugar',
              OpenFoodFactsLanguage.FRENCH: 'Sucre',
            },
            'en:sugar',
          ),
          equals('Sugar'),
        );
        expect(
          ingredientLabel(
            <OpenFoodFactsLanguage, String>{
              OpenFoodFactsLanguage.FRENCH: 'Sucre',
            },
            'en:sugar',
          ),
          equals('Sucre'),
        );
        expect(ingredientLabel(null, 'en:sugar'), equals('en:sugar'));
      },
    );

    test('additiveLabel formats E-number prefix and falls back cleanly', () {
      expect(
        additiveLabel(
          <OpenFoodFactsLanguage, String>{
            OpenFoodFactsLanguage.ENGLISH: 'E330',
          },
          <OpenFoodFactsLanguage, String>{
            OpenFoodFactsLanguage.ENGLISH: 'Citric acid',
            OpenFoodFactsLanguage.FRENCH: 'Acide citrique',
          },
          'en:e330',
        ),
        equals('E330 - Citric acid'),
      );
      expect(
        additiveLabel(
          <OpenFoodFactsLanguage, String>{
            OpenFoodFactsLanguage.FRENCH: 'E330',
          },
          <OpenFoodFactsLanguage, String>{
            OpenFoodFactsLanguage.FRENCH: 'Acide citrique',
          },
          'en:e330',
        ),
        equals('E330 - Acide citrique'),
      );
      expect(
        additiveLabel(
          <OpenFoodFactsLanguage, String>{
            OpenFoodFactsLanguage.ENGLISH: 'E999',
          },
          null,
          'en:e999',
        ),
        equals('E999 - en:e999'),
      );
      expect(
        additiveLabel(
          null,
          <OpenFoodFactsLanguage, String>{
            OpenFoodFactsLanguage.ENGLISH: 'Curcumin',
          },
          'en:e100',
        ),
        equals('Curcumin'),
      );
      expect(additiveLabel(null, null, 'en:e999'), equals('en:e999'));
    });
  });

  group('TaxonomyListPage', () {
    const Map<String, String> fakeItems = <String, String>{
      'en:e330': 'E330 - Citric acid',
      'en:e300': 'E300 - Ascorbic acid',
    };

    TaxonomyFacet fakeFacet(Future<Map<String, String>> Function() loader) =>
        TaxonomyFacet(
          label: (AppLocalizations l10n) => l10n.explore_additives_title,
          tagFilterType: TagFilterType.ADDITIVES,
          load: loader,
        );

    testWidgets('renders plain ListTile rows with chevron and no dividers', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(
          TaxonomyListPage(fakeFacet(() async => fakeItems)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('E300 - Ascorbic acid'), findsOneWidget);
      expect(find.text('E330 - Citric acid'), findsOneWidget);
      expect(find.byType(ListTile), findsNWidgets(2));
      expect(find.byIcon(Icons.chevron_right), findsNWidgets(2));
      expect(find.byType(Divider), findsNothing);

      final double e300Y = tester
          .getTopLeft(find.text('E300 - Ascorbic acid'))
          .dy;
      final double e330Y = tester
          .getTopLeft(find.text('E330 - Citric acid'))
          .dy;
      expect(e300Y, lessThan(e330Y));
    });

    testWidgets('filters rows when typing in search field', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(
          TaxonomyListPage(fakeFacet(() async => fakeItems)),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField), 'citric');
      await tester.pumpAndSettle();

      expect(find.text('E330 - Citric acid'), findsOneWidget);
      expect(find.text('E300 - Ascorbic acid'), findsNothing);
    });

    testWidgets('shows empty state when query matches no entries', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(
          TaxonomyListPage(fakeFacet(() async => fakeItems)),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField), 'nonexistent');
      await tester.pumpAndSettle();

      expect(find.byType(EmptyScreenLayout), findsOneWidget);
      expect(find.text('No matching results'), findsOneWidget);
    });

    testWidgets('shows error state when loading fails', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(
          TaxonomyListPage(
            fakeFacet(() async => throw Exception('network error')),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(EmptyScreenLayout), findsOneWidget);
      expect(find.text('Could not load additives'), findsOneWidget);
    });
  });
}
