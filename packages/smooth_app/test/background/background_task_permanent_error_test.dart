import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_app/background/background_task_barcode.dart';
import 'package:smooth_app/background/background_task_details.dart';
import 'package:smooth_app/background/background_task_manager.dart';
import 'package:smooth_app/background/background_task_queue.dart';
import 'package:smooth_app/background/non_retryable_background_task_exception.dart';
import 'package:smooth_app/background/operation_type.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/database/dao_instant_string.dart';
import 'package:smooth_app/database/dao_int.dart';
import 'package:smooth_app/database/dao_string_list.dart';
import 'package:smooth_app/query/product_query.dart';
import 'package:smooth_app/services/logs/smooth_log_levels.dart';
import 'package:smooth_app/services/logs/smooth_logs_service.dart';
import 'package:smooth_app/services/smooth_services.dart';
import 'package:sqflite/sqflite.dart';

import '../tests_utils/local_database_mock.dart';

class _MockDatabase extends Mock implements Database {
  @override
  Future<List<Map<String, Object?>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  }) async => <Map<String, Object?>>[];
}

class _TestLocalDatabase extends MockLocalDatabase {
  final Database _database = _MockDatabase();

  @override
  Database get database => _database;

  @override
  List<String> getAllTaskIds(String key) => DaoStringList(this).getAll(key);

  @override
  void notifyListeners() {}
}

class _RecordingHttpHelper extends HttpHelper {
  _RecordingHttpHelper({required this.postResponseBody}) : super.internal();

  final String postResponseBody;

  int postCallCount = 0;
  int getCallCount = 0;

  @override
  Future<http.Response> doPostRequest(
    Uri uri,
    Map<String, String> body,
    User? user, {
    required UriHelper uriHelper,
    required bool addCredentialsToBody,
    bool addCredentialsToHeader = false,
  }) async {
    postCallCount++;
    return http.Response(postResponseBody, 200);
  }

  @override
  Future<http.Response> doGetRequest(
    Uri uri, {
    required UriHelper uriHelper,
    User? user,
    String? bearerToken,
    bool addCookiesToHeader = false,
    bool addCredentialsToHeader = false,
  }) async {
    getCallCount++;
    return http.Response('{"status":"failure"}', 200);
  }
}

class _RecordingLogService implements AppLogService {
  final List<(LogLevel, String, dynamic)> entries =
      <(LogLevel, String, dynamic)>[];

  @override
  Future<void> init() async {}

  @override
  void log(
    LogLevel level,
    String message, {
    String? tag,
    dynamic ex,
    StackTrace? stacktrace,
  }) {
    entries.add((level, message, ex));
  }

  @override
  void d(String message, {String? tag, dynamic ex, StackTrace? stacktrace}) =>
      log(LogLevel.debug, message, tag: tag, ex: ex, stacktrace: stacktrace);

  @override
  void e(String message, {String? tag, dynamic ex, StackTrace? stacktrace}) =>
      log(LogLevel.error, message, tag: tag, ex: ex, stacktrace: stacktrace);

  @override
  void i(String message, {String? tag, dynamic ex, StackTrace? stacktrace}) =>
      log(LogLevel.info, message, tag: tag, ex: ex, stacktrace: stacktrace);

  @override
  void v(String message, {String? tag, dynamic ex, StackTrace? stacktrace}) =>
      log(LogLevel.verbose, message, tag: tag, ex: ex, stacktrace: stacktrace);

  @override
  void w(String message, {String? tag, dynamic ex, StackTrace? stacktrace}) =>
      log(LogLevel.warning, message, tag: tag, ex: ex, stacktrace: stacktrace);

  @override
  List<String> get logFilesPaths => <String>[];
}

BackgroundTaskDetails _createDetailsTask({
  required String uniqueId,
  required String barcode,
}) {
  final Product product = Product(barcode: barcode, productName: 'Test');
  return BackgroundTaskDetails.fromJson(<String, dynamic>{
    'processName': OperationType.details.processName,
    'uniqueId': uniqueId,
    'languageCode': OpenFoodFactsLanguage.ENGLISH.offTag,
    'user': jsonEncode(
      const User(userId: 'test-user', password: 'test-password').toJson(),
    ),
    'country': OpenFoodFactsCountry.FRANCE.offTag,
    'stamp': BackgroundTaskDetails.getStamp(
      barcode,
      BackgroundTaskDetailsStamp.basicDetails.tag,
    ),
    'barcode': barcode,
    'productType': ProductType.food.offTag,
    'inputMap': jsonEncode(product.toJson()),
  });
}

void main() {
  late Directory tempDir;
  late _TestLocalDatabase localDatabase;
  late HttpHelper originalHttpHelper;
  late _RecordingLogService logRecorder;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final UserPreferences userPreferences =
        await UserPreferences.getUserPreferences();
    ProductQuery.setQueryType(userPreferences);
    await ProductQuery.initCountry(userPreferences);

    tempDir = await Directory.systemTemp.createTemp('bg_task_perm_error_test_');
    Hive.init(tempDir.path);
    localDatabase = _TestLocalDatabase();
    await DaoInt(localDatabase).init();
    await DaoInstantString(localDatabase).init();
    await DaoStringList(localDatabase).init();
    BackgroundTaskManager.resetForTesting();

    OpenFoodAPIConfiguration.userAgent = UserAgent(name: 'smooth-test');
    OpenFoodAPIConfiguration.globalUser = const User(
      userId: 'test-user',
      password: 'test-password',
    );
    OpenFoodAPIConfiguration.globalLanguages = <OpenFoodFactsLanguage>[
      OpenFoodFactsLanguage.ENGLISH,
    ];
    OpenFoodAPIConfiguration.globalCountry = OpenFoodFactsCountry.FRANCE;

    originalHttpHelper = HttpHelper.instance;
    logRecorder = _RecordingLogService();
    await Logs.attach(logRecorder);
  });

  tearDown(() async {
    Logs.detach(logRecorder);
    HttpHelper.instance = originalHttpHelper;
    BackgroundTaskManager.resetForTesting();
    await Hive.close();
    Hive.resetAdapters();
    await tempDir.delete(recursive: true);
  });

  group('BackgroundTaskBarcode.isBarcodeToBeIgnored', () {
    test('ignores null, empty, whitespace-only, and forbidden barcodes', () {
      expect(BackgroundTaskBarcode.isBarcodeToBeIgnored(null, null), isTrue);
      expect(BackgroundTaskBarcode.isBarcodeToBeIgnored('', null), isTrue);
      expect(BackgroundTaskBarcode.isBarcodeToBeIgnored('   ', null), isTrue);
      expect(BackgroundTaskBarcode.isBarcodeToBeIgnored('\t\n', null), isTrue);
      expect(
        BackgroundTaskBarcode.isBarcodeToBeIgnored('93270067481501', null),
        isTrue,
      );
      expect(
        BackgroundTaskBarcode.isBarcodeToBeIgnored('093270067481501', null),
        isTrue,
      );
    });

    test('allows valid EAN, UPC-A, ISBN, and internal barcodes', () {
      expect(
        BackgroundTaskBarcode.isBarcodeToBeIgnored('3017620422003', null),
        isFalse,
      );
      expect(
        BackgroundTaskBarcode.isBarcodeToBeIgnored('12345670', null),
        isFalse,
      );
      expect(
        BackgroundTaskBarcode.isBarcodeToBeIgnored('012345678905', null),
        isFalse,
      );
      expect(
        BackgroundTaskBarcode.isBarcodeToBeIgnored('9780140449136', null),
        isFalse,
      );
      expect(
        BackgroundTaskBarcode.isBarcodeToBeIgnored('123456', null),
        isFalse,
      );
    });
  });

  group('BackgroundTaskDetails & BackgroundTaskBarcode permanent errors', () {
    test(
      'throws NonRetryableBackgroundTaskException and skips refresh on invalid code response',
      () async {
        final _RecordingHttpHelper httpHelper = _RecordingHttpHelper(
          postResponseBody:
              '{"status":0,"status_verbose":"no code or invalid code"}',
        );
        HttpHelper.instance = httpHelper;

        final BackgroundTaskDetails task = _createDetailsTask(
          uniqueId: 'D;1;invalid-code;;;;food',
          barcode: 'invalid-code',
        );

        await expectLater(
          () => task.execute(localDatabase),
          throwsA(isA<NonRetryableBackgroundTaskException>()),
        );
        expect(httpHelper.postCallCount, 1);
        expect(httpHelper.getCallCount, 0);
      },
    );

    test(
      'throws NonRetryableBackgroundTaskException without HTTP calls for blank persisted barcode',
      () async {
        final _RecordingHttpHelper httpHelper = _RecordingHttpHelper(
          postResponseBody: '{"status":1,"status_verbose":"fields saved"}',
        );
        HttpHelper.instance = httpHelper;

        final BackgroundTaskDetails task = _createDetailsTask(
          uniqueId: 'D;2;;;;;food',
          barcode: '',
        );

        await expectLater(
          () => task.execute(localDatabase),
          throwsA(isA<NonRetryableBackgroundTaskException>()),
        );
        expect(httpHelper.postCallCount, 0);
        expect(httpHelper.getCallCount, 0);
      },
    );

    test(
      'throws retryable Exception and refreshes product on non-permanent API error',
      () async {
        final _RecordingHttpHelper httpHelper = _RecordingHttpHelper(
          postResponseBody: '{"status":0,"status_verbose":"temporary error"}',
        );
        HttpHelper.instance = httpHelper;

        final BackgroundTaskDetails task = _createDetailsTask(
          uniqueId: 'D;3;3017620422003;;;;food',
          barcode: '3017620422003',
        );

        await expectLater(
          () => task.execute(localDatabase),
          throwsA(
            isA<Exception>().having(
              (Exception e) => e is NonRetryableBackgroundTaskException,
              'isNonRetryable',
              isFalse,
            ),
          ),
        );
        expect(httpHelper.postCallCount, 1);
        expect(httpHelper.getCallCount, 1);
      },
    );
  });

  group('BackgroundTaskManager permanent error handling', () {
    Future<void> persistTask(
      BackgroundTaskDetails task,
      BackgroundTaskQueue queue,
    ) async {
      await DaoInstantString(
        localDatabase,
      ).put('task:${task.uniqueId}', jsonEncode(task.toJson()));
      await DaoStringList(localDatabase).add(queue.tagTaskQueue, task.uniqueId);
    }

    test(
      'marks task stale on first NonRetryableBackgroundTaskException, logs warning, and never retries',
      () async {
        final _RecordingHttpHelper httpHelper = _RecordingHttpHelper(
          postResponseBody:
              '{"status":0,"status_verbose":"no code or invalid code"}',
        );
        HttpHelper.instance = httpHelper;

        final BackgroundTaskDetails task = _createDetailsTask(
          uniqueId: 'D;10;bad-code;;;;food',
          barcode: 'bad-code',
        );
        await persistTask(task, BackgroundTaskQueue.fast);

        final BackgroundTaskManager manager = BackgroundTaskManager.getInstance(
          localDatabase,
          queue: BackgroundTaskQueue.fast,
        );

        await manager.runForTesting();

        final DaoInt daoInt = DaoInt(localDatabase);
        final DaoInstantString daoInstantString = DaoInstantString(
          localDatabase,
        );

        expect(httpHelper.postCallCount, 1);
        expect(httpHelper.getCallCount, 0);
        expect(
          daoInt.get(
            BackgroundTaskManager.taskIdToCountDaoIntKey(task.uniqueId),
          ),
          1,
        );
        expect(
          daoInt.get(
            BackgroundTaskManager.taskIdToStaleStatusDaoIntKey(task.uniqueId),
          ),
          1,
        );
        expect(
          daoInstantString.get(
            BackgroundTaskManager.taskIdToErrorDaoInstantStringKey(
              task.uniqueId,
            ),
          ),
          contains(Status.invalidCodeErrorMessage),
        );
        // Task stays in the queue so it remains visible in OfflineTaskPage.
        expect(
          DaoStringList(
            localDatabase,
          ).getAll(BackgroundTaskQueue.fast.tagTaskQueue),
          contains(task.uniqueId),
        );
        // Logged as warning, not error.
        expect(
          logRecorder.entries.where(
            ((LogLevel, String, dynamic) e) => e.$1 == LogLevel.warning,
          ),
          isNotEmpty,
        );
        expect(
          logRecorder.entries.where(
            ((LogLevel, String, dynamic) e) => e.$1 == LogLevel.error,
          ),
          isEmpty,
        );

        // Subsequent run must skip the stale task without retrying.
        await manager.runForTesting();
        expect(httpHelper.postCallCount, 1);
        expect(httpHelper.getCallCount, 0);
        expect(
          daoInt.get(
            BackgroundTaskManager.taskIdToCountDaoIntKey(task.uniqueId),
          ),
          1,
        );
      },
    );

    test(
      'keeps retrying and logging error for transient non-permanent failures',
      () async {
        final _RecordingHttpHelper httpHelper = _RecordingHttpHelper(
          postResponseBody: '{"status":0,"status_verbose":"temporary failure"}',
        );
        HttpHelper.instance = httpHelper;

        final BackgroundTaskDetails task = _createDetailsTask(
          uniqueId: 'D;11;3017620422003;;;;food',
          barcode: '3017620422003',
        );
        await persistTask(task, BackgroundTaskQueue.fast);

        final BackgroundTaskManager manager = BackgroundTaskManager.getInstance(
          localDatabase,
          queue: BackgroundTaskQueue.fast,
        );

        await manager.runForTesting();

        final DaoInt daoInt = DaoInt(localDatabase);
        expect(httpHelper.postCallCount, 1);
        expect(httpHelper.getCallCount, 1);
        expect(
          daoInt.get(
            BackgroundTaskManager.taskIdToCountDaoIntKey(task.uniqueId),
          ),
          1,
        );
        expect(
          daoInt.get(
            BackgroundTaskManager.taskIdToStaleStatusDaoIntKey(task.uniqueId),
          ),
          isNull,
        );
        expect(
          logRecorder.entries.where(
            ((LogLevel, String, dynamic) e) => e.$1 == LogLevel.error,
          ),
          isNotEmpty,
        );

        // Subsequent run retries the task.
        await manager.runForTesting();
        expect(httpHelper.postCallCount, 2);
        expect(
          daoInt.get(
            BackgroundTaskManager.taskIdToCountDaoIntKey(task.uniqueId),
          ),
          2,
        );
      },
    );
  });
}
