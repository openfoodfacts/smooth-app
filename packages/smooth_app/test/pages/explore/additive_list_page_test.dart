import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/generic_lib/empty_screen_layout.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/explore/additive_list_page.dart';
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

  group('additiveLabel', () {
    test('prefers name in current query language and prefixes E-number', () {
      final TaxonomyAdditive additive = TaxonomyAdditive.fromJson(
        <String, dynamic>{
          'name': <String, String>{'en': 'Citric acid', 'fr': 'Acide citrique'},
          'e_number': <String, String>{'en': 'E330'},
        },
      );

      expect(additiveLabel('en:e330', additive), equals('E330 - Citric acid'));
    });

    test(
      'falls back to any available name when current language is missing',
      () {
        final TaxonomyAdditive additive = TaxonomyAdditive.fromJson(
          <String, dynamic>{
            'name': <String, String>{'fr': 'Acide citrique'},
            'e_number': <String, String>{'fr': 'E330'},
          },
        );

        expect(
          additiveLabel('en:e330', additive),
          equals('E330 - Acide citrique'),
        );
      },
    );

    test('falls back to tag when no name is available', () {
      final TaxonomyAdditive additiveWithENumber = TaxonomyAdditive.fromJson(
        <String, dynamic>{
          'e_number': <String, String>{'en': 'E999'},
        },
      );
      final TaxonomyAdditive emptyAdditive = TaxonomyAdditive.fromJson(
        <String, dynamic>{},
      );

      expect(
        additiveLabel('en:e999', additiveWithENumber),
        equals('E999 - en:e999'),
      );
      expect(additiveLabel('en:e999', emptyAdditive), equals('en:e999'));
    });

    test('omits prefix when E-number is absent', () {
      final TaxonomyAdditive additive = TaxonomyAdditive.fromJson(
        <String, dynamic>{
          'name': <String, String>{'en': 'Curcumin'},
        },
      );

      expect(additiveLabel('en:e100', additive), equals('Curcumin'));
    });
  });

  group('AdditiveListPage', () {
    final Map<String, TaxonomyAdditive> fakeAdditives =
        <String, TaxonomyAdditive>{
          'en:e330': TaxonomyAdditive.fromJson(<String, dynamic>{
            'name': <String, String>{'en': 'Citric acid'},
            'e_number': <String, String>{'en': 'E330'},
          }),
          'en:e300': TaxonomyAdditive.fromJson(<String, dynamic>{
            'name': <String, String>{'en': 'Ascorbic acid'},
            'e_number': <String, String>{'en': 'E300'},
          }),
        };

    testWidgets('renders both rows sorted by E-number', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(
          AdditiveListPage(loadAdditives: () async => fakeAdditives),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Ascorbic acid'), findsOneWidget);
      expect(find.text('E300'), findsOneWidget);
      expect(find.text('Citric acid'), findsOneWidget);
      expect(find.text('E330'), findsOneWidget);

      final double e300Y = tester.getTopLeft(find.text('Ascorbic acid')).dy;
      final double e330Y = tester.getTopLeft(find.text('Citric acid')).dy;
      expect(e300Y, lessThan(e330Y));
    });

    testWidgets('filters rows when typing in search field', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(
          AdditiveListPage(loadAdditives: () async => fakeAdditives),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField), 'citric');
      await tester.pumpAndSettle();

      expect(find.text('Citric acid'), findsOneWidget);
      expect(find.text('Ascorbic acid'), findsNothing);
    });

    testWidgets('shows empty state when query matches no additives', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(
          AdditiveListPage(loadAdditives: () async => fakeAdditives),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField), 'nonexistent');
      await tester.pumpAndSettle();

      expect(find.byType(EmptyScreenLayout), findsOneWidget);
      expect(find.text('No matching additives'), findsOneWidget);
    });

    testWidgets('shows error state when loading additives fails', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(
          AdditiveListPage(
            loadAdditives: () async => throw Exception('network error'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(EmptyScreenLayout), findsOneWidget);
      expect(find.text('Could not load additives'), findsOneWidget);
    });
  });
}
