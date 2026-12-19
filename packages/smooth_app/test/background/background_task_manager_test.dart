import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:smooth_app/background/background_task.dart';
import 'package:smooth_app/background/background_task_manager.dart';
import 'package:smooth_app/background/background_task_queue.dart';
import 'package:smooth_app/database/dao_instant_string.dart';
import 'package:smooth_app/database/dao_int.dart';
import 'package:smooth_app/database/dao_string_list.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../tests_utils/local_database_mock.dart';

class _TestLocalDatabase extends MockLocalDatabase {
  final Map<String, int?> _ints = <String, int?>{};

  @override
  int? daoIntGet(String key) => _ints[key];

  @override
  Future<void> daoIntPut(String key, int? value) async {
    _ints[key] = value;
  }

  @override
  void notifyListeners() {
    // No-op in unit test to avoid re-entrant BackgroundTaskManager.runAgain.
  }
}

class _FailingBackgroundTask extends BackgroundTask {
  _FailingBackgroundTask({
    required this.errorToThrow,
    String uniqueId = 'task_1',
  }) : super.fromJson(<String, dynamic>{
         'processName': 'TEST_TASK',
         'uniqueId': uniqueId,
         'languageCode': 'en',
         'user': '{}',
         'country': 'en',
         'stamp': 'stamp_1',
       });

  final Object errorToThrow;
  int executeCount = 0;

  @override
  Future<void> execute(LocalDatabase localDatabase) async {
    executeCount++;
    throw errorToThrow;
  }

  @override
  Future<void> preExecute(LocalDatabase localDatabase) async {}

  @override
  (String, AlignmentGeometry)? getFloatingMessage(
    AppLocalizations appLocalizations,
  ) => null;
}

class _FakeDatabase implements Database {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late Directory directory;
  late _TestLocalDatabase localDatabase;

  setUp(() async {
    BackgroundTaskManager.resetInstancesForTesting();
    directory = await Directory.systemTemp.createTemp('bg_task_manager_test_');
    Hive.init(directory.path);
    localDatabase = _TestLocalDatabase();
    await DaoInt(localDatabase).init();
    await DaoInstantString(localDatabase).init();
    await DaoStringList(localDatabase).init();
  });

  tearDown(() async {
    BackgroundTaskManager.resetInstancesForTesting();
    await Hive.close();
    Hive.resetAdapters();
    await directory.delete(recursive: true);
  });

  test(
    '_runAsync resets _running to false and does not increment stale counter on wrapped ClientException',
    () async {
      final BackgroundTaskManager manager = BackgroundTaskManager.getInstance(
        localDatabase,
        queue: BackgroundTaskQueue.fast,
      );
      final _FailingBackgroundTask task = _FailingBackgroundTask(
        errorToThrow: http.ClientException(
          'ClientException with SocketException: Failed host lookup: world.openfoodfacts.org (OS Error: No address associated with hostname, errno = 7)',
        ),
      );

      await manager.runAsyncForTesting(
        forceNowIfPossible: true,
        getTasksOverride: () async => <BackgroundTask>[task],
      );

      expect(manager.isRunning, isFalse);
      expect(task.executeCount, 1);
      expect(
        localDatabase.daoIntGet(BackgroundTaskQueue.fast.tagLastStartTimestamp),
        isNull,
      );
      expect(
        DaoInstantString(localDatabase).get(
          BackgroundTaskManager.taskIdToErrorDaoInstantStringKey(task.uniqueId),
        ),
        BackgroundTaskManager.taskStatusNoInternet,
      );
      expect(
        DaoInt(
          localDatabase,
        ).get(BackgroundTaskManager.taskIdToCountDaoIntKey(task.uniqueId)),
        isNull,
      );

      // Verify a subsequent run is NOT deadlocked and executes again.
      await manager.runAsyncForTesting(
        forceNowIfPossible: true,
        getTasksOverride: () async => <BackgroundTask>[task],
      );
      expect(manager.isRunning, isFalse);
      expect(task.executeCount, 2);
      expect(
        DaoInt(
          localDatabase,
        ).get(BackgroundTaskManager.taskIdToCountDaoIntKey(task.uniqueId)),
        isNull,
      );
    },
  );

  test(
    '_runAsync resets _running to false and does not increment stale counter on SocketException',
    () async {
      final BackgroundTaskManager manager = BackgroundTaskManager.getInstance(
        localDatabase,
        queue: BackgroundTaskQueue.fast,
      );
      final _FailingBackgroundTask task = _FailingBackgroundTask(
        uniqueId: 'task_socket',
        errorToThrow: const SocketException('Network is unreachable'),
      );

      await manager.runAsyncForTesting(
        forceNowIfPossible: true,
        getTasksOverride: () async => <BackgroundTask>[task],
      );

      expect(manager.isRunning, isFalse);
      expect(
        DaoInt(
          localDatabase,
        ).get(BackgroundTaskManager.taskIdToCountDaoIntKey(task.uniqueId)),
        isNull,
      );
    },
  );

  test(
    'LocalDatabase connectivity listener resumes BackgroundTaskManager when returning online',
    () async {
      final LocalDatabase db = LocalDatabase.createForTesting(_FakeDatabase());
      final StreamController<List<ConnectivityResult>> controller =
          StreamController<List<ConnectivityResult>>();
      int resumeCalls = 0;

      db.startConnectivityListener(
        connectivityStream: controller.stream,
        checkConnectivity: () async => <ConnectivityResult>[
          ConnectivityResult.wifi,
        ],
        onReconnect: (_) => resumeCalls++,
      );
      await Future<void>.delayed(Duration.zero);

      // Still online -> no resume trigger
      controller.add(<ConnectivityResult>[ConnectivityResult.mobile]);
      await Future<void>.delayed(Duration.zero);
      expect(resumeCalls, 0);

      // Transition to offline -> no resume trigger
      controller.add(<ConnectivityResult>[ConnectivityResult.none]);
      await Future<void>.delayed(Duration.zero);
      expect(resumeCalls, 0);

      // Transition from offline back to Wi-Fi -> triggers resume
      controller.add(<ConnectivityResult>[ConnectivityResult.wifi]);
      await Future<void>.delayed(Duration.zero);
      expect(resumeCalls, 1);

      // Already online -> switching interface should not re-trigger
      controller.add(<ConnectivityResult>[ConnectivityResult.mobile]);
      await Future<void>.delayed(Duration.zero);
      expect(resumeCalls, 1);

      db.dispose();
      await controller.close();
    },
  );
}
