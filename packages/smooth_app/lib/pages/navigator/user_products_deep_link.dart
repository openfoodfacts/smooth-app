import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/pages/product/product_type_extensions.dart';
import 'package:smooth_app/query/paged_user_product_query.dart';

/// Returns the user product list a deep link points to, if the app can show it.
///
/// Only the logged in user's own food lists are supported, as in the app:
/// - `/contributor/<user>` -> "Products I added"
/// - `/photographer/<user>` -> "Products I photographed"
///
/// Everything else (non-food host, another user, no logged in user, a sub page
/// like `/contributor/<user>/2`...) returns null, and keeps opening the
/// website.
///
/// [Uri.pathSegments] are expected to be already decoded.
UserSearchType? getUserSearchTypeFromDeepLink(
  Uri uri,
  String? loggedInUserId,
) {
  if (loggedInUserId == null ||
      loggedInUserId.isEmpty ||
      !_isFoodHost(uri.host)) {
    return null;
  }

  // Ignore empty segments (eg: a trailing slash)
  final List<String> segments = _nonEmptySegments(uri);

  if (segments.length != 2 ||
      segments[1].toLowerCase() != loggedInUserId.toLowerCase()) {
    return null;
  }

  return switch (segments[0].toLowerCase()) {
    'contributor' => UserSearchType.CONTRIBUTOR,
    'photographer' => UserSearchType.PHOTOGRAPHER,
    _ => null,
  };
}

/// Whether [uri] targets a `/contributor/...` or `/photographer/...` page.
///
/// Used so unsupported profile links (non-food hosts, other users, sub pages)
/// fall back to the website instead of being parsed as product barcodes when
/// a username contains only digits.
bool isUserProductsDeepLinkPath(Uri uri) {
  final List<String> segments = _nonEmptySegments(uri);
  if (segments.length < 2) {
    return false;
  }
  final String section = segments[0].toLowerCase();
  return section == 'contributor' || section == 'photographer';
}

List<String> _nonEmptySegments(Uri uri) => uri.pathSegments
    .where((String segment) => segment.isNotEmpty)
    .toList(growable: false);

bool _isFoodHost(String host) {
  if (host.isEmpty) {
    return true;
  }
  final String normalizedHost = host.toLowerCase();
  final String foodDomain = ProductType.food.getDomain();
  return <String>['$foodDomain.org', '$foodDomain.net'].any(
    (String domain) =>
        normalizedHost == domain || normalizedHost.endsWith('.$domain'),
  );
}
