import 'package:smooth_app/query/paged_user_product_query.dart';

/// Returns the user product list a deep link points to, if the app can show it.
///
/// Only the logged in user's own lists are supported, as in the app:
/// - `/contributor/<user>` -> "Products I added"
/// - `/photographer/<user>` -> "Products I photographed"
/// - `/editor/<user>` -> "Products I edited"
///
/// Everything else (another user, no logged in user, a sub page like
/// `/contributor/<user>/2`...) returns null, and keeps opening the website.
///
/// [pathSegments] are expected to be already decoded (eg [Uri.pathSegments]).
UserSearchType? getUserSearchTypeFromDeepLink(
  List<String> pathSegments,
  String? loggedInUserId,
) {
  if (loggedInUserId == null || loggedInUserId.isEmpty) {
    return null;
  }

  // Ignore empty segments (eg: a trailing slash)
  final List<String> segments = pathSegments
      .where((String segment) => segment.isNotEmpty)
      .toList(growable: false);

  if (segments.length != 2 ||
      segments[1].toLowerCase() != loggedInUserId.toLowerCase()) {
    return null;
  }

  return switch (segments[0].toLowerCase()) {
    'contributor' => UserSearchType.CONTRIBUTOR,
    'photographer' => UserSearchType.PHOTOGRAPHER,
    'editor' => UserSearchType.INFORMER,
    _ => null,
  };
}
