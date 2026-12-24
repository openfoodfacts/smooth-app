import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/helpers/nutripatrol_report_helper.dart';

void main() {
  const User user = User(
    userId: 'me',
    password: 'secret',
    cookie: 'session=abc&123; domain=.openfoodfacts.org; path=/; HttpOnly',
  );
  final Product product = Product(barcode: '3017620422003')
    ..productType = ProductType.beauty;

  Future<NutriPatrolReportStatus> report(
    MockClientHandler handler, {
    User user = user,
    User? refreshedUser,
    String? comment,
  }) =>
      NutriPatrolReportHelper(
        uriHelper: uriHelperFoodProd,
        client: MockClient(handler),
      ).reportPhoto(
        product: product,
        imageField: ImageField.FRONT,
        language: OpenFoodFactsLanguage.FRENCH,
        imageUrl: 'https://images.example/front_fr.4.400.jpg',
        reason: NutriPatrolPhotoReason.wrongProduct,
        comment: comment,
        user: user,
        refreshUser: () async => refreshedUser,
      );

  group('NutriPatrolReportHelper.reportPhoto', () {
    test('sends the expected request', () async {
      late http.Request request;
      final NutriPatrolReportStatus status = await report((
        http.Request r,
      ) async {
        request = r;
        return http.Response('{}', 200);
      }, comment: ' Not this one ');

      expect(status, NutriPatrolReportStatus.success);
      expect(request.method, 'POST');
      expect(
        request.url.toString(),
        'https://nutripatrol.openfoodfacts.org/api/v1/flags',
      );
      expect(request.headers['Cookie'], 'session=abc&123');
      expect(jsonDecode(request.body), <String, String>{
        'barcode': '3017620422003',
        'type': 'image',
        'image_id': 'front_fr',
        'url': 'https://images.example/front_fr.4.400.jpg',
        'user_id': 'me',
        'source': 'mobile',
        'flavor': 'obf',
        'reason': 'wrong_product',
        'comment': 'Not this one',
      });
      expect(request.body, isNot(contains('secret')));
    });

    test('does not send an empty comment', () async {
      late http.Request request;
      await report((http.Request r) async {
        request = r;
        return http.Response('{}', 200);
      }, comment: '  ');

      expect(jsonDecode(request.body), isNot(contains('comment')));
    });

    test('status codes', () async {
      const Map<int, NutriPatrolReportStatus> expected =
          <int, NutriPatrolReportStatus>{
            401: NutriPatrolReportStatus.notLoggedIn,
            403: NutriPatrolReportStatus.notLoggedIn,
            409: NutriPatrolReportStatus.alreadyReported,
            422: NutriPatrolReportStatus.error,
            502: NutriPatrolReportStatus.error,
          };
      for (final MapEntry<int, NutriPatrolReportStatus> entry
          in expected.entries) {
        expect(
          await report((_) async => http.Response('', entry.key)),
          entry.value,
          reason: '${entry.key}',
        );
      }
    });

    test('network exception', () async {
      expect(
        await report((_) async => throw http.ClientException('offline')),
        NutriPatrolReportStatus.error,
      );
    });

    test('expired session: tries again once with the new cookie', () async {
      final List<String?> cookies = <String?>[];
      final NutriPatrolReportStatus status = await report(
        (http.Request r) async {
          cookies.add(r.headers['Cookie']);
          return http.Response('{}', cookies.length == 1 ? 401 : 200);
        },
        refreshedUser: const User(
          userId: 'me',
          password: 'secret',
          cookie: 'session=new; path=/',
        ),
      );

      expect(status, NutriPatrolReportStatus.success);
      expect(cookies, <String>['session=abc&123', 'session=new']);
    });

    test('no cookie: nothing is sent', () async {
      int calls = 0;
      final NutriPatrolReportStatus status = await report((_) async {
        calls++;
        return http.Response('{}', 200);
      }, user: const User(userId: 'me', password: 'secret'));

      expect(status, NutriPatrolReportStatus.notLoggedIn);
      expect(calls, 0);
    });
  });

  test('NutriPatrolReportHelper.getSession', () {
    expect(NutriPatrolReportHelper.getSession(null), isNull);
    expect(NutriPatrolReportHelper.getSession('path=/'), isNull);
    expect(NutriPatrolReportHelper.getSession('mysession=abc'), isNull);
    expect(
      NutriPatrolReportHelper.getSession('a=b; path=/,session=abc; path=/'),
      'abc',
    );
  });
}
