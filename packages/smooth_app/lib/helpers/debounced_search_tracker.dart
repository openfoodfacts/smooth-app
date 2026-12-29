import 'dart:async';

import 'package:smooth_app/helpers/analytics_helper.dart';

/// Tracks a search query once the user stopped typing.
///
/// Useful for searches that are performed at each keystroke: we don't want to
/// track "s", "sa", "sal" and "salt", only "salt".
/// Only with the user consent for analytics.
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

  /// Tracks the scheduled query.
  void Function()? _trackPending;

  /// Latest query (and its number of results), scheduled or tracked.
  String? _latestSearch;

  static void _trackWithAnalytics(
    String search,
    String searchCategory,
    int searchCount,
  ) {
    // Free text: without the user consent, not even sent anonymously.
    if (!AnalyticsHelper.isEnabled) {
      return;
    }
    AnalyticsHelper.trackSearch(
      search: search,
      searchCategory: searchCategory,
      searchCount: searchCount,
    );
  }

  /// Tracks [query] and its number of results after [delay], unless another
  /// query comes in the meantime. Empty queries are not tracked.
  ///
  /// Can be called at each build: the same query (with the same number of
  /// results) doesn't restart the delay, and is not tracked twice.
  void onSearch(String query, int resultsCount) {
    final String search = query.trim();
    final String latestSearch = '$search,$resultsCount';
    if (latestSearch == _latestSearch) {
      return;
    }
    cancel();
    _latestSearch = latestSearch;
    if (search.isEmpty) {
      return;
    }
    _trackPending = () => _onTrack(search, searchCategory, resultsCount);
    _timer = Timer(delay, flush);
  }

  /// Tracks the scheduled query now, if any (e.g. the user leaves the page).
  void flush() {
    final void Function()? trackPending = _trackPending;
    _timer?.cancel();
    _timer = null;
    _trackPending = null;
    trackPending?.call();
  }

  /// Cancels the pending tracking, if any (e.g. the search was cleared).
  void cancel() {
    _timer?.cancel();
    _timer = null;
    _trackPending = null;
    _latestSearch = null;
  }
}
