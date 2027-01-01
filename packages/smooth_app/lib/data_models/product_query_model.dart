import 'package:material_ui/material_ui.dart';
import 'package:smooth_app/data_models/product_list_supplier.dart';
import 'package:smooth_app/pages/product/common/loading_status.dart';

class ProductQueryModel with ChangeNotifier {
  ProductQueryModel(this._supplier) {
    _asyncLoad(notify: true);
  }

  ProductListSupplier _supplier;

  ProductListSupplier get supplier => _supplier;

  late LoadingStatus _loadingStatus;
  String? _loadingError;
  List<String> displayBarcodes = <String>[];
  int _totalSize = 0;

  bool isEmpty() => displayBarcodes.isEmpty;

  String? get loadingError => _loadingError;
  LoadingStatus get loadingStatus => _loadingStatus;
  int get totalSize => _totalSize;

  Future<bool> _asyncLoad({
    bool notify = false,
    bool fromScratch = false,
  }) async {
    _loadingStatus = LoadingStatus.LOADING;
    _loadingError = await supplier.asyncLoad();
    if (_loadingError != null) {
      _loadingStatus = LoadingStatus.ERROR;
    } else {
      await _process(supplier.partialProductList.getBarcodes(), fromScratch);
      _loadingStatus = LoadingStatus.LOADED;
    }
    if (notify) {
      notifyListeners();
    }
    return _loadingStatus == LoadingStatus.LOADED;
  }

  Future<bool> loadNextPage({bool advancePage = true}) async {
    final ProductListSupplier? refreshSupplier = supplier.getRefreshSupplier();
    if (refreshSupplier != null) {
      // in that case, we were on a database supplier, on an empty page
      _supplier = refreshSupplier;
    } else if (advancePage) {
      // in that case, we were on a back-end supplier, on a loaded page
      supplier.productQuery.toNextPage();
    }
    return _asyncLoad();
  }

  Future<bool> loadFromTop() async {
    final ProductListSupplier previousSupplier = _supplier;
    final int previousPageNumber = previousSupplier.productQuery.pageNumber;
    final ProductListSupplier? refreshSupplier = supplier.getRefreshSupplier();
    if (refreshSupplier != null) {
      // in that case, we were on a database supplier
      _supplier = refreshSupplier;
    } else {
      // in that case, we were already on a back-end supplier
    }
    supplier.productQuery.toTopPage();
    bool loaded = false;
    try {
      loaded = await _asyncLoad(fromScratch: true);
    } finally {
      if (!loaded) {
        _supplier = previousSupplier;
        while (supplier.productQuery.pageNumber < previousPageNumber) {
          supplier.productQuery.toNextPage();
        }
      }
    }
    return loaded;
  }

  Future<void> _process(
    List<String> barcodes,
    bool fromScratch,
  ) async {
    if (fromScratch) {
      await supplier.clearBeyondTopPage();
      displayBarcodes.clear();
      _totalSize = supplier.partialProductList.totalSize;
    } else if (supplier.partialProductList.totalSize > 0) {
      _totalSize = supplier.partialProductList.totalSize;
    }
    displayBarcodes.addAll(barcodes);
    _loadingStatus = LoadingStatus.LOADED;
  }
}
