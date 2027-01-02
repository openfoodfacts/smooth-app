import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/data_models/fetched_product.dart';
import 'package:smooth_app/data_models/product_list.dart';
import 'package:smooth_app/database/dao_product.dart';
import 'package:smooth_app/database/dao_product_list.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/generic_lib/duration_constants.dart';
import 'package:smooth_app/helpers/analytics_helper.dart';
import 'package:smooth_app/helpers/collections_helper.dart';
import 'package:smooth_app/helpers/gs1_helper.dart';
import 'package:smooth_app/query/barcode_product_query.dart';
import 'package:smooth_app/services/smooth_services.dart';

enum ScannedProductState {
  FOUND,

  /// Products without pictures are considered as not found
  FOUND_BUT_CONSIDERED_AS_NOT_FOUND,
  NOT_FOUND,
  LOADING,
  CACHED,
  ERROR_INTERNET,
}

class ContinuousScanModel with ChangeNotifier {
  ContinuousScanModel({
    @visibleForTesting
    Future<FetchedProduct> Function(String barcode)? queryBarcode,
    @visibleForTesting DaoProduct? daoProduct,
    @visibleForTesting DaoProductList? daoProductList,
  }) : _queryBarcodeOverride = queryBarcode,
       _daoProductOverride = daoProduct,
       _daoProductListOverride = daoProductList;

  final Future<FetchedProduct> Function(String barcode)? _queryBarcodeOverride;
  final DaoProduct? _daoProductOverride;
  final DaoProductList? _daoProductListOverride;

  final Map<String, ScannedProductState> _states =
      <String, ScannedProductState>{};
  final Map<String, String> _barcodeAliases = <String, String>{};
  final List<String> _barcodes = <String>[];
  final ProductList _productList = ProductList.scanSession();
  final ProductList _scanHistory = ProductList.scanHistory();
  final ProductList _history = ProductList.history();

  String? _latestScannedBarcode;
  String? _latestFoundBarcode;
  String? _latestConsultedBarcode;
  late LocalDatabase _localDatabase;
  late DaoProduct _daoProduct;
  late DaoProductList _daoProductList;

  ProductList get productList => _productList;

  /// List all barcodes scanned (even products being loaded or not found)
  List<String> getBarcodes() => _barcodes;

  /// List only barcodes where the product exists
  Iterable<String> getAvailableBarcodes() => _states
      .where(
        (MapEntry<String, ScannedProductState> entry) =>
            entry.value == ScannedProductState.FOUND ||
            entry.value == ScannedProductState.CACHED,
      )
      .keys;

  String? get latestConsultedBarcode => _latestConsultedBarcode;

  set lastConsultedBarcode(String? barcode) {
    _latestConsultedBarcode = barcode;
    notifyListeners();
  }

  Future<ContinuousScanModel?> load(LocalDatabase localDatabase) async {
    try {
      _localDatabase = localDatabase;
      _daoProduct = _daoProductOverride ?? DaoProduct(localDatabase);
      _daoProductList =
          _daoProductListOverride ?? DaoProductList(localDatabase);

      if (!await _refresh()) {
        return null;
      }
      return this;
    } catch (e) {
      Logs.e('Load database error', ex: e);
    }
    return null;
  }

  Future<bool> _refresh() async {
    try {
      _latestScannedBarcode = null;
      _latestFoundBarcode = null;
      _barcodes.clear();
      _states.clear();
      _barcodeAliases.clear();
      _latestScannedBarcode = null;
      await refreshProductList();
      for (final String barcode in _productList.barcodes) {
        _barcodes.add(barcode);
        _states[barcode] = ScannedProductState.CACHED;
        _latestScannedBarcode = barcode;
      }

      return true;
    } catch (e) {
      Logs.e('Refresh database error', ex: e);
    }
    return false;
  }

  Future<void> refreshProductList() async => _daoProductList.get(_productList);

  void _setBarcodeState(String barcode, ScannedProductState state) {
    _states[barcode] = state;
    notifyListeners();
  }

  ScannedProductState? getBarcodeState(String barcode) => _states[barcode];

  /// Adds a barcode
  /// Will return [true] if this barcode is successfully added
  Future<bool> onScan(String? code) async {
    if (code == null) {
      return false;
    }

    String barcode = normalizeScannedBarcode(code);
    if (barcode.length < 4) {
      return false;
    }
    barcode = _barcodeAliases[barcode] ?? barcode;

    if (_latestScannedBarcode == barcode || _barcodes.contains(barcode)) {
      lastConsultedBarcode = barcode;
      return false;
    }

    AnalyticsHelper.trackEvent(AnalyticsEvent.scanAction, barcode: barcode);

    _latestScannedBarcode = barcode;
    return _addBarcode(barcode);
  }

  Future<bool> onCreateProduct(String? barcode) async {
    if (barcode == null) {
      return false;
    }
    final String normalized = normalizeScannedBarcode(barcode);
    if (normalized.length < 4) {
      return false;
    }
    return _addBarcode(normalized);
  }

  /// Keeps in the scan session a product the user has just added.
  ///
  /// A brand new product may still be considered as not found (e.g. while its
  /// photos are being uploaded), and therefore was never saved in the scan
  /// session: it would disappear from the carousel on the next refresh.
  ///
  /// The product only reaches the local database once uploaded: offline or on
  /// a slow network, its local pending changes are enough.
  Future<void> onProductAdded(String barcode) async {
    if (await _daoProduct.get(barcode) == null &&
        !_localDatabase.upToDate.hasPendingChanges(barcode)) {
      // Nothing was saved, e.g. the user cancelled the creation.
      return;
    }
    if (!_barcodes.contains(barcode)) {
      _barcodes.add(barcode);
    }
    await _addProduct(barcode, ScannedProductState.CACHED);
    lastConsultedBarcode = barcode;
  }

  Future<void> retryBarcodeFetch(String barcode) async {
    _setBarcodeState(barcode, ScannedProductState.LOADING);
    await _fetchAndUpdateBarcode(
      barcode,
      foundState: ScannedProductState.FOUND,
    );
  }

  Future<bool> _addBarcode(String barcode) async {
    final ScannedProductState? state = getBarcodeState(barcode);
    if (state == null || state == ScannedProductState.NOT_FOUND) {
      if (!_barcodes.contains(barcode)) {
        _barcodes.add(barcode);
      }

      if (state != ScannedProductState.FOUND_BUT_CONSIDERED_AS_NOT_FOUND) {
        _setBarcodeState(barcode, ScannedProductState.LOADING);
        _cacheOrLoadBarcode(barcode);
      }
      lastConsultedBarcode = barcode;
      return true;
    }
    if (state == ScannedProductState.FOUND ||
        state == ScannedProductState.CACHED) {
      _barcodes.remove(barcode);
      _barcodes.add(barcode);
      _addProduct(barcode, state);
      if (state == ScannedProductState.CACHED) {
        _fetchAndUpdateBarcode(
          barcode,
          foundState: ScannedProductState.FOUND,
        );
      }
      lastConsultedBarcode = barcode;
      return true;
    }
    return false;
  }

  Future<void> _cacheOrLoadBarcode(String barcode) async {
    final bool cached = await _cachedBarcode(barcode);
    if (!cached) {
      await _fetchAndUpdateBarcode(
        barcode,
        foundState: ScannedProductState.FOUND,
      );
    }
  }

  Future<bool> _cachedBarcode(String barcode) async {
    final Product? product = await _daoProduct.get(barcode);
    if (product != null) {
      try {
        // We try to load the fresh copy of product from the server
        final FetchedProduct fetchedProduct = await _queryBarcode(
          barcode,
        ).timeout(SnackBarDuration.long);
        if (fetchedProduct.product != null) {
          final String resolvedBarcode = await _reconcileBarcode(
            barcode,
            fetchedProduct.product!.barcode,
          );
          if (fetchedProduct.isValid) {
            await _addProduct(resolvedBarcode, ScannedProductState.CACHED);
            return true;
          } else {
            _setBarcodeState(
              resolvedBarcode,
              ScannedProductState.FOUND_BUT_CONSIDERED_AS_NOT_FOUND,
            );
            return true;
          }
        }
      } on TimeoutException {
        // We tried to load the product from the server,
        // but it was taking more than 5 seconds.
        // So we'll just show the already cached product.
        await _addProduct(barcode, ScannedProductState.CACHED);
        return true;
      }
      await _addProduct(barcode, ScannedProductState.CACHED);
      return true;
    }
    return false;
  }

  Future<FetchedProduct> _queryBarcode(String barcode) async =>
      (_queryBarcodeOverride ?? _defaultQueryBarcode)(barcode);

  Future<FetchedProduct> _defaultQueryBarcode(String barcode) =>
      BarcodeProductQuery(
        barcode: barcode,
        daoProduct: _daoProduct,
        isScanned: true,
      ).getFetchedProduct();

  Future<void> _fetchAndUpdateBarcode(
    String barcode, {
    required ScannedProductState foundState,
  }) async {
    final FetchedProduct fetchedProduct = await _queryBarcode(barcode);
    await _handleFetchedProduct(
      barcode,
      fetchedProduct,
      foundState: foundState,
    );
  }

  Future<void> _handleFetchedProduct(
    String scannedBarcode,
    FetchedProduct fetchedProduct, {
    required ScannedProductState foundState,
  }) async {
    switch (fetchedProduct.status) {
      case FetchedProductStatus.ok:
        final String resolvedBarcode = await _reconcileBarcode(
          scannedBarcode,
          fetchedProduct.product?.barcode,
        );
        if (fetchedProduct.isValid) {
          await _addProduct(resolvedBarcode, foundState);
        } else {
          _setBarcodeState(
            resolvedBarcode,
            ScannedProductState.FOUND_BUT_CONSIDERED_AS_NOT_FOUND,
          );
        }
        return;
      case FetchedProductStatus.internetNotFound:
        _setBarcodeState(scannedBarcode, ScannedProductState.NOT_FOUND);
        return;
      case FetchedProductStatus.internetError:
        _setBarcodeState(scannedBarcode, ScannedProductState.ERROR_INTERNET);
        return;
      case FetchedProductStatus.userCancelled:
        // we do nothing
        return;
    }
  }

  /// Replaces [scannedBarcode] with [returnedBarcode] when the server resolves
  /// a scanned string (e.g. GS1 Data Matrix or Digital Link) to a canonical
  /// product barcode.
  Future<String> _reconcileBarcode(
    String scannedBarcode,
    String? returnedBarcode,
  ) async {
    if (returnedBarcode == null ||
        returnedBarcode.isEmpty ||
        returnedBarcode == scannedBarcode) {
      return scannedBarcode;
    }
    _barcodeAliases[scannedBarcode] = returnedBarcode;
    final ScannedProductState? previousState = _states.remove(scannedBarcode);
    final int scannedIndex = _barcodes.indexOf(scannedBarcode);
    if (scannedIndex >= 0) {
      if (_barcodes.contains(returnedBarcode)) {
        _barcodes.removeAt(scannedIndex);
        _barcodes.remove(returnedBarcode);
        _barcodes.add(returnedBarcode);
      } else {
        _barcodes[scannedIndex] = returnedBarcode;
      }
      _states[returnedBarcode] ??= previousState ?? ScannedProductState.LOADING;
    }
    if (_latestScannedBarcode == scannedBarcode) {
      _latestScannedBarcode = returnedBarcode;
    }
    if (_latestConsultedBarcode == scannedBarcode) {
      _latestConsultedBarcode = returnedBarcode;
    }
    _productList.remove(scannedBarcode);
    final bool removedFromSession = await _daoProductList.set(
      _productList,
      scannedBarcode,
      false,
    );
    if (removedFromSession) {
      await _daoProductList.push(_productList, returnedBarcode);
    }
    final bool removedFromScanHistory = await _daoProductList.set(
      _scanHistory,
      scannedBarcode,
      false,
    );
    if (removedFromScanHistory) {
      await _daoProductList.push(_scanHistory, returnedBarcode);
    }
    final bool removedFromHistory = await _daoProductList.set(
      _history,
      scannedBarcode,
      false,
    );
    if (removedFromHistory) {
      await _daoProductList.push(_history, returnedBarcode);
    }
    if (removedFromSession || removedFromScanHistory || removedFromHistory) {
      _daoProductList.localDatabase.notifyListeners();
    }
    return returnedBarcode;
  }

  Future<void> _addProduct(
    String barcode,
    ScannedProductState state,
  ) async {
    if (_latestFoundBarcode != barcode) {
      _latestFoundBarcode = barcode;
      await _daoProductList.push(productList, barcode);
      await _daoProductList.push(_scanHistory, barcode);
      await _daoProductList.push(_history, barcode);
      _daoProductList.localDatabase.notifyListeners();
    }
    _setBarcodeState(barcode, state);
  }

  Future<void> clearScanSession() async {
    await _daoProductList.clear(productList);
    await refresh();
  }

  Future<void> removeBarcode(String barcode) async {
    await _daoProductList.set(productList, barcode, false);

    _barcodes.remove(barcode);
    _states.remove(barcode);

    if (barcode == _latestScannedBarcode) {
      _latestScannedBarcode = null;
    }

    if (barcode == _latestFoundBarcode) {
      _latestFoundBarcode = null;
    }

    notifyListeners();
  }

  Future<void> refresh() async {
    await _refresh();
    notifyListeners();
  }

  /// Whether we can show the user an interface to compare products
  /// BUT it doesn't necessary we can't compare yet.
  /// Please refer instead to [compareFeatureAvailable]
  bool get compareFeatureEnabled => getAvailableBarcodes().isNotEmpty;

  /// If we can compare products
  /// (= meaning we have at least two existing products)
  bool get compareFeatureAvailable => getAvailableBarcodes().length >= 2;
}
