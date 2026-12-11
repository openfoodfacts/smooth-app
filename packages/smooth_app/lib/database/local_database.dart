import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:smooth_app/background/background_task_manager.dart';
import 'package:smooth_app/data_models/up_to_date_product_list_provider.dart';
import 'package:smooth_app/data_models/up_to_date_product_provider.dart';
import 'package:smooth_app/database/abstract_dao.dart';
import 'package:smooth_app/database/dao_folksonomy.dart';
import 'package:smooth_app/database/dao_hive_product.dart';
import 'package:smooth_app/database/dao_instant_string.dart';
import 'package:smooth_app/database/dao_int.dart';
import 'package:smooth_app/database/dao_osm_location.dart';
import 'package:smooth_app/database/dao_product.dart';
import 'package:smooth_app/database/dao_product_last_access.dart';
import 'package:smooth_app/database/dao_product_list.dart';
import 'package:smooth_app/database/dao_string.dart';
import 'package:smooth_app/database/dao_string_list.dart';
import 'package:smooth_app/database/dao_string_list_map.dart';
import 'package:smooth_app/database/dao_transient_folksonomy.dart';
import 'package:smooth_app/database/dao_transient_operation.dart';
import 'package:smooth_app/database/dao_work_barcode.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class LocalDatabase extends ChangeNotifier {
  LocalDatabase._(Database database) : _database = database {
    _upToDateProductProvider = UpToDateProductProvider(this);
    _upToDateProductListProvider = UpToDateProductListProvider(this);
  }

  final Database _database;
  late final UpToDateProductProvider _upToDateProductProvider;
  late final UpToDateProductListProvider _upToDateProductListProvider;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  bool _wasOffline = false;

  Database get database => _database;

  UpToDateProductProvider get upToDate => _upToDateProductProvider;

  UpToDateProductListProvider get upToDateProductList =>
      _upToDateProductListProvider;

  static bool isOfflineConnectivity(List<ConnectivityResult> results) =>
      results.isEmpty ||
      results.every((ConnectivityResult r) => r == ConnectivityResult.none);

  /// Subscribes to connectivity transitions and resumes queued background
  /// tasks when connectivity returns from [ConnectivityResult.none] to an
  /// active network interface.
  void startConnectivityListener({
    Stream<List<ConnectivityResult>>? connectivityStream,
    Future<List<ConnectivityResult>> Function()? checkConnectivity,
    void Function(LocalDatabase localDatabase)? onReconnect,
  }) {
    _connectivitySubscription?.cancel();
    final void Function(LocalDatabase) resumeCallback =
        onReconnect ?? (LocalDatabase db) => BackgroundTaskManager.runAgain(db);

    Future<void> initOfflineState() async {
      try {
        final List<ConnectivityResult> initial =
            await (checkConnectivity != null
                ? checkConnectivity()
                : Connectivity().checkConnectivity());
        _wasOffline = isOfflineConnectivity(initial);
      } catch (_) {
        // Ignore platform channel errors in headless or test environments.
      }
    }

    unawaited(initOfflineState());

    try {
      final Stream<List<ConnectivityResult>> stream =
          connectivityStream ?? Connectivity().onConnectivityChanged;
      _connectivitySubscription = stream.listen((
        List<ConnectivityResult> results,
      ) {
        final bool nowOffline = isOfflineConnectivity(results);
        if (_wasOffline && !nowOffline) {
          resumeCallback(this);
        }
        _wasOffline = nowOffline;
      });
    } catch (_) {
      // Ignore platform channel errors in headless or test environments.
    }
  }

  @override
  void dispose() {
    unawaited(_connectivitySubscription?.cancel());
    _connectivitySubscription = null;
    super.dispose();
  }

  @override
  void notifyListeners() {
    BackgroundTaskManager.runAgain(this);
    super.notifyListeners();
  }

  /// Returns all the pending background task ids.
  ///
  /// Ugly solution to be able to mock hive data.
  List<String> getAllTaskIds(String key) => DaoStringList(this).getAll(key);

  /// Ugly solution to be able to mock hive data.
  int? daoIntGet(String key) => DaoInt(this).get(key);

  /// Ugly solution to be able to mock hive data.
  Future<void> daoIntPut(String key, int? value) =>
      DaoInt(this).put(key, value);

  static Future<LocalDatabase> getLocalDatabase() async {
    // sql from there
    String? databasesRootPath;
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      // as suggested in https://pub.dev/documentation/sqflite/latest/sqflite/getDatabasesPath.html
      final Directory directory = await getLibraryDirectory();
      databasesRootPath = directory.path;
    } else if (Platform.isLinux || Platform.isWindows) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    databasesRootPath ??= await getDatabasesPath();

    final String databasePath = join(databasesRootPath, 'smoothie.db');
    final Database database = await openDatabase(
      databasePath,
      version: 9,
      singleInstance: true,
      onUpgrade: _onUpgrade,
    );

    final LocalDatabase localDatabase = LocalDatabase._(database);

    // only hive from there
    await Hive.initFlutter();
    final List<AbstractDao> daos = <AbstractDao>[
      DaoHiveProduct(localDatabase),
      DaoProductList(localDatabase),
      DaoStringList(localDatabase),
      DaoString(localDatabase),
      DaoInstantString(localDatabase),
      DaoInt(localDatabase),
      DaoStringListMap(localDatabase),
      DaoTransientOperation(localDatabase),
      DaoTransientFolksonomy(localDatabase),
    ];
    for (final AbstractDao dao in daos) {
      dao.registerAdapter();
    }
    for (final AbstractDao dao in daos) {
      await dao.init();
    }

    // Migrations here
    // (no migration for the moment)

    localDatabase.startConnectivityListener();

    return localDatabase;
  }

  @visibleForTesting
  static LocalDatabase createForTesting(Database database) =>
      LocalDatabase._(database);

  static int nowInMillis() => DateTime.now().millisecondsSinceEpoch;

  /// we don't use onCreate and onUpgrade, we use only onUpgrade instead.
  /// checked: from scratch, onUpgrade is called with oldVersion = 0.
  static FutureOr<void> _onUpgrade(
    Database db,
    int oldVersion,
    int newVersion,
  ) async {
    await DaoProduct.onUpgrade(db, oldVersion, newVersion);
    await DaoWorkBarcode.onUpgrade(db, oldVersion, newVersion);
    await DaoProductLastAccess.onUpgrade(db, oldVersion, newVersion);
    await DaoOsmLocation.onUpgrade(db, oldVersion, newVersion);
    await DaoFolksonomy.onUpgrade(db, oldVersion, newVersion);
  }
}
