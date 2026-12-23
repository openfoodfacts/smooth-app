import 'dart:convert';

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
import 'package:smooth_app/helpers/nutripatrol_report_helper.dart';
import 'package:smooth_app/pages/product/report_product/report_product_photo_page.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/autosize_text.dart';

import '../../tests_utils/local_database_mock.dart';
import '../../tests_utils/mocks.dart';

void main() {
  late List<http.Request> requests;

  // The button uses an AutoSizeText, which find.text cannot find.
  final Finder sendButton = find.byWidgetPredicate(
    (Widget widget) =>
        widget is AutoSizeText && widget.text == 'Send the report',
  );

  setUp(() {
    requests = <http.Request>[];
    OpenFoodAPIConfiguration.globalUser = const User(
      userId: 'me',
      password: 'secret',
      cookie: 'session=abc; path=/',
    );
  });

  tearDown(() => OpenFoodAPIConfiguration.globalUser = null);

  Future<void> pumpPage(WidgetTester tester, int statusCode) async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    final UserPreferences userPreferences =
        await UserPreferences.getUserPreferences();
    late final ProductPreferences productPreferences;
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

    await tester.pumpWidget(
      MockSmoothApp(
        userPreferences,
        UserManagementProvider(),
        productPreferences,
        ThemeProvider(userPreferences),
        TextContrastProvider(userPreferences),
        ColorProvider(userPreferences),
        ReportProductPhotoPage(
          product: Product(barcode: '3017620422003', productName: 'Spread')
            ..productType = ProductType.food,
          imageField: ImageField.INGREDIENTS,
          language: OpenFoodFactsLanguage.FRENCH,
          reportHelper: NutriPatrolReportHelper(
            uriHelper: uriHelperFoodProd,
            client: MockClient((http.Request request) async {
              requests.add(request);
              return http.Response('{}', statusCode);
            }),
          ),
        ),
        localDatabase: MockLocalDatabase(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> sendReport(WidgetTester tester) async {
    await tester.tap(find.text("The photo doesn't match the product"));
    await tester.pumpAndSettle();
    await tester.tap(sendButton);
    await tester.pumpAndSettle();
  }

  testWidgets('nothing is sent without a reason', (WidgetTester tester) async {
    await pumpPage(tester, 200);
    await tester.tap(sendButton);
    await tester.pumpAndSettle();

    expect(requests, isEmpty);
    // The title of the section, and the message.
    expect(find.text('Select a reason'), findsNWidgets(2));
  });

  testWidgets('sends the selected reason', (WidgetTester tester) async {
    await pumpPage(tester, 200);
    await sendReport(tester);

    final Map<String, dynamic> body =
        jsonDecode(requests.single.body) as Map<String, dynamic>;
    expect(body['image_id'], 'ingredients_fr');
    expect(body['reason'], 'wrong_product');
    expect(find.text('Report sent'), findsOneWidget);
  });

  testWidgets('already reported', (WidgetTester tester) async {
    await pumpPage(tester, 409);
    await sendReport(tester);

    expect(
      find.text('You have already reported this photo for this reason.'),
      findsOneWidget,
    );
  });
}
