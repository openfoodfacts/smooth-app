import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path/path.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'path_provider_mock.dart';

/// A real, empty-but-working [LocalDatabase] for tests.
///
/// * sqflite runs on `sqflite_common_ffi`, whatever the host platform.
/// * The sqlite file and the hive boxes live in a dedicated temporary
///   directory, deleted in [dispose].
/// * The global values changed by [create] (sqflite database factory and
///   databases path, path_provider platform) are restored in [dispose].
///
/// Usage:
///
/// ```dart
/// late TestLocalDatabase testDatabase;
/// setUp(() async => testDatabase = await TestLocalDatabase.create());
/// tearDown(() async => testDatabase.dispose());
/// ```
///
/// In `testWidgets`, wrap [create] and [dispose] in `tester.runAsync`, as they
/// do real I/O.
class TestLocalDatabase {
  TestLocalDatabase._(
    this._directory,
    this._previousDatabaseFactory,
    this._previousDatabasesPath,
    this._previousPathProvider,
  );

  static const String _databaseFileName = 'smoothie.db';

  /// The database, available as soon as [create] returns.
  late final LocalDatabase localDatabase;

  final Directory _directory;
  final DatabaseFactory? _previousDatabaseFactory;
  final String _previousDatabasesPath;
  final PathProviderPlatform _previousPathProvider;

  /// Creates a [LocalDatabase] with the same initialization as the app
  /// ([LocalDatabase.getLocalDatabase]), isolated in a temporary directory.
  ///
  /// If the initialization fails, everything it may have left behind (sqlite
  /// handle, hive boxes and adapters, global values, temporary directory) is
  /// cleaned up and the original error is rethrown.
  ///
  /// [initializer] only exists to simulate initialization failures in tests.
  static Future<TestLocalDatabase> create({
    Future<LocalDatabase> Function() initializer =
        LocalDatabase.getLocalDatabase,
  }) async {
    TestWidgetsFlutterBinding.ensureInitialized();
    sqfliteFfiInit();
    final String previousDatabasesPath = await databaseFactoryFfi
        .getDatabasesPath();
    final Directory directory = await Directory.systemTemp.createTemp(
      'smooth_app_test_database_',
    );
    final TestLocalDatabase testDatabase = TestLocalDatabase._(
      directory,
      databaseFactoryOrNull,
      previousDatabasesPath,
      PathProviderPlatform.instance,
    );

    try {
      // sqflite: ffi everywhere, and the database file in the temp directory.
      databaseFactory = databaseFactoryFfi;
      await databaseFactory.setDatabasesPath(directory.path);

      // hive: `Hive.initFlutter()` relies on path_provider.
      PathProviderPlatform.instance = _TemporaryDirectoryPathProvider(
        directory.path,
      );

      testDatabase.localDatabase = await initializer();
      return testDatabase;
    } catch (_) {
      try {
        await testDatabase._cleanUpFailedCreate();
      } catch (_) {
        // Best effort: the initialization error is the one that matters.
      }
      rethrow;
    }
  }

  /// Closes the databases, restores the global values changed by [create] and
  /// deletes the temporary directory.
  Future<void> dispose() async {
    try {
      try {
        await localDatabase.database.close();
      } finally {
        await Hive.close();
      }
    } finally {
      try {
        Hive.resetAdapters();
      } finally {
        await _restoreEnvironment();
      }
    }
  }

  /// Cleans up after an initialization that failed part-way: the
  /// [LocalDatabase] was never returned, so [dispose] cannot be used.
  Future<void> _cleanUpFailedCreate() async {
    try {
      try {
        await _closeSqlite();
      } finally {
        await Hive.close();
      }
    } finally {
      try {
        Hive.resetAdapters();
      } finally {
        await _restoreEnvironment();
      }
    }
  }

  /// Closes the sqlite database possibly left open by a failed initialization.
  ///
  /// It was opened with `singleInstance: true`, so opening it again returns
  /// the same instance, which we can then close.
  Future<void> _closeSqlite() async {
    final String path = join(_directory.path, _databaseFileName);
    if (!await databaseFactoryFfi.databaseExists(path)) {
      return;
    }
    final Database database = await databaseFactoryFfi.openDatabase(
      path,
      options: OpenDatabaseOptions(singleInstance: true),
    );
    await database.close();
  }

  Future<void> _restoreEnvironment() async {
    try {
      PathProviderPlatform.instance = _previousPathProvider;
      databaseFactoryOrNull = _previousDatabaseFactory;
      await databaseFactoryFfi.setDatabasesPath(_previousDatabasesPath);
    } finally {
      await _directory.delete(recursive: true);
    }
  }
}

/// Same as [MockedPathProviderPlatform], but with a dedicated directory.
class _TemporaryDirectoryPathProvider extends MockedPathProviderPlatform {
  _TemporaryDirectoryPathProvider(this._path);

  final String _path;

  @override
  Future<String?> getTemporaryPath() async => _path;

  @override
  Future<String?> getApplicationSupportPath() async => _path;

  @override
  Future<String?> getLibraryPath() async => _path;

  @override
  Future<String?> getApplicationDocumentsPath() async => _path;
}
