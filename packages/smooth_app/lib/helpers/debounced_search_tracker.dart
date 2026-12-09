import 'dart:async';

import 'package:smooth_app/helpers/analytics_helper.dart';

/// Tracks a search query once the user stopped typing.
///
/// Useful for searches that are performed at each keystroke: we don't want to
/// track "s", "sa", "sal" and "salt", only "salt".
class DebouncedSearchTracker {
  DebouncedSearchTracker({
    required this.searchCategory,
    this.delay = const Duration(milliseconds: 1500),
    void Function(String search, String searchCategory, int searchCount)?
    onTrack,
  }) : _onTrack = onTrack ?? _trackWithAnalytics;

  final String searchCategory;
  final Duration delay;
  final void Function(String search, String searchCategory, int searchCount)
  _onTrack;

  Timer? _timer;

  static void _trackWithAnalytics(
    String search,
    String searchCategory,
    int searchCount,
  ) => AnalyticsHelper.trackSearch(
    search: search,
    searchCategory: searchCategory,
    searchCount: searchCount,
  );

  /// Tracks [query] and its number of results after [delay], unless another
  /// query comes in the meantime. Empty queries are not tracked.
  void onSearch(String query, int resultsCount) {
    cancel();
    final String search = query.trim();
    if (search.isEmpty) {
      return;
    }
    _timer = Timer(delay, () => _onTrack(search, searchCategory, resultsCount));
  }

  /// Cancels the pending tracking, if any (e.g. the search was cleared).
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }
}
