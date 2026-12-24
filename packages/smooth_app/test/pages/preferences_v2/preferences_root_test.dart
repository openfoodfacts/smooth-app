import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:matomo_tracker/matomo_tracker.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/data_models/product_preferences.dart';
import 'package:smooth_app/data_models/user_management_provider.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/food_preferences/pages/introduction_page.dart';
import 'package:smooth_app/pages/food_preferences/pages/summary_page.dart';
import 'package:smooth_app/pages/food_preferences/preferences_page_projects.dart';
import 'package:smooth_app/pages/food_preferences/widgets/attribute_group_page.dart';
import 'package:smooth_app/pages/food_preferences/widgets/food_preference_attribute_row.dart';
import 'package:smooth_app/pages/food_preferences/widgets/food_preferences_navigation_bar.dart';
import 'package:smooth_app/pages/food_preferences/widgets/summary_section.dart';
import 'package:smooth_app/pages/preferences_v2/cards/preference_card.dart';
import 'package:smooth_app/pages/preferences_v2/preferences_page.dart';
import 'package:smooth_app/pages/preferences_v2/roots/default_root.dart';
import 'package:smooth_app/pages/preferences_v2/roots/faq_root.dart';
import 'package:smooth_app/pages/preferences_v2/roots/preferences_root.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/themes/color_provider.dart';
import 'package:smooth_app/themes/contrast_provider.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/autosize_text.dart';
import 'package:smooth_app/widgets/smooth_switch.dart';

import '../../tests_utils/failing_preferences_store.dart';
import '../../tests_utils/local_database_mock.dart';
import '../../tests_utils/mocks.dart';

class _PausingPreferencesStore extends FailingPreferencesStore {
  _PausingPreferencesStore(super.delegate, super.failedKey);

  final Completer<void> resume = Completer<void>();
  int writeCount = 0;

  @override
  Future<bool> setValue(String valueType, String key, Object value) async {
    if (key == failedKey) {
      writeCount++;
      await resume.future;
    }
    return delegate.setValue(valueType, key, value);
  }
}

Future<void> _pumpRoot(WidgetTester tester, PreferencesRoot root) async {
  final UserPreferences userPreferences =
      await UserPreferences.getUserPreferences();
  final ProductPreferences productPreferences = ProductPreferences(
    ProductPreferencesSelection(
      setImportance: userPreferences.setImportance,
      getImportance: userPreferences.getImportance,
      notify: () {},
    ),
  );
  await productPreferences.init(PlatformAssetBundle());
  await userPreferences.init(productPreferences);

  MatomoTracker.instance.dropActions();
  await tester.pumpWidget(
    MockSmoothApp(
      userPreferences,
      UserManagementProvider(),
      productPreferences,
      ThemeProvider(userPreferences),
      TextContrastProvider(userPreferences),
      ColorProvider(userPreferences),
      ChangeNotifierProvider<PreferencesRootSearchController>(
        create: (_) => PreferencesRootSearchController(),
        child: root,
      ),
      localDatabase: MockLocalDatabase(),
    ),
  );
  await tester.pump();
}

List<String> _screenViews() => MatomoTracker.instance.queue
    .map((Map<String, String> event) => event['action_name'] ?? '')
    .where((String name) => name.isNotEmpty)
    .toList();

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    await mockMatomo();
    OpenFoodAPIConfiguration.userAgent = UserAgent(
      name: 'preferences-wizard-test',
    );
    await ProductQuery.setCountry(
      await UserPreferences.getUserPreferences(),
      'fr',
    );
  });

  testWidgets('a pushed settings root reports one screen view', (
    WidgetTester tester,
  ) async {
    await _pumpRoot(tester, const FaqRoot(title: 'FAQ'));

    expect(_screenViews(), <String>['Opened faq_page']);
  });

  testWidgets('the settings tab root reports no screen view', (
    WidgetTester tester,
  ) async {
    await _pumpRoot(
      tester,
      const DefaultPreferencesRoot(
        cards: <PreferenceCard>[],
        customAppBar: SliverToBoxAdapter(child: SizedBox()),
      ),
    );

    expect(_screenViews(), isEmpty);
  });

  for (final PreferencesPageProjects project
      in PreferencesPageProjects.values) {
    group('${project.projectKey} preferences wizard', () {
      const String attributeId = 'labels_organic';
      const String attributeName = 'Organic';

      // A small API response keeps these tests focused on the wizard flow
      void testWizard(String description, WidgetTesterCallback callback) {
        testWidgets(description, (WidgetTester tester) async {
          await http.runWithClient(
            () => callback(tester),
            () => MockClient((http.Request request) async {
              expect(
                request.url,
                AvailableAttributeGroups.getUri(
                  'en',
                  uriHelper: project.getUriProductHelper(),
                ),
              );
              return http.Response(
                jsonEncode(<Map<String, dynamic>>[
                  <String, dynamic>{
                    'id': 'preferences',
                    'name': 'Preferences',
                    'attributes': <Map<String, String>>[
                      <String, String>{
                        // contains only our organic label
                        'id': attributeId,
                        'name': attributeName,
                      },
                    ],
                  },
                ]),
                200,
              );
            }),
          );
        });
      }

      late UserPreferences userPreferences;
      late ProductPreferences productPreferences;

      Future<void> openProjectPreferences(WidgetTester tester) async {
        final AppLocalizations localizations = AppLocalizations.of(
          tester.element(find.byType(PreferencesPage)),
        );
        final Finder projectTile = find.text(project.getTitle(localizations));
        await tester.ensureVisible(projectTile);
        await tester.pumpAndSettle();
        await tester.tap(projectTile);
        await tester.pumpAndSettle();
      }

      Future<void> nextPage(WidgetTester tester) async {
        await tester.tap(
          find.byKey(FoodPreferencesNavigationBar.positiveButtonKey),
        );
        await tester.pumpAndSettle();
      }

      Future<void> goToSummary(WidgetTester tester) async {
        for (int i = 0; i <= 1; i++) {
          final FoodPreferencesNavigationBar navigation = tester.widget(
            find.byType(FoodPreferencesNavigationBar),
          );
          if (navigation.isSummaryPage) {
            break;
          }
          await nextPage(tester);
        }
        expect(find.byType(SummaryPage), findsOneWidget);
      }

      Future<void> pumpPreferences(WidgetTester tester) async {
        final HttpOverrides? previousOverrides = HttpOverrides.current;
        HttpOverrides.global = MockHttpOverrides();
        addTearDown(() => HttpOverrides.global = previousOverrides);
        userPreferences = await UserPreferences.getUserPreferences();
        final SharedPreferences sharedPreferences =
            await SharedPreferences.getInstance();
        for (final String key in sharedPreferences.getKeys()) {
          if (key.startsWith('IMPORTANCE_AS_STRING${project.projectKey}_') ||
              key == 'preferences_wizard_completed_${project.projectKey}' ||
              key == 'unwanted_ingredients_${project.projectKey}') {
            await sharedPreferences.remove(key);
          }
        }
        productPreferences = ProductPreferences(
          ProductPreferencesSelection(
            setImportance: userPreferences.setImportance,
            getImportance: userPreferences.getImportance,
            notify: () {},
          ),
        );
        await productPreferences.init(PlatformAssetBundle());
        await userPreferences.init(productPreferences);
        await ProductQuery.setCountry(userPreferences, 'fr');
        ProductQuery.setLanguage(null, userPreferences, languageCode: 'en');
        await tester.pumpWidget(
          MockSmoothApp(
            userPreferences,
            UserManagementProvider(),
            productPreferences,
            ThemeProvider(userPreferences),
            TextContrastProvider(userPreferences),
            ColorProvider(userPreferences),
            PreferencesPage(),
            localDatabase: MockLocalDatabase(),
          ),
        );
        await tester.pumpAndSettle();
      }

      if (project == PreferencesPageProjects.food) {
        testWizard('leaving the introduction keeps the wizard incomplete', (
          WidgetTester tester,
        ) async {
          await pumpPreferences(tester);
          await openProjectPreferences(tester);
          expect(find.byType(IntroductionPage), findsOneWidget);
          tester.state<NavigatorState>(find.byType(Navigator).last).pop();
          await tester.pumpAndSettle();
          expect(
            userPreferences.hasCompletedPreferencesWizard(project),
            isFalse,
          );
          await openProjectPreferences(tester);
          expect(find.byType(IntroductionPage), findsOneWidget);
        });

        testWizard(
          'abandoning a changed selection from the summary does not save it',
          (WidgetTester tester) async {
            await pumpPreferences(tester);
            await openProjectPreferences(tester);
            await nextPage(tester);
            await tester.tap(find.byType(SmoothSwitch));
            await tester.pumpAndSettle();
            expect(
              tester.widget<SmoothSwitch>(find.byType(SmoothSwitch)).value,
              isTrue,
            );
            await goToSummary(tester);
            // leaving summaryPage without validating preference changes
            tester.state<NavigatorState>(find.byType(Navigator).last).pop();
            await tester.pumpAndSettle();

            final SharedPreferences sharedPreferences =
                await SharedPreferences.getInstance();
            expect(
              sharedPreferences.containsKey(
                'IMPORTANCE_AS_STRING${project.projectKey}_$attributeId',
              ),
              isFalse,
            );
            expect(
              sharedPreferences.containsKey(
                'preferences_wizard_completed_${project.projectKey}',
              ),
              isFalse,
            );
            expect(
              userPreferences.hasCompletedPreferencesWizard(project),
              isFalse,
            );
            await openProjectPreferences(tester);
            expect(find.byType(IntroductionPage), findsOneWidget);
            await nextPage(tester);
            expect(
              tester.widget<SmoothSwitch>(find.byType(SmoothSwitch)).value,
              isFalse,
            );
          },
        );

        testWizard('keeps Validate visible and disabled while saving', (
          WidgetTester tester,
        ) async {
          await pumpPreferences(tester);
          await openProjectPreferences(tester);
          await goToSummary(tester);

          final SharedPreferencesStorePlatform originalStore =
              SharedPreferencesStorePlatform.instance;
          final _PausingPreferencesStore pausingStore =
              _PausingPreferencesStore(
                originalStore,
                'flutter.preferences_wizard_completed_${project.projectKey}',
              );
          SharedPreferencesStorePlatform.instance = pausingStore;
          addTearDown(() {
            if (!pausingStore.resume.isCompleted) {
              pausingStore.resume.complete();
            }
            SharedPreferencesStorePlatform.instance = originalStore;
          });

          final Finder validate = find.byKey(
            FoodPreferencesNavigationBar.positiveButtonKey,
          );
          await tester.tap(validate);
          await tester.pump();
          expect(pausingStore.writeCount, 1);
          expect(tester.widget<TextButton>(validate).onPressed, isNull);
          expect(
            tester
                .widget<AutoSizeText>(
                  find.descendant(
                    of: validate,
                    matching: find.byType(AutoSizeText),
                  ),
                )
                .text,
            AppLocalizations.of(tester.element(validate)).validate,
          );
          await tester.tap(validate);
          await tester.pump();
          expect(pausingStore.writeCount, 1);

          pausingStore.resume.complete();
          await tester.pumpAndSettle();
          expect(
            userPreferences.hasCompletedPreferencesWizard(project),
            isTrue,
          );
          expect(find.byType(SummaryPage), findsNothing);
        });

        testWizard('a failed save stays on the summary and can be retried', (
          WidgetTester tester,
        ) async {
          await pumpPreferences(tester);
          await openProjectPreferences(tester);
          await goToSummary(tester);

          final SharedPreferencesStorePlatform originalStore =
              SharedPreferencesStorePlatform.instance;
          addTearDown(
            () => SharedPreferencesStorePlatform.instance = originalStore,
          );
          SharedPreferencesStorePlatform.instance = FailingPreferencesStore(
            originalStore,
            'flutter.unwanted_ingredients_${project.projectKey}',
          );

          await tester.tap(
            find.byKey(FoodPreferencesNavigationBar.positiveButtonKey),
          );
          await tester.pump();
          expect(find.byType(SummaryPage), findsOneWidget);
          expect(
            find.text("Couldn't save your preferences. Please try again."),
            findsOneWidget,
          );
          expect(
            userPreferences.hasCompletedPreferencesWizard(project),
            isFalse,
          );

          SharedPreferencesStorePlatform.instance = originalStore;
          ScaffoldMessenger.of(tester.element(find.byType(SummaryPage)))
              .hideCurrentSnackBar();
          await nextPage(tester);
          expect(find.byType(SummaryPage), findsNothing);
          expect(
            userPreferences.hasCompletedPreferencesWizard(project),
            isTrue,
          );
        });

        testWizard(
          'validating an edited legacy preference saves the completion flag',
          (WidgetTester tester) async {
            await pumpPreferences(tester);
            final SharedPreferences sharedPreferences =
                await SharedPreferences.getInstance();
            final String completionKey =
                'preferences_wizard_completed_${project.projectKey}';
            await sharedPreferences.setString(
              'IMPORTANCE_AS_STRING${project.projectKey}_$attributeId',
              PreferenceImportance.ID_NOT_IMPORTANT,
            );
            expect(sharedPreferences.containsKey(completionKey), isFalse);

            await openProjectPreferences(tester);
            expect(find.byType(SummaryPage), findsOneWidget);
            await tester.tap(find.byTooltip('Edit'));
            await tester.pumpAndSettle();
            expect(
              tester.widget<SmoothSwitch>(find.byType(SmoothSwitch)).value,
              isFalse,
            );
            await tester.tap(find.byType(SmoothSwitch));
            await tester.pumpAndSettle();
            await goToSummary(tester);
            expect(sharedPreferences.containsKey(completionKey), isFalse);
            // save changes on summary page
            await nextPage(tester);

            expect(sharedPreferences.getBool(completionKey), isTrue);
            expect(
              userPreferences.getImportanceForProject(attributeId, project),
              PreferenceImportance.ID_MANDATORY,
            );

            await openProjectPreferences(
              tester,
            ); // reopen project preferences after initially completing wizard
            expect(find.byType(SummaryPage), findsOneWidget);
            final SummarySection summary = tester.widget(
              find.byType(SummarySection),
            );
            expect(
              summary.selectedAttributes.map(
                (Attribute attribute) => attribute.id,
              ),
              contains(attributeId),
            );
          },
        );
      }

      testWizard(
        'saving an Organic preference reopens the summary with it selected',
        (WidgetTester tester) async {
          // Open the wizard and select Organic.
          await pumpPreferences(tester);
          await openProjectPreferences(tester);
          await nextPage(tester);

          final Finder attributeRow = find.byWidgetPredicate(
            (Widget widget) =>
                widget is FoodPreferenceAttributeRow &&
                widget.attribute.id == attributeId,
          );
          final Finder attributeSwitch = find.descendant(
            of: attributeRow,
            matching: find.byType(SmoothSwitch),
          );
          expect(tester.widget<SmoothSwitch>(attributeSwitch).value, isFalse);
          await tester.tap(attributeSwitch);
          await tester.pumpAndSettle();
          expect(tester.widget<SmoothSwitch>(attributeSwitch).value, isTrue);

          // Validate the choices and check the exact saved value.
          await goToSummary(tester);
          await nextPage(tester);
          expect(
            userPreferences.hasCompletedPreferencesWizard(
              project,
            ),
            isTrue,
          );
          final String savedImportance = userPreferences
              .getImportanceForProject(
                attributeId,
                project,
              );
          expect(savedImportance, PreferenceImportance.ID_MANDATORY);

          // Reopen the wizard and verify the selection appears in the summary.
          await openProjectPreferences(tester);
          expect(find.byType(SummaryPage), findsOneWidget);
          final Finder projectSummary = find.byWidgetPredicate(
            (Widget widget) =>
                widget is SummarySection &&
                widget.group.attributes!.any(
                  (Attribute attribute) => attribute.id == attributeId,
                ),
          );
          expect(
            tester
                .widget<SummarySection>(projectSummary)
                .selectedAttributes
                .map(
                  (Attribute attribute) => attribute.id,
                ),
            contains(attributeId),
          );
          // Editing the group should show Organic still switched on.
          await tester.tap(
            find.descendant(
              of: projectSummary,
              matching: find.byTooltip('Edit'),
            ),
          );
          await tester.pump();
          expect(find.byType(SummaryPage), findsNothing);
          expect(find.byType(AttributeGroupPage), findsOneWidget);
          expect(tester.widget<SmoothSwitch>(attributeSwitch).value, isTrue);
        },
      );
    });
  }
}
