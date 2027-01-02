import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/pages/prices/get_prices_model.dart';
import 'package:smooth_app/pages/prices/price_data_widget.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/smooth_menu_button.dart';

import '../../tests_utils/mocks.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late UserPreferences preferences;
  late ProductPreferences productPreferences;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    preferences = await UserPreferences.getUserPreferences();
    await ProductQuery.initCountry(preferences);
    ProductQuery.setLanguage(null, preferences, languageCode: 'en');
    productPreferences = ProductPreferences(
      ProductPreferencesSelection(
        setImportance: preferences.setImportance,
        getImportance: preferences.getImportance,
        notify: () {},
      ),
    );
  });

  Price buildPrice({Location? location}) {
    return Price()
      ..id = 1
      ..price = 1.95
      ..currency = Currency.EUR
      ..date = DateTime(2024, 10, 4)
      ..created = DateTime(2024, 10, 4, 15, 39)
      ..owner = 'jbieber'
      ..location = location;
  }

  Widget wrapWidget(Price price) {
    return MockSmoothApp(
      preferences,
      UserManagementProvider(),
      productPreferences,
      ThemeProvider(preferences),
      TextContrastProvider(preferences),
      ColorProvider(preferences),
      Scaffold(
        body: ExcludeSemantics(
          child: PriceDataWidget(
            price,
            model: GetPricesModel(
              parameters: GetPricesParameters(),
              uri: Uri.parse('https://prices.openfoodfacts.org'),
              title: 'Prices',
            ),
            showOptionsMenu: () {},
          ),
        ),
      ),
    );
  }

  testWidgets(
    'online location shows website host and hides empty city/country row',
    (WidgetTester tester) async {
      final Location onlineLocation = Location()
        ..locationId = 1267
        ..locationType = LocationType.online
        ..websiteUrl = 'https://www.lefourgon.com'
        ..created = DateTime(2024, 10, 19);

      await tester.pumpWidget(wrapWidget(buildPrice(location: onlineLocation)));

      expect(find.text('www.lefourgon.com'), findsOneWidget);
      expect(find.text('Unknown store'), findsNothing);
      expect(find.textContaining('null'), findsNothing);
      expect(find.byType(icons.Location), findsNothing);
      expect(find.byType(SmoothRoundMenuButton), findsOneWidget);
    },
  );

  testWidgets('OSM location shows store name and city, country as before', (
    WidgetTester tester,
  ) async {
    final Location osmLocation = Location()
      ..locationId = 1483
      ..locationType = LocationType.osm
      ..name = 'La Melting Coop'
      ..city = 'Villeurbanne'
      ..country = 'France'
      ..created = DateTime(2024, 11, 15);

    await tester.pumpWidget(wrapWidget(buildPrice(location: osmLocation)));

    expect(find.text('La Melting Coop'), findsOneWidget);
    expect(find.text('Villeurbanne, France'), findsOneWidget);
    expect(find.byType(icons.Location), findsOneWidget);
    expect(find.byType(SmoothRoundMenuButton), findsOneWidget);
  });

  testWidgets('city-only location omits trailing comma', (
    WidgetTester tester,
  ) async {
    final Location cityOnlyLocation = Location()
      ..locationId = 1
      ..locationType = LocationType.osm
      ..name = 'Local Market'
      ..city = 'Paris'
      ..created = DateTime(2024, 11, 15);

    await tester.pumpWidget(wrapWidget(buildPrice(location: cityOnlyLocation)));

    expect(find.text('Local Market'), findsOneWidget);
    expect(find.text('Paris'), findsOneWidget);
    expect(find.byType(icons.Location), findsOneWidget);
  });

  testWidgets('country-only location omits null and leading comma', (
    WidgetTester tester,
  ) async {
    final Location countryOnlyLocation = Location()
      ..locationId = 2
      ..locationType = LocationType.osm
      ..name = 'Country Store'
      ..country = 'France'
      ..created = DateTime(2024, 11, 15);

    await tester.pumpWidget(
      wrapWidget(buildPrice(location: countryOnlyLocation)),
    );

    expect(find.text('Country Store'), findsOneWidget);
    expect(find.text('France'), findsOneWidget);
    expect(find.textContaining('null'), findsNothing);
    expect(find.byType(icons.Location), findsOneWidget);
  });

  testWidgets('null location shows Unknown store and hides location row', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(wrapWidget(buildPrice()));

    expect(find.text('Unknown store'), findsOneWidget);
    expect(find.textContaining('null'), findsNothing);
    expect(find.byType(icons.Location), findsNothing);
    expect(find.byType(SmoothRoundMenuButton), findsOneWidget);
  });

  testWidgets('options menu has a separate accessible button', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(wrapWidget(buildPrice()));

    final Semantics menuSemantics = tester.widget<Semantics>(
      find
          .ancestor(
            of: find.byType(SmoothRoundMenuButton),
            matching: find.byType(Semantics),
          )
          .first,
    );
    expect(menuSemantics.container, isTrue);
    expect(menuSemantics.properties.label, 'Show menu');
    expect(menuSemantics.properties.button, isTrue);
    expect(menuSemantics.properties.onTap, isNotNull);
  });
}
