import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/background/background_task_queue.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/database/dao_instant_string.dart';
import 'package:smooth_app/database/dao_int.dart';
import 'package:smooth_app/database/dao_string_list.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/product/simple_input/simple_input_page_helpers.dart';
import 'package:smooth_app/query/product_query.dart';

import '../../../tests_utils/local_database_mock.dart';
import '../../../tests_utils/mocks.dart';

void main() {
  late Directory tempDir;
  final LocalDatabase mockLocalDatabase = MockLocalDatabase();

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    tempDir = await Directory.systemTemp.createTemp('flutter_test_hive');
    Hive.init(tempDir.path);
    await DaoInstantString(mockLocalDatabase).init();
    await DaoStringList(mockLocalDatabase).init();
    await DaoInt(mockLocalDatabase).init();

    SharedPreferences.setMockInitialValues(mockSharedPreferences());
    final UserPreferences userPreferences =
        await UserPreferences.getUserPreferences();
    await ProductQuery.setCountry(userPreferences, 'fr');
  });

  tearDownAll(() async {
    await Hive.close();
    await tempDir.delete(recursive: true);
  });

  // Uses the brands helper: the method is the same for every helper.
  testWidgets('an accepted brand suggestion is queued for submission', (
    WidgetTester tester,
  ) async {
    late BuildContext context;
    await tester.pumpWidget(
      ChangeNotifierProvider<LocalDatabase>.value(
        value: mockLocalDatabase,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (BuildContext builderContext) {
              context = builderContext;
              return const SizedBox();
            },
          ),
        ),
      ),
    );

    const String barcode = '1234567890123';
    final SimpleInputPageBrandsHelper brandsHelper =
        SimpleInputPageBrandsHelper();
    brandsHelper.reInit(Product(barcode: barcode), backgroundTask: true);
    brandsHelper.robotoffQuestionsNotifier.value =
        <RobotoffQuestion, InsightAnnotation?>{
          const RobotoffQuestion(
            insightId: 'insight-id-1',
            barcode: barcode,
            value: 'brand-1',
          ): null,
          // Left unanswered: nothing should be queued for it.
          const RobotoffQuestion(
            insightId: 'insight-id-2',
            barcode: barcode,
            value: 'brand-2',
          ): null,
        };
    brandsHelper.addTerm('brand-1');

    // Pretends a run has just started, so that nothing is uploaded.
    await mockLocalDatabase.daoIntPut(
      BackgroundTaskQueue.fast.tagLastStartTimestamp,
      LocalDatabase.nowInMillis(),
    );

    await tester.runAsync(() => brandsHelper.saveRobotoffAnswers(context));

    final List<String> taskIds = DaoStringList(
      mockLocalDatabase,
    ).getAll(BackgroundTaskQueue.fast.tagTaskQueue);
    expect(taskIds, hasLength(1));

    final String json = DaoInstantString(
      mockLocalDatabase,
    ).get('task:${taskIds.single}')!;
    final Map<String, dynamic> task = jsonDecode(json) as Map<String, dynamic>;
    expect(task['barcode'], barcode);
    expect(task['insightId'], 'insight-id-1');
    expect(task['insightAnnotation'], InsightAnnotation.YES.value);
  });
}
