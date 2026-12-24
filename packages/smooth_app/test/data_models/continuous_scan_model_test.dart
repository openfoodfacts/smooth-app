import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:smooth_app/data_models/continuous_scan_model.dart';
import 'package:smooth_app/data_models/fetched_product.dart';
import 'package:smooth_app/data_models/up_to_date_product_list_provider.dart';
import 'package:smooth_app/database/dao_product.dart';
import 'package:smooth_app/database/dao_product_list.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../tests_utils/local_database_mock.dart';

void main() {
  late Directory directory;
  late Database database;
  late _TestLocalDatabase localDatabase;

  setUpAll(sqfliteFfiInit);

  setUp(() async {
    directory = await Directory.systemTemp.createTemp(
      'continuous_scan_model_test_',
    );
    Hive.init(directory.path);
    database = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(
        version: 9,
        onCreate: (Database db, int version) => DaoProduct.onUpgrade(
          db,
          0,
          version,
        ),
      ),
    );
    localDatabase = _TestLocalDatabase(database);
    final DaoProductList daoProductList = DaoProductList(localDatabase);
    daoProductList.registerAdapter();
    await daoProductList.init();
  });

  tearDown(() async {
    await database.close();
    await Hive.close();
    Hive.resetAdapters();
    await directory.delete(recursive: true);
  });

  Future<ContinuousScanModel> createModel({
    required Future<FetchedProduct> Function(String barcode) barcodeFetcher,
  }) async {
    final ContinuousScanModel model = ContinuousScanModel(
      barcodeFetcher: barcodeFetcher,
    );
    expect(await model.load(localDatabase), same(model));
    return model;
  }

  test('cancelled lookup transitions out of loading', () async {
    final ContinuousScanModel model = await createModel(
      barcodeFetcher: (_) async => const FetchedProduct.userCancelled(),
    );

    await model.onScan('1234567');

    await _waitForState(
      model,
      '1234567',
      ScannedProductState.CANCELLED,
    );
  });

  test('empty lookup transitions to not found', () async {
    final ContinuousScanModel model = await createModel(
      barcodeFetcher: (_) async => const FetchedProduct.internetNotFound(),
    );

    await model.onScan('1234567');

    await _waitForState(
      model,
      '1234567',
      ScannedProductState.NOT_FOUND,
    );
  });

  test('escaped lookup exception transitions to retryable error', () async {
    final ContinuousScanModel model = await createModel(
      barcodeFetcher: (_) => Future<FetchedProduct>.error(
        StateError('connectivity diagnostic failed'),
      ),
    );

    await model.onScan('1234567');

    await _waitForState(
      model,
      '1234567',
      ScannedProductState.ERROR_INTERNET,
    );
    expect(model.canRetryBarcodeFetch('1234567'), isTrue);
  });

  test('concurrent retries are blocked and retry count is capped', () async {
    final Completer<FetchedProduct> pendingRetry = Completer<FetchedProduct>();
    int fetchCount = 0;
    final ContinuousScanModel model = await createModel(
      barcodeFetcher: (_) {
        fetchCount++;
        if (fetchCount == 2) {
          return pendingRetry.future;
        }
        return Future<FetchedProduct>.value(
          const FetchedProduct.error(
            exceptionString: 'temporary failure',
            isConnected: true,
          ),
        );
      },
    );

    await model.onScan('1234567');
    await _waitForState(
      model,
      '1234567',
      ScannedProductState.ERROR_INTERNET,
    );

    final Future<bool> firstRetry = model.retryBarcodeFetch('1234567');
    expect(await model.retryBarcodeFetch('1234567'), isFalse);
    await _waitFor(() => fetchCount == 2);
    pendingRetry.complete(
      const FetchedProduct.error(
        exceptionString: 'temporary failure',
        isConnected: true,
      ),
    );
    expect(await firstRetry, isTrue);
    await _waitForState(
      model,
      '1234567',
      ScannedProductState.ERROR_INTERNET,
    );

    expect(await model.retryBarcodeFetch('1234567'), isTrue);
    expect(await model.retryBarcodeFetch('1234567'), isTrue);
    expect(await model.retryBarcodeFetch('1234567'), isFalse);
    expect(fetchCount, ContinuousScanModel.maxBarcodeFetchRetries + 1);
    expect(model.canRetryBarcodeFetch('1234567'), isFalse);
    expect(
      model.getBarcodeState('1234567'),
      ScannedProductState.ERROR_INTERNET,
    );
  });
}

Future<void> _waitForState(
  ContinuousScanModel model,
  String barcode,
  ScannedProductState state,
) async {
  await _waitFor(() => model.getBarcodeState(barcode) == state);
}

Future<void> _waitFor(bool Function() condition) async {
  final Stopwatch stopwatch = Stopwatch()..start();
  while (!condition()) {
    if (stopwatch.elapsed > const Duration(seconds: 5)) {
      fail('Condition was not met before timeout');
    }
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}

class _TestLocalDatabase extends MockLocalDatabase {
  _TestLocalDatabase(this._database);

  final Database _database;
  late final UpToDateProductListProvider _upToDateProductList =
      UpToDateProductListProvider(this);

  @override
  Database get database => _database;

  @override
  UpToDateProductListProvider get upToDateProductList => _upToDateProductList;

  @override
  void notifyListeners() {}
}
