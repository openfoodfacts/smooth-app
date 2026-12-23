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
  CANCELLED,
}

class ContinuousScanModel with ChangeNotifier {
  ContinuousScanModel({this._barcodeFetcher});

  static const int maxBarcodeFetchRetries = 3;
  static const Duration _retryBaseDelay = Duration(milliseconds: 100);

  final Map<String, ScannedProductState> _states =
      <String, ScannedProductState>{};
  final List<String> _barcodes = <String>[];
  final Map<String, int> _barcodeFetchRetries = <String, int>{};
  final Set<String> _inFlightBarcodeFetches = <String>{};
  final ProductList _productList = ProductList.scanSession();
  final ProductList _scanHistory = ProductList.scanHistory();
  final ProductList _history = ProductList.history();
  final Future<FetchedProduct> Function(String barcode)? _barcodeFetcher;

  String? _latestScannedBarcode;
  String? _latestFoundBarcode;
  String? _latestConsultedBarcode;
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
      _daoProduct = DaoProduct(localDatabase);
      _daoProductList = DaoProductList(localDatabase);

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

    code = _fixBarcodeIfNecessary(code);
    if (code.length < 4) {
      return false;
    }

    if (_latestScannedBarcode == code || _barcodes.contains(code)) {
      lastConsultedBarcode = code;
      return false;
    }

    AnalyticsHelper.trackEvent(AnalyticsEvent.scanAction, barcode: code);

    _latestScannedBarcode = code;
    return _addBarcode(code);
  }

  Future<bool> onCreateProduct(String? barcode) async {
    if (barcode == null) {
      return false;
    }
    return _addBarcode(barcode);
  }

  bool canRetryBarcodeFetch(String barcode) =>
      (_barcodeFetchRetries[barcode] ?? 0) < maxBarcodeFetchRetries;

  Future<bool> retryBarcodeFetch(String barcode) async {
    if (_inFlightBarcodeFetches.contains(barcode) ||
        !canRetryBarcodeFetch(barcode) ||
        (getBarcodeState(barcode) != ScannedProductState.ERROR_INTERNET &&
            getBarcodeState(barcode) != ScannedProductState.CANCELLED)) {
      return false;
    }

    _inFlightBarcodeFetches.add(barcode);
    final int retryNumber = (_barcodeFetchRetries[barcode] ?? 0) + 1;
    _barcodeFetchRetries[barcode] = retryNumber;
    _setBarcodeState(barcode, ScannedProductState.LOADING);
    try {
      await Future<void>.delayed(
        Duration(
          milliseconds:
              _retryBaseDelay.inMilliseconds * (1 << (retryNumber - 1)),
        ),
      );
      await _updateBarcodeState(barcode);
      return true;
    } catch (error, stacktrace) {
      _logBarcodeFetchError(barcode, error, stacktrace);
      _setBarcodeState(barcode, ScannedProductState.ERROR_INTERNET);
      return false;
    } finally {
      _inFlightBarcodeFetches.remove(barcode);
    }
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
        _updateBarcode(barcode);
      }
      lastConsultedBarcode = barcode;
      return true;
    }
    return false;
  }

  Future<void> _cacheOrLoadBarcode(String barcode) async {
    if (!_inFlightBarcodeFetches.add(barcode)) {
      return;
    }
    try {
      final bool cached = await _cachedBarcode(barcode);
      if (!cached) {
        await _loadBarcode(barcode);
      }
    } catch (error, stacktrace) {
      _logBarcodeFetchError(barcode, error, stacktrace);
      _setBarcodeState(barcode, ScannedProductState.ERROR_INTERNET);
    } finally {
      _inFlightBarcodeFetches.remove(barcode);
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
          if (fetchedProduct.isValid) {
            _addProduct(barcode, ScannedProductState.CACHED);
            return true;
          } else {
            _setBarcodeState(
              barcode,
              ScannedProductState.FOUND_BUT_CONSIDERED_AS_NOT_FOUND,
            );
            return true;
          }
        }
      } on TimeoutException {
        // We tried to load the product from the server,
        // but it was taking more than 5 seconds.
        // So we'll just show the already cached product.
        _addProduct(barcode, ScannedProductState.CACHED);
        return true;
      }
      _addProduct(barcode, ScannedProductState.CACHED);
      return true;
    }
    return false;
  }

  Future<FetchedProduct> _queryBarcode(String barcode) async {
    final Future<FetchedProduct> Function(String barcode)? barcodeFetcher =
        _barcodeFetcher;
    if (barcodeFetcher != null) {
      return barcodeFetcher(barcode);
    }
    return BarcodeProductQuery(
      barcode: barcode,
      daoProduct: _daoProduct,
      isScanned: true,
    ).getFetchedProduct();
  }

  Future<void> _loadBarcode(String barcode) async {
    final FetchedProduct fetchedProduct = await _queryBarcode(barcode);
    await _applyBarcodeFetchResult(barcode, fetchedProduct);
  }

  Future<void> _updateBarcode(String barcode) async {
    if (!_inFlightBarcodeFetches.add(barcode)) {
      return;
    }
    try {
      await _updateBarcodeState(barcode);
    } catch (error, stacktrace) {
      _logBarcodeFetchError(barcode, error, stacktrace);
      _setBarcodeState(barcode, ScannedProductState.ERROR_INTERNET);
    } finally {
      _inFlightBarcodeFetches.remove(barcode);
    }
  }

  Future<void> _updateBarcodeState(String barcode) async {
    final FetchedProduct fetchedProduct = await _queryBarcode(barcode);
    await _applyBarcodeFetchResult(barcode, fetchedProduct);
  }

  Future<void> _applyBarcodeFetchResult(
    String barcode,
    FetchedProduct fetchedProduct,
  ) async {
    switch (fetchedProduct.status) {
      case FetchedProductStatus.ok:
        _barcodeFetchRetries.remove(barcode);
        if (fetchedProduct.isValid) {
          _addProduct(barcode, ScannedProductState.FOUND);
        } else {
          _setBarcodeState(
            barcode,
            ScannedProductState.FOUND_BUT_CONSIDERED_AS_NOT_FOUND,
          );
        }
        return;
      case FetchedProductStatus.internetNotFound:
        _barcodeFetchRetries.remove(barcode);
        _setBarcodeState(barcode, ScannedProductState.NOT_FOUND);
        return;
      case FetchedProductStatus.internetError:
        _setBarcodeState(barcode, ScannedProductState.ERROR_INTERNET);
        return;
      case FetchedProductStatus.userCancelled:
        _setBarcodeState(barcode, ScannedProductState.CANCELLED);
        return;
    }
  }

  void _logBarcodeFetchError(
    String barcode,
    Object error,
    StackTrace stacktrace,
  ) {
    Logs.e(
      'Barcode lookup failed for $barcode',
      ex: error,
      stacktrace: stacktrace,
    );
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
    _barcodeFetchRetries.remove(barcode);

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

  /// Sometimes the scanner may fail, this is a simple fix for now
  /// But could be improved in the future
  String _fixBarcodeIfNecessary(String code) {
    code = code.replaceAll('-', '').trim();

    if (code.length == 12) {
      return '0$code';
    } else {
      return code;
    }
  }

  /// Whether we can show the user an interface to compare products
  /// BUT it doesn't necessary we can't compare yet.
  /// Please refer instead to [compareFeatureAvailable]
  bool get compareFeatureEnabled => getAvailableBarcodes().isNotEmpty;

  /// If we can compare products
  /// (= meaning we have at least two existing products)
  bool get compareFeatureAvailable => getAvailableBarcodes().length >= 2;
}
