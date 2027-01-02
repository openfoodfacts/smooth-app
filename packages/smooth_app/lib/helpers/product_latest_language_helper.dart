import 'package:openfoodfacts/openfoodfacts.dart';

/// Caches the latest language explicitly used by the user per product.
class ProductLatestLanguageHelper {
  ProductLatestLanguageHelper._();

  static const int _maxEntries = 100;
  static final Map<String, OpenFoodFactsLanguage> _cache =
      <String, OpenFoodFactsLanguage>{};

  static OpenFoodFactsLanguage? get(String? barcode) {
    if (barcode == null || barcode.isEmpty) {
      return null;
    }
    return _cache[barcode];
  }

  static void set(String? barcode, OpenFoodFactsLanguage? language) {
    if (barcode == null ||
        barcode.isEmpty ||
        language == null ||
        language == OpenFoodFactsLanguage.UNDEFINED) {
      return;
    }
    _cache.remove(barcode);
    _cache[barcode] = language;
    if (_cache.length > _maxEntries) {
      _cache.remove(_cache.keys.first);
    }
  }

  static void clear() => _cache.clear();
}
