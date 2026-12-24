import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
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
  /// cf. `FlagCreate` in https://nutripatrol.openfoodfacts.org/api/docs
  const List<String> requiredFields = <String>[
    'type',
    'url',
    'user_id',
    'source',
    'flavor',
  ];

  late List<http.Request> requests;

  // The button uses an AutoSizeText, which find.text cannot find.
  final Finder sendButton = find.byWidgetPredicate(
    (Widget widget) =>
        widget is AutoSizeText && widget.text == 'Send the report',
  );

  setUp(() {
    requests = <http.Request>[];
    FlutterSecureStorage.setMockInitialValues(<String, String>{});
    OpenFoodAPIConfiguration.userAgent = UserAgent(name: 'test');
    OpenFoodAPIConfiguration.globalUser = const User(
      userId: 'me',
      password: 'secret',
      cookie: 'session=abc; path=/',
    );
  });

  tearDown(() => OpenFoodAPIConfiguration.globalUser = null);

  /// Like the real server: refuses the reports without the required fields.
  http.Response respond(http.Request request, int statusCode) {
    requests.add(request);
    final Map<String, dynamic> body =
        jsonDecode(request.body) as Map<String, dynamic>;
    return http.Response(
      '{}',
      requiredFields.every(body.containsKey) ? statusCode : 422,
    );
  }

  Future<void> pumpPage(
    WidgetTester tester,
    FutureOr<http.Response> Function(http.Request request) handler,
  ) async {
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
    ProductQuery.setQueryType(userPreferences);

    await tester.pumpWidget(
      MockSmoothApp(
        userPreferences,
        UserManagementProvider(),
        productPreferences,
        ThemeProvider(userPreferences),
        TextContrastProvider(userPreferences),
        ColorProvider(userPreferences),
        ReportProductPhotoPage(
          product: Product(
            barcode: '3017620422003',
            productName: 'Spread',
            images: <ProductImage>[
              ProductImage(
                field: ImageField.INGREDIENTS,
                language: OpenFoodFactsLanguage.FRENCH,
                size: ImageSize.DISPLAY,
                imgid: '12',
                rev: 4,
              ),
            ],
          )..productType = ProductType.food,
          imageField: ImageField.INGREDIENTS,
          language: OpenFoodFactsLanguage.FRENCH,
          reportHelper: NutriPatrolReportHelper(
            uriHelper: uriHelperFoodProd,
            client: MockClient(
              (http.Request request) async => handler(request),
            ),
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
    await pumpPage(tester, (http.Request r) => respond(r, 200));
    await tester.tap(sendButton);
    await tester.pumpAndSettle();

    expect(requests, isEmpty);
    // The title of the section, and the message.
    expect(find.text('Select a reason'), findsNWidgets(2));
  });

  testWidgets('sends the selected reason', (WidgetTester tester) async {
    await pumpPage(tester, (http.Request r) => respond(r, 200));
    await sendReport(tester);

    final Map<String, dynamic> body =
        jsonDecode(requests.single.body) as Map<String, dynamic>;
    expect(body['image_id'], 'ingredients_fr');
    expect(
      body['url'],
      'https://images.openfoodfacts.org/images/products/301/762/042/2003/ingredients_fr.4.400.jpg',
    );
    expect(body['reason'], 'wrong_product');
    expect(find.text('Report sent'), findsOneWidget);
  });

  testWidgets('already reported', (WidgetTester tester) async {
    await pumpPage(tester, (http.Request r) => respond(r, 409));
    await sendReport(tester);

    expect(
      find.text('You have already reported this photo for this reason.'),
      findsOneWidget,
    );
  });

  group('the user stops the loading dialog', () {
    /// Sends a report, stops, and lets the server say the session expired.
    Future<void> stopThenRefuse(
      WidgetTester tester, {
      required int expectedSignIns,
      Future<void> Function()? beforeResponse,
      Future<void> Function()? duringSignIn,
    }) async {
      int signIns = 0;
      final Completer<void> response = Completer<void>();
      await http.runWithClient(
        () async {
          await pumpPage(tester, (http.Request request) async {
            final bool first = requests.isEmpty;
            if (first) {
              requests.add(request);
              await response.future;
              return http.Response('{}', 401);
            }
            return respond(request, 200);
          });
          await tester.tap(find.text("The photo doesn't match the product"));
          await tester.pumpAndSettle();
          await tester.tap(sendButton);
          // Not pumpAndSettle: the loading animation never ends.
          await tester.pump(const Duration(milliseconds: 500));
          await tester.tap(find.text('STOP'));
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 500));
          expect(find.text('Your report may still be sent.'), findsOneWidget);

          // The page is closed.
          await tester.pumpWidget(const SizedBox());
          await beforeResponse?.call();
          response.complete();
          await tester.pumpAndSettle();
        },
        () => MockClient((http.Request request) async {
          signIns++;
          await duringSignIn?.call();
          return http.Response(
            '{"status":1,"status_verbose":"ok","user_id":"me","user":{}}',
            200,
            headers: <String, String>{'set-cookie': 'session=new; path=/'},
          );
        }),
      );
      expect(signIns, expectedSignIns);
    }

    testWidgets('the report is sent again with the new session', (
      WidgetTester tester,
    ) async {
      await stopThenRefuse(tester, expectedSignIns: 1);

      expect(
        requests.map((http.Request request) => request.headers['Cookie']),
        <String>['session=abc', 'session=new'],
      );
      // For the next reports, but not written with the credentials.
      expect(
        OpenFoodAPIConfiguration.globalUser?.cookie,
        contains('session=new'),
      );
      expect(await const FlutterSecureStorage().readAll(), isEmpty);
    });

    testWidgets('the password is not used after signing out', (
      WidgetTester tester,
    ) async {
      await stopThenRefuse(
        tester,
        beforeResponse: () async => UserManagementProvider().logout(),
        expectedSignIns: 0,
      );

      expect(requests, hasLength(1));
      expect(OpenFoodAPIConfiguration.globalUser, isNull);
    });

    testWidgets('signing out during the new sign-in is respected', (
      WidgetTester tester,
    ) async {
      await stopThenRefuse(
        tester,
        duringSignIn: () async => UserManagementProvider().logout(),
        expectedSignIns: 1,
      );

      expect(requests, hasLength(1));
      expect(OpenFoodAPIConfiguration.globalUser, isNull);
    });
  });
}
