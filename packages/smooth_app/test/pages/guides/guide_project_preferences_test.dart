import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/pages/food_preferences/food_preferences_page.dart';
import 'package:smooth_app/pages/food_preferences/preferences_page_projects.dart';
import 'package:smooth_app/pages/guides/guide/guide_open_beauty_facts.dart';
import 'package:smooth_app/pages/guides/guide/guide_open_pet_food_facts.dart';
import 'package:smooth_app/pages/guides/helpers/guides_extra.dart';
import 'package:smooth_app/pages/preferences_v2/tiles/preference_tile.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/text/text_highlighter.dart';

import '../../tests_utils/local_database_mock.dart';
import '../../tests_utils/mocks.dart';

Future<void> _pumpGuide(WidgetTester tester, Widget guide) async {
  tester.view.physicalSize = const Size(780, 1688);
  tester.view.devicePixelRatio = 2.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  SharedPreferences.setMockInitialValues(mockSharedPreferences());

  final UserPreferences userPreferences =
      await UserPreferences.getUserPreferences();
  final ProductPreferences productPreferences = ProductPreferences(
    ProductPreferencesSelection(
      setImportance: userPreferences.setImportance,
      getImportance: userPreferences.getImportance,
      notify: () {},
    ),
  );
  await productPreferences.init(PlatformAssetBundle());
  await userPreferences.init(productPreferences);

  await tester.pumpWidget(
    MockSmoothApp(
      userPreferences,
      UserManagementProvider(),
      productPreferences,
      ThemeProvider(userPreferences),
      TextContrastProvider(userPreferences),
      ColorProvider(userPreferences),
      guide,
      localDatabase: MockLocalDatabase(),
    ),
  );
  await tester.pump();
}

/// Answers the attribute_groups request with a real Open Beauty Facts
/// payload. Anything else still gets a 404, as it did before.
/// The call is made through package:http, which goes via openUrl, so it has
/// to be mocked here rather than in MockHttpOverrides, which overrides getUrl.
http.Client _attributeGroupsClient(List<Uri> requests) =>
    MockClient((http.Request request) async {
      requests.add(request.url);
      if (request.url.path.endsWith('/attribute_groups')) {
        return http.Response(_attributeGroupsJson, 200);
      }
      return http.Response('{}', 404);
    });

/// Trimmed live payload from
/// https://world.openbeautyfacts.org/api/v3/attribute_groups?lc=en
const String _attributeGroupsJson = r'''
{
  "attribute_groups": [
    {
      "attributes": [
        {
          "icon_url": "https://static.openbeautyfacts.org/images/attributes/dist/vegan.svg",
          "id": "vegan",
          "name": "Vegan",
          "setting_name": "Vegan",
          "values": null
        },
        {
          "icon_url": "https://static.openbeautyfacts.org/images/attributes/dist/palm-oil-free.svg",
          "id": "palm_oil_free",
          "name": "Palm oil free",
          "setting_name": "Palm oil free",
          "values": null
        }
      ],
      "id": "ingredients_analysis",
      "name": "Ingredients"
    }
  ],
  "errors": [],
  "status": "success",
  "warnings": []
}
''';

void main() {
  late HttpOverrides? priorOverrides;
  late UserAgent? priorUserAgent;

  setUp(() {
    priorOverrides = HttpOverrides.current;
    HttpOverrides.global = MockHttpOverrides();
    priorUserAgent = OpenFoodAPIConfiguration.userAgent;
    OpenFoodAPIConfiguration.userAgent = UserAgent(name: 'guides-test');
  });

  tearDown(() {
    HttpOverrides.global = priorOverrides;
    OpenFoodAPIConfiguration.userAgent = priorUserAgent;
  });

  testWidgets(
    'Open Beauty Facts guide shows beauty preferences tile and navigates',
    (WidgetTester tester) async {
      await _pumpGuide(tester, const GuideOpenBeautyFacts());

      final Finder descriptionFinder = find.byWidgetPredicate(
        (Widget widget) =>
            widget is TextWithBoldParts &&
            widget.text.contains('Want to avoid comedogenic substances?') &&
            widget.text.contains('controversial components?'),
      );
      await tester.scrollUntilVisible(
        descriptionFinder,
        200.0,
        scrollable: find.byType(Scrollable),
      );
      await tester.pumpAndSettle();

      expect(descriptionFinder, findsOneWidget);
      expect(find.text('Coming soon'), findsNothing);

      final Finder tileFinder = find.byType(GuidesProjectPreferences);
      await tester.scrollUntilVisible(
        tileFinder,
        200.0,
        scrollable: find.byType(Scrollable),
      );
      await tester.drag(find.byType(CustomScrollView), const Offset(0, 180));
      await tester.pumpAndSettle();
      expect(tileFinder, findsOneWidget);

      expect(
        find.descendant(
          of: tileFinder,
          matching: find.text('Preferences for cosmetics'),
        ),
        findsOneWidget,
      );

      final List<Uri> requests = <Uri>[];
      await http.runWithClient(() async {
        await tester.tap(
          find.descendant(
            of: tileFinder,
            matching: find.byType(PreferenceTile),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        final Finder destinationFinder = find.byType(FoodPreferencesPage);
        expect(destinationFinder, findsOneWidget);
        expect(
          tester.widget<FoodPreferencesPage>(destinationFinder).project,
          PreferencesPageProjects.beauty,
        );
      }, () => _attributeGroupsClient(requests));
      expect(requests, isNotEmpty);
      expect(
        requests.where((Uri uri) => uri.path.endsWith('/attribute_groups')),
        isNotEmpty,
      );
    },
  );

  testWidgets(
    'Open Pet Food Facts guide shows pet food preferences tile and navigates',
    (WidgetTester tester) async {
      await _pumpGuide(tester, const GuideOpenPetFoodFacts());

      final Finder descriptionFinder = find.byWidgetPredicate(
        (Widget widget) =>
            widget is TextWithBoldParts &&
            widget.text.contains('pet food ingredients') &&
            !widget.text.contains('cosmetic ingredients'),
      );
      await tester.scrollUntilVisible(
        descriptionFinder,
        200.0,
        scrollable: find.byType(Scrollable),
      );
      await tester.pumpAndSettle();

      expect(descriptionFinder, findsOneWidget);
      expect(find.text('Coming soon'), findsNothing);

      final Finder tileFinder = find.byType(GuidesProjectPreferences);
      await tester.scrollUntilVisible(
        tileFinder,
        200.0,
        scrollable: find.byType(Scrollable),
      );
      await tester.drag(find.byType(CustomScrollView), const Offset(0, 180));
      await tester.pumpAndSettle();
      expect(tileFinder, findsOneWidget);

      expect(
        find.descendant(
          of: tileFinder,
          matching: find.text('Preferences for pet food'),
        ),
        findsOneWidget,
      );

      final List<Uri> requests = <Uri>[];
      await http.runWithClient(() async {
        await tester.tap(
          find.descendant(
            of: tileFinder,
            matching: find.byType(PreferenceTile),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        final Finder destinationFinder = find.byType(FoodPreferencesPage);
        expect(destinationFinder, findsOneWidget);
        expect(
          tester.widget<FoodPreferencesPage>(destinationFinder).project,
          PreferencesPageProjects.pets,
        );
      }, () => _attributeGroupsClient(requests));
      expect(requests, isNotEmpty);
      expect(
        requests.where((Uri uri) => uri.path.endsWith('/attribute_groups')),
        isNotEmpty,
      );
    },
  );
}
