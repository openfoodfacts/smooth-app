import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:openfoodfacts/openfoodfacts.dart';

/// Reasons to report a photo, among the ones listed by Nutri-Patrol.
///
/// cf. https://nutripatrol.openfoodfacts.org/api/v1/reasons
enum NutriPatrolPhotoReason {
  wrongProduct('wrong_product'),
  inappropriate('inappropriate'),
  other('other');

  const NutriPatrolPhotoReason(this.offTag);

  final String offTag;
}

/// Result of a report sent to Nutri-Patrol.
enum NutriPatrolReportStatus {
  success,

  /// The same user already reported the same photo for the same reason.
  alreadyReported,

  /// The session cookie is missing, invalid or expired.
  notLoggedIn,
  error,
}

/// Sends reports to Nutri-Patrol, the moderation tool of Open Food Facts.
///
/// cf. https://nutripatrol.openfoodfacts.org/api/docs
class NutriPatrolReportHelper {
  const NutriPatrolReportHelper({
    required this.uriHelper,
    this.client,
  });

  /// Food server (prod or test): Nutri-Patrol is shared by all the projects.
  final UriProductHelper uriHelper;

  /// For tests only.
  final http.Client? client;

  /// Reports the photo of a [product] to the moderators.
  ///
  /// The server refuses a report without the [imageUrl].
  ///
  /// The server needs a valid session cookie. If it refuses the one of the
  /// [user], we try again once, with the user returned by [refreshUser].
  Future<NutriPatrolReportStatus> reportPhoto({
    required Product product,
    required ImageField imageField,
    required OpenFoodFactsLanguage language,
    required String imageUrl,
    required NutriPatrolPhotoReason reason,
    required User user,
    required Future<User?> Function() refreshUser,
    String? comment,
  }) async {
    Future<NutriPatrolReportStatus> send(User user) => _send(
      user: user,
      body: <String, String>{
        'barcode': product.barcode!,
        'type': 'image',
        'image_id': '${imageField.offTag}_${language.offTag}',
        'url': imageUrl,
        'user_id': user.userId,
        'source': 'mobile',
        'flavor': (product.productType ?? ProductType.food).flavor.offTag,
        'reason': reason.offTag,
        if (comment != null && comment.trim().isNotEmpty)
          'comment': comment.trim(),
      },
    );

    final NutriPatrolReportStatus status = await send(user);
    if (status != NutriPatrolReportStatus.notLoggedIn) {
      return status;
    }
    final User? refreshedUser = await refreshUser();
    return refreshedUser == null ? status : send(refreshedUser);
  }

  Future<NutriPatrolReportStatus> _send({
    required User user,
    required Map<String, String> body,
  }) async {
    final String? session = getSession(user.cookie);
    if (session == null) {
      return NutriPatrolReportStatus.notLoggedIn;
    }
    final Uri uri = uriHelper.getUri(
      path: '/api/v1/flags',
      forcedHost: uriHelper.getHost('nutripatrol'),
      addUserAgentParameters: false,
    );
    final Map<String, String> headers = <String, String>{
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'Cookie': 'session=$session',
      'User-Agent': ?OpenFoodAPIConfiguration.userAgent?.toValueString(),
    };
    final String json = jsonEncode(body);
    try {
      final http.Response response =
          await (client?.post(uri, headers: headers, body: json) ??
              http.post(uri, headers: headers, body: json));
      return switch (response.statusCode) {
        200 => NutriPatrolReportStatus.success,
        401 || 403 => NutriPatrolReportStatus.notLoggedIn,
        409 => NutriPatrolReportStatus.alreadyReported,
        _ => NutriPatrolReportStatus.error,
      };
    } on Exception {
      // Typically, no internet connection.
      return NutriPatrolReportStatus.error;
    }
  }

  /// Returns the session found in the `set-cookie` header saved at login.
  ///
  /// e.g. "abc" for "session=abc; domain=.openfoodfacts.org; path=/"
  static String? getSession(String? cookie) => cookie == null
      ? null
      : RegExp(r'(?:^|[;,\s])session=([^;,\s]+)').firstMatch(cookie)?.group(1);
}
