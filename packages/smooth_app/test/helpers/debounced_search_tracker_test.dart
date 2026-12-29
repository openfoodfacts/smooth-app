import 'package:flutter_test/flutter_test.dart';
import 'package:matomo_tracker/matomo_tracker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/helpers/analytics_helper.dart';
import 'package:smooth_app/helpers/debounced_search_tracker.dart';

import '../tests_utils/mocks.dart';

// cf. https://github.com/openfoodfacts/smooth-app/issues/6972
void main() {
  const Duration delay = Duration(milliseconds: 1500);
  late List<String> tracked;
  late DebouncedSearchTracker tracker;

  setUp(() {
    tracked = <String>[];
    tracker = DebouncedSearchTracker(
      searchCategory: 'settings',
      delay: delay,
      onTrack: (String search, String searchCategory, int searchCount) =>
          tracked.add('$search,$searchCategory,$searchCount'),
    );
  });

  tearDown(() => tracker.cancel());

  group('DebouncedSearchTracker', () {
    testWidgets('tracks the query once the user stopped typing', (
      WidgetTester tester,
    ) async {
      tracker.onSearch('salt', 3);
      await tester.pump(delay - const Duration(milliseconds: 1));
      expect(tracked, isEmpty);

      await tester.pump(const Duration(milliseconds: 1));
      expect(tracked, <String>['salt,settings,3']);
    });

    testWidgets('only tracks the last query while typing', (
      WidgetTester tester,
    ) async {
      tracker.onSearch('s', 30);
      await tester.pump(const Duration(milliseconds: 500));
      tracker.onSearch('sa', 12);
      await tester.pump(const Duration(milliseconds: 500));
      tracker.onSearch('sal', 2);
      await tester.pump(delay);
      expect(tracked, <String>['sal,settings,2']);
    });

    testWidgets('trims the query, and tracks searches without results', (
      WidgetTester tester,
    ) async {
      tracker.onSearch('  dark mode ', 0);
      await tester.pump(delay);
      expect(tracked, <String>['dark mode,settings,0']);
    });

    testWidgets('does not track empty queries', (WidgetTester tester) async {
      tracker.onSearch('salt', 3);
      tracker.onSearch('   ', 0);
      await tester.pump(delay * 2);
      expect(tracked, isEmpty);
    });

    testWidgets('a rebuild with the same query does not restart the delay', (
      WidgetTester tester,
    ) async {
      tracker.onSearch('salt', 3);
      await tester.pump(const Duration(milliseconds: 1000));
      // e.g. the page is rebuilt after a theme change
      tracker.onSearch('salt', 3);
      await tester.pump(const Duration(milliseconds: 500));
      expect(tracked, <String>['salt,settings,3']);

      // and the same query is not tracked twice
      tracker.onSearch('salt', 3);
      await tester.pump(delay * 2);
      expect(tracked, <String>['salt,settings,3']);
    });

    testWidgets('the same query is tracked again after a cancel', (
      WidgetTester tester,
    ) async {
      tracker.onSearch('salt', 3);
      await tester.pump(delay);
      tracker.cancel();
      tracker.onSearch('salt', 3);
      await tester.pump(delay);
      expect(tracked, <String>['salt,settings,3', 'salt,settings,3']);
    });

    testWidgets('a flush tracks the scheduled query at once, only once', (
      WidgetTester tester,
    ) async {
      tracker.onSearch('salt', 3);
      await tester.pump(const Duration(milliseconds: 500));
      tracker.flush();
      expect(tracked, <String>['salt,settings,3']);

      await tester.pump(delay * 2);
      tracker.flush();
      expect(tracked, <String>['salt,settings,3']);
    });

    testWidgets('a flush does not track a cancelled query', (
      WidgetTester tester,
    ) async {
      tracker.onSearch('salt', 3);
      tracker.cancel();
      tracker.flush();
      expect(tracked, isEmpty);
    });

    testWidgets('does not track a cancelled query', (
      WidgetTester tester,
    ) async {
      tracker.onSearch('salt', 3);
      await tester.pump(const Duration(milliseconds: 500));
      tracker.cancel();
      await tester.pump(delay * 2);
      expect(tracked, isEmpty);
    });

    testWidgets('only sends the query with the user consent', (
      WidgetTester tester,
    ) async {
      SharedPreferences.setMockInitialValues(mockSharedPreferences());
      await mockMatomo();
      final UserPreferences userPreferences =
          await UserPreferences.getUserPreferences();
      await AnalyticsHelper.linkPreferences(userPreferences);
      final DebouncedSearchTracker analyticsTracker = DebouncedSearchTracker(
        searchCategory: 'settings',
        delay: delay,
      );
      List<String> sent() => MatomoTracker.instance.queue
          .map((Map<String, String> event) => event['search'])
          .nonNulls
          .toList();

      MatomoTracker.instance.dropActions();
      await userPreferences.setUserTracking(false);
      analyticsTracker.onSearch('without consent', 0);
      await tester.pump(delay);
      expect(sent(), isEmpty);

      await userPreferences.setUserTracking(true);
      analyticsTracker.onSearch('with consent', 0);
      await tester.pump(delay);
      expect(sent(), <String>['with consent']);
    });
  });
}
