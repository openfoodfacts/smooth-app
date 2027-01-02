import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/pages/food_preferences/preferences_page_projects.dart';

import '../../tests_utils/failing_preferences_store.dart';
import '../../tests_utils/mocks.dart';

const String _tagMutedUntil = 'donationAsksMutedUntil';
const String _tagBucket = 'donationTestBucket';
const String _tagStripHiddenUntil = 'donationStripHiddenUntil';
const String _tagProductsLookedUp = 'productsLookedUpSinceAsk';
const String _tagLastCountedBarcode = 'lastCountedBarcode';
const String _tagLastReminderShownAt = 'lastReminderShownAt';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late UserPreferences userPreferences;
  late SharedPreferences sharedPreferences;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    userPreferences = await UserPreferences.getUserPreferences();
    sharedPreferences = await SharedPreferences.getInstance();
  });

  setUp(() async {
    await sharedPreferences.remove(_tagMutedUntil);
    await sharedPreferences.remove(_tagBucket);
    await sharedPreferences.remove(_tagStripHiddenUntil);
    await sharedPreferences.remove(_tagProductsLookedUp);
    await sharedPreferences.remove(_tagLastCountedBarcode);
    await sharedPreferences.remove(_tagLastReminderShownAt);
  });

  group('preferences wizard completion', () {
    setUp(() async {
      for (final String key in sharedPreferences.getKeys()) {
        // clean preferences up before each test run
        if (key.startsWith('preferences_wizard_completed_') ||
            key.startsWith('IMPORTANCE_AS_STRING')) {
          await sharedPreferences.remove(key);
        }
      }
    });

    void simulateWriteFailureForKey(String key) {
      final SharedPreferencesStorePlatform original =
          SharedPreferencesStorePlatform.instance;
      addTearDown(() => SharedPreferencesStorePlatform.instance = original);
      SharedPreferencesStorePlatform.instance = FailingPreferencesStore(
        original,
        key,
      );
    }

    test('a rejected importance write reports a save error', () async {
      const PreferencesPageProjects project = PreferencesPageProjects.food;
      simulateWriteFailureForKey(
        'flutter.IMPORTANCE_AS_STRINGfood_labels_organic',
      );
      await expectLater(
        userPreferences.setImportanceForProject(
          'labels_organic',
          PreferenceImportance.ID_MANDATORY,
          project,
        ),
        throwsStateError,
      );
    });

    test('a rejected completion write restores the persisted flag', () async {
      const PreferencesPageProjects project = PreferencesPageProjects.food;
      await userPreferences.setPreferencesWizardCompleted(false, project);
      simulateWriteFailureForKey('flutter.preferences_wizard_completed_food');
      await expectLater(
        userPreferences.setPreferencesWizardCompleted(true, project),
        throwsStateError,
      );
      expect(userPreferences.hasCompletedPreferencesWizard(project), isFalse);
    });

    for (final PreferencesPageProjects project
        in PreferencesPageProjects.values) {
      test('${project.name} completion is persisted independently', () async {
        expect(userPreferences.hasCompletedPreferencesWizard(project), isFalse);
        await userPreferences.setPreferencesWizardCompleted(true, project);
        expect(
          sharedPreferences.getBool(
            'preferences_wizard_completed_${project.projectKey}',
          ),
          isTrue,
        );

        // ensure other project's hasCompletedPreferencesWizard flags remain untouched
        for (final PreferencesPageProjects other
            in PreferencesPageProjects.values) {
          expect(
            userPreferences.hasCompletedPreferencesWizard(other),
            other == project,
          );
        }
      });

      final String completionKey =
          'preferences_wizard_completed_${project.projectKey}';
      final String importanceKey =
          'IMPORTANCE_AS_STRING${project.projectKey}_labels_organic';

      for (final String importance in <String>[
        PreferenceImportance.ID_NOT_IMPORTANT,
        PreferenceImportance.ID_MANDATORY,
      ]) {
        test(
          '${project.name} legacy saved $importance attribute implies completion without creating a flag',
          () async {
            // Infer completion from preferences saved before completion flags existed
            await sharedPreferences.setString(importanceKey, importance);
            expect(sharedPreferences.containsKey(completionKey), isFalse);
            expect(
              userPreferences.hasCompletedPreferencesWizard(project),
              isTrue,
            );
            expect(sharedPreferences.containsKey(completionKey), isFalse);
            for (final PreferencesPageProjects other
                in PreferencesPageProjects.values) {
              if (other != project) {
                expect(
                  userPreferences.hasCompletedPreferencesWizard(other),
                  isFalse,
                );
              }
            }
          },
        );
      }

      test(
        '${project.name} explicit completion works without saved attributes',
        () async {
          await sharedPreferences.setBool(completionKey, true);
          expect(
            userPreferences.hasCompletedPreferencesWizard(project),
            isTrue,
          );
        },
      );

      test(
        '${project.name} incomplete flag overrides partially saved preferences',
        () async {
          // Validation writes 'false' before saving attributes to storage; if saving is interrupted,
          // a partial write must not be mistaken for a completed legacy wizard
          await sharedPreferences.setBool(completionKey, false);
          await sharedPreferences.setString(
            importanceKey,
            PreferenceImportance.ID_MANDATORY,
          );
          expect(
            userPreferences.hasCompletedPreferencesWizard(project),
            isFalse,
          );
        },
      );
    }
  });

  group('donationAsksMuted', () {
    final DateTime now = DateTime(2026, 9, 19, 12);

    test('is false with nothing set', () {
      expect(userPreferences.donationAsksMutedUntil, isNull);
      expect(userPreferences.donationAsksMuted(now), isFalse);
    });

    test('is true until the mute expires, then false', () async {
      await sharedPreferences.setInt(
        _tagMutedUntil,
        now.add(const Duration(seconds: 1)).millisecondsSinceEpoch,
      );
      expect(userPreferences.donationAsksMuted(now), isTrue);

      await sharedPreferences.setInt(
        _tagMutedUntil,
        now.subtract(const Duration(seconds: 1)).millisecondsSinceEpoch,
      );
      expect(userPreferences.donationAsksMuted(now), isFalse);
    });
  });

  test('muteDonationAsks mutes for the given duration and notifies', () async {
    int notified = 0;
    void onChanged() => notified++;
    userPreferences.addListener(onChanged);
    addTearDown(() => userPreferences.removeListener(onChanged));

    final DateTime before = DateTime.now();
    await userPreferences.muteDonationAsks(const Duration(days: 365));

    final DateTime? mutedUntil = userPreferences.donationAsksMutedUntil;
    expect(mutedUntil, isNotNull);
    expect(
      mutedUntil!.difference(before.add(const Duration(days: 365))).abs(),
      lessThan(const Duration(seconds: 5)),
    );
    expect(userPreferences.donationAsksMuted(DateTime.now()), isTrue);
    expect(
      userPreferences.donationAsksMuted(
        DateTime.now().add(const Duration(days: 366)),
      ),
      isFalse,
    );
    expect(notified, 1);
  });

  group('getDonationTestBucket', () {
    test('draws once in 0..99 and answers the same afterwards', () {
      final int bucket = userPreferences.getDonationTestBucket();

      expect(bucket, inInclusiveRange(0, 99));
      expect(sharedPreferences.getInt(_tagBucket), bucket);
      expect(userPreferences.getDonationTestBucket(), bucket);
    });

    test('keeps a stored bucket', () async {
      await sharedPreferences.setInt(_tagBucket, 42);

      expect(userPreferences.getDonationTestBucket(), 42);
    });
  });

  test('hideDonationStrip hides only the strip, for the given days', () async {
    expect(userPreferences.donationStripHidden(DateTime.now()), isFalse);

    await userPreferences.hideDonationStrip(const Duration(days: 14));

    expect(userPreferences.donationStripHidden(DateTime.now()), isTrue);
    expect(
      userPreferences.donationStripHidden(
        DateTime.now().add(const Duration(days: 15)),
      ),
      isFalse,
    );
    expect(userPreferences.donationAsksMutedUntil, isNull);
  });

  group('countProductLookedUp', () {
    test('the same barcode ten times counts once', () async {
      for (int i = 0; i < 10; i++) {
        await userPreferences.countProductLookedUp('3017620422003');
      }
      expect(userPreferences.productsLookedUpSinceAsk, 1);
      expect(userPreferences.lastCountedBarcode, '3017620422003');
    });

    test(
      'A, B, A counts three: only the immediately last one dedupes',
      () async {
        await userPreferences.countProductLookedUp('A');
        await userPreferences.countProductLookedUp('B');
        await userPreferences.countProductLookedUp('A');
        expect(userPreferences.productsLookedUpSinceAsk, 3);
        expect(userPreferences.lastCountedBarcode, 'A');
      },
    );

    test('a fired-but-unawaited call still lands synchronously', () {
      expect(userPreferences.productsLookedUpSinceAsk, 0);
      // Deliberately not awaited: `DonationReminderScope.initState` cannot
      // await, so a synchronous read right after must already see it.
      unawaited(userPreferences.countProductLookedUp('3017620422003'));
      expect(userPreferences.productsLookedUpSinceAsk, 1);
    });

    test('two unawaited calls for one barcode count once', () {
      unawaited(userPreferences.countProductLookedUp('3017620422003'));
      unawaited(userPreferences.countProductLookedUp('3017620422003'));
      expect(userPreferences.productsLookedUpSinceAsk, 1);
    });
  });

  test('markDonationReminderShown resets the counter and stamps now', () async {
    await userPreferences.countProductLookedUp('3017620422003');
    expect(userPreferences.productsLookedUpSinceAsk, 1);

    final DateTime before = DateTime.now();
    await userPreferences.markDonationReminderShown();

    expect(userPreferences.productsLookedUpSinceAsk, 0);
    final DateTime? shownAt = userPreferences.lastReminderShownAt;
    expect(shownAt, isNotNull);
    expect(
      shownAt!.difference(before).abs(),
      lessThan(const Duration(seconds: 5)),
    );
  });
}
