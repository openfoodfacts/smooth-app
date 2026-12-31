import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/generic_lib/empty_screen_layout.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/explore/explore_page.dart';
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
    test(
      'taxonomyLabel prefers current language, then English, then any name, then tag',
      () {
        OpenFoodAPIConfiguration.globalLanguages = <OpenFoodFactsLanguage>[
          OpenFoodFactsLanguage.HINDI,
        ];
        expect(
          taxonomyLabel(
            <OpenFoodFactsLanguage, String>{
              OpenFoodFactsLanguage.GERMAN: 'Babynahrung',
              OpenFoodFactsLanguage.ENGLISH: 'Baby foods',
            },
            'en:baby-foods',
          ),
          equals('Baby foods'),
        );
        expect(
          taxonomyLabel(
            <OpenFoodFactsLanguage, String>{
              OpenFoodFactsLanguage.HINDI: 'शिशु आहार',
              OpenFoodFactsLanguage.ENGLISH: 'Baby foods',
            },
            'en:baby-foods',
          ),
          equals('शिशु आहार'),
        );
        OpenFoodAPIConfiguration.globalLanguages = <OpenFoodFactsLanguage>[
          OpenFoodFactsLanguage.ENGLISH,
        ];
        expect(
          taxonomyLabel(
            <OpenFoodFactsLanguage, String>{
              OpenFoodFactsLanguage.FRENCH: 'Boissons',
            },
            'en:beverages',
          ),
          equals('Boissons'),
        );
        expect(taxonomyLabel(null, 'en:beverages'), equals('en:beverages'));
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

    test('additiveLabel adds E prefix when missing', () {
      expect(
        additiveLabel(
          <OpenFoodFactsLanguage, String>{OpenFoodFactsLanguage.ENGLISH: '330'},
          <OpenFoodFactsLanguage, String>{
            OpenFoodFactsLanguage.ENGLISH: 'Citric acid',
          },
          'en:e330',
        ),
        equals('E330 - Citric acid'),
      );
    });

    test(
      'additiveLabel skips prefix when name already starts with E-number',
      () {
        expect(
          additiveLabel(
            <OpenFoodFactsLanguage, String>{
              OpenFoodFactsLanguage.ENGLISH: '100',
            },
            <OpenFoodFactsLanguage, String>{
              OpenFoodFactsLanguage.ENGLISH: 'E100 - Curcumin',
            },
            'en:e100',
          ),
          equals('E100 - Curcumin'),
        );
        expect(
          additiveLabel(
            <OpenFoodFactsLanguage, String>{
              OpenFoodFactsLanguage.ENGLISH: '322',
            },
            <OpenFoodFactsLanguage, String>{
              OpenFoodFactsLanguage.ENGLISH: 'E322i - Lecithin',
            },
            'en:e322i',
          ),
          equals('E322i - Lecithin'),
        );
        expect(
          additiveLabel(
            <OpenFoodFactsLanguage, String>{
              OpenFoodFactsLanguage.ENGLISH: '10',
            },
            <OpenFoodFactsLanguage, String>{
              OpenFoodFactsLanguage.ENGLISH: 'E100 - Curcumin',
            },
            'en:e100',
          ),
          equals('E10 - E100 - Curcumin'),
        );
      },
    );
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

    testWidgets('retries loading when Retry is tapped after an error', (
      WidgetTester tester,
    ) async {
      int attempts = 0;
      Future<Map<String, String>> loader() async {
        attempts++;
        if (attempts == 1) {
          throw Exception('network error');
        }
        return fakeItems;
      }

      await tester.pumpWidget(
        buildTestApp(TaxonomyListPage(fakeFacet(loader))),
      );
      await tester.pumpAndSettle();

      expect(find.text('Could not load additives'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);

      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      expect(attempts, equals(2));
      expect(find.text('E300 - Ascorbic acid'), findsOneWidget);
      expect(find.text('E330 - Citric acid'), findsOneWidget);
    });
  });

  group('ExplorePage', () {
    testWidgets('renders four rows, filters, and shows empty state', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(buildTestApp(const ExplorePage()));
      await tester.pumpAndSettle();

      expect(find.text('Categories'), findsOneWidget);
      expect(find.text('Labels'), findsOneWidget);
      expect(find.text('Ingredients'), findsOneWidget);
      expect(find.text('Additives'), findsOneWidget);
      expect(find.byType(ListTile), findsNWidgets(4));

      await tester.enterText(find.byType(TextFormField), 'addit');
      await tester.pumpAndSettle();

      expect(find.byType(ListTile), findsOneWidget);
      expect(find.text('Additives'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), 'zzzz');
      await tester.pumpAndSettle();

      expect(find.byType(EmptyScreenLayout), findsOneWidget);
      expect(find.text('No matching results'), findsOneWidget);
    });
  });

  group('TaxonomyListPage remote search', () {
    const Map<String, String> rootCategories = <String, String>{
      'en:baby-foods': 'Baby foods',
      'en:beverages': 'Beverages',
    };

    test('only categories, labels, and ingredients use remote search', () {
      expect(
        exploreTaxonomyFacets
            .where((TaxonomyFacet f) => f.usesRemoteSearch)
            .map((TaxonomyFacet f) => f.tagFilterType),
        equals(<TagFilterType>[
          TagFilterType.CATEGORIES,
          TagFilterType.LABELS,
          TagFilterType.INGREDIENTS,
        ]),
      );
      expect(
        exploreTaxonomyFacets
            .firstWhere(
              (TaxonomyFacet f) => f.tagFilterType == TagFilterType.ADDITIVES,
            )
            .usesRemoteSearch,
        isFalse,
      );
    });

    testWidgets(
      'keeps roots for empty query, searches via AutocompleteManager, and returns to roots',
      (WidgetTester tester) async {
        final List<String> requestedQueries = <String>[];
        final _FakeAutocompleter autocompleter = _FakeAutocompleter((
          String input,
        ) async {
          requestedQueries.add(input);
          if (input == 'yogurt') {
            return <String>['Fruit yogurts'];
          }
          return <String>[];
        });
        final TaxonomyFacet facet = TaxonomyFacet(
          label: (AppLocalizations l10n) => l10n.explore_categories_title,
          tagFilterType: TagFilterType.CATEGORIES,
          tagType: TagType.CATEGORIES,
          load: () async => rootCategories,
          autocompleter: autocompleter,
        );

        await tester.pumpWidget(buildTestApp(TaxonomyListPage(facet)));
        await tester.pumpAndSettle();

        expect(find.text('Baby foods'), findsOneWidget);
        expect(find.text('Beverages'), findsOneWidget);
        expect(requestedQueries, isEmpty);

        await tester.enterText(find.byType(TextFormField), 'yogurt');
        await tester.pump(const Duration(milliseconds: 350));
        await tester.pumpAndSettle();

        expect(requestedQueries, equals(<String>['yogurt']));
        expect(find.text('Fruit yogurts'), findsOneWidget);
        expect(find.text('Baby foods'), findsNothing);

        await tester.enterText(find.byType(TextFormField), 'zzzz');
        await tester.pump(const Duration(milliseconds: 350));
        await tester.pumpAndSettle();

        expect(requestedQueries, equals(<String>['yogurt', 'zzzz']));
        expect(find.text('No matching results'), findsOneWidget);

        await tester.enterText(find.byType(TextFormField), '');
        await tester.pumpAndSettle();

        expect(find.text('Baby foods'), findsOneWidget);
        expect(find.text('Beverages'), findsOneWidget);
      },
    );

    testWidgets('shows retry on suggestion error and retries query', (
      WidgetTester tester,
    ) async {
      int attempts = 0;
      final _FakeAutocompleter autocompleter = _FakeAutocompleter((
        String input,
      ) async {
        attempts++;
        if (attempts == 1) {
          throw Exception('network error');
        }
        return <String>['Fruit yogurts'];
      });
      final TaxonomyFacet facet = TaxonomyFacet(
        label: (AppLocalizations l10n) => l10n.explore_categories_title,
        tagFilterType: TagFilterType.CATEGORIES,
        tagType: TagType.CATEGORIES,
        load: () async => rootCategories,
        autocompleter: autocompleter,
      );

      await tester.pumpWidget(buildTestApp(TaxonomyListPage(facet)));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField), 'yogurt');
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();

      expect(find.text('Could not load categories'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);

      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      expect(attempts, equals(2));
      expect(find.text('Fruit yogurts'), findsOneWidget);
    });

    testWidgets('resolves tapped suggestion and shows error when unresolved', (
      WidgetTester tester,
    ) async {
      final List<String> resolvedInputs = <String>[];
      final TaxonomyFacet facet = TaxonomyFacet(
        label: (AppLocalizations l10n) => l10n.explore_categories_title,
        tagFilterType: TagFilterType.CATEGORIES,
        tagType: TagType.CATEGORIES,
        load: () async => rootCategories,
        autocompleter: _FakeAutocompleter(
          (String input) async => <String>['Fruit yogurts'],
        ),
        resolveTag: (String suggestion) async {
          resolvedInputs.add(suggestion);
          return null;
        },
      );

      await tester.pumpWidget(buildTestApp(TaxonomyListPage(facet)));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField), 'yogurt');
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Fruit yogurts'));
      await tester.pumpAndSettle();

      expect(resolvedInputs, equals(<String>['Fruit yogurts']));
      expect(find.text('An error occurred'), findsOneWidget);
    });

    testWidgets(
      'ignores stale suggestion result and error after re-typing same query',
      (WidgetTester tester) async {
        final List<Completer<List<String>>> yogurtRequests =
            <Completer<List<String>>>[];
        final _FakeAutocompleter autocompleter = _FakeAutocompleter((
          String input,
        ) {
          if (input == 'yogurt') {
            final Completer<List<String>> completer = Completer<List<String>>();
            yogurtRequests.add(completer);
            return completer.future;
          }
          return Future<List<String>>.value(<String>['Milk']);
        });
        final TaxonomyFacet facet = TaxonomyFacet(
          label: (AppLocalizations l10n) => l10n.explore_categories_title,
          tagFilterType: TagFilterType.CATEGORIES,
          tagType: TagType.CATEGORIES,
          load: () async => rootCategories,
          autocompleter: autocompleter,
        );

        await tester.pumpWidget(buildTestApp(TaxonomyListPage(facet)));
        await tester.pumpAndSettle();

        // First 'yogurt' request stays pending.
        await tester.enterText(find.byType(TextFormField), 'yogurt');
        await tester.pump(const Duration(milliseconds: 350));
        expect(yogurtRequests.length, equals(1));

        // Switch away to 'milk' (completes immediately).
        await tester.enterText(find.byType(TextFormField), 'milk');
        await tester.pump(const Duration(milliseconds: 350));
        await tester.pumpAndSettle();
        expect(find.text('Milk'), findsOneWidget);

        // Return to 'yogurt' while the first request is still pending.
        await tester.enterText(find.byType(TextFormField), 'yogurt');
        await tester.pump(const Duration(milliseconds: 350));
        expect(yogurtRequests.length, equals(2));

        yogurtRequests[0].complete(<String>['Stale yogurt']);
        await tester.pump();
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        expect(find.text('Stale yogurt'), findsNothing);

        yogurtRequests[1].complete(<String>['Fresh yogurt']);
        await tester.pumpAndSettle();
        expect(find.text('Fresh yogurt'), findsOneWidget);
      },
    );

    testWidgets(
      'ignores stale suggestion error after switching away and back',
      (WidgetTester tester) async {
        final List<Completer<List<String>>> yogurtRequests =
            <Completer<List<String>>>[];
        final _FakeAutocompleter autocompleter = _FakeAutocompleter((
          String input,
        ) {
          if (input == 'yogurt') {
            final Completer<List<String>> completer = Completer<List<String>>();
            yogurtRequests.add(completer);
            return completer.future;
          }
          return Future<List<String>>.value(<String>['Milk']);
        });
        final TaxonomyFacet facet = TaxonomyFacet(
          label: (AppLocalizations l10n) => l10n.explore_categories_title,
          tagFilterType: TagFilterType.CATEGORIES,
          tagType: TagType.CATEGORIES,
          load: () async => rootCategories,
          autocompleter: autocompleter,
        );

        await tester.pumpWidget(buildTestApp(TaxonomyListPage(facet)));
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextFormField), 'yogurt');
        await tester.pump(const Duration(milliseconds: 350));
        expect(yogurtRequests.length, equals(1));

        await tester.enterText(find.byType(TextFormField), 'milk');
        await tester.pump(const Duration(milliseconds: 350));
        await tester.pumpAndSettle();
        expect(find.text('Milk'), findsOneWidget);

        await tester.enterText(find.byType(TextFormField), 'yogurt');
        await tester.pump(const Duration(milliseconds: 350));

        yogurtRequests[0].completeError(Exception('stale error'));
        await tester.pump();

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        expect(find.text('Could not load categories'), findsNothing);

        yogurtRequests[1].complete(<String>['Fresh yogurt']);
        await tester.pumpAndSettle();
        expect(find.text('Fresh yogurt'), findsOneWidget);
      },
    );

    testWidgets(
      'shows error snackbar and stays tappable when resolveTag throws',
      (WidgetTester tester) async {
        int calls = 0;
        final TaxonomyFacet facet = TaxonomyFacet(
          label: (AppLocalizations l10n) => l10n.explore_categories_title,
          tagFilterType: TagFilterType.CATEGORIES,
          tagType: TagType.CATEGORIES,
          load: () async => rootCategories,
          autocompleter: _FakeAutocompleter(
            (String input) async => <String>['Fruit yogurts'],
          ),
          resolveTag: (String suggestion) async {
            calls++;
            throw Exception('connection failed');
          },
        );

        await tester.pumpWidget(buildTestApp(TaxonomyListPage(facet)));
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextFormField), 'yogurt');
        await tester.pump(const Duration(milliseconds: 350));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Fruit yogurts'));
        await tester.pumpAndSettle();

        expect(calls, equals(1));
        expect(find.text('An error occurred'), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.tap(find.text('Fruit yogurts'));
        await tester.pumpAndSettle();

        expect(calls, equals(2));
      },
    );
  });
}

class _FakeAutocompleter implements Autocompleter {
  _FakeAutocompleter(this._handler);

  final Future<List<String>> Function(String input) _handler;

  @override
  Future<List<String>> getSuggestions(String input) => _handler(input);
}
