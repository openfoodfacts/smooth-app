import 'package:flutter_test/flutter_test.dart';
import 'package:matomo_tracker/matomo_tracker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/helpers/analytics_helper.dart';

import '../tests_utils/mocks.dart';

// Separate file because MatomoTracker and UserPreferences are per-isolate
// singletons and this test verifies Matomo stays uninitialized without consent.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'initMatomo does not initialize when userTracking is false after linkPreferences',
    () async {
      SharedPreferences.setMockInitialValues(mockSharedPreferences());
      mockMatomoPlatformChannels();
      final UserPreferences userPreferences =
          await UserPreferences.getUserPreferences();
      expect(userPreferences.userTracking, isFalse);

      await AnalyticsHelper.linkPreferences(userPreferences);
      await AnalyticsHelper.initMatomo(
        false,
        dispatchSettings: const DispatchSettings.nonPersistent(),
      );

      expect(AnalyticsHelper.isEnabled, isFalse);
      expect(MatomoTracker.instance.initialized, isFalse);
    },
  );
}
