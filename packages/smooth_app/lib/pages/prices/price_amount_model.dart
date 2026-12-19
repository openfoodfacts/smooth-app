import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/prices/price_meta_product.dart';

/// Model for the price of a single product.
class PriceAmountModel extends ChangeNotifier {
  PriceAmountModel({required this.product});

  final PriceMetaProduct product;

  bool _hasChanged = false;

  bool get hasChanged => _hasChanged;

  String _paidPrice = '';

  String get paidPrice => _paidPrice;

  set paidPrice(String value) {
    _hasChanged = true;
    _paidPrice = value;
    notifyListeners();
  }

  String _priceWithoutDiscount = '';

  String get priceWithoutDiscount => _priceWithoutDiscount;

  set priceWithoutDiscount(String value) {
    _hasChanged = true;
    _priceWithoutDiscount = value;
    notifyListeners();
  }

  late double _checkedPaidPrice;
  double? _checkedPriceWithoutDiscount;

  double get checkedPaidPrice => _checkedPaidPrice;

  double? get checkedPriceWithoutDiscount => _checkedPriceWithoutDiscount;

  bool _promo = false;

  bool get promo => _promo;

  set promo(bool value) {
    _hasChanged = true;
    _promo = value;
    notifyListeners();
  }

  DiscountType? _discountType;

  DiscountType? get discountType => _discountType;

  set discountType(DiscountType? value) {
    _hasChanged = true;
    _discountType = value;
  }

  /// Plain decimal number, with "." or "," as decimal separator.
  ///
  /// [double.tryParse] alone also accepts "Infinity", "NaN" or "1e3".
  static final RegExp _decimalNumber = RegExp(r'^(\d+([.,]\d*)?|[.,]\d+)$');

  /// Returns the value as a valid strictly positive `double`, or `null`.
  static double? validateDouble(String value) {
    final String trimmed = value.trim();
    if (!_decimalNumber.hasMatch(trimmed)) {
      return null;
    }
    final double? res = double.tryParse(trimmed.replaceAll(',', '.'));
    if (res == null || !res.isFinite || res <= 0) {
      return null;
    } else {
      return res;
    }
  }

  String? checkParameters(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);
    if (product.barcode.isEmpty && product.categoryTag.isEmpty) {
      return appLocalizations.prices_amount_no_product;
    }
    _checkedPaidPrice = validateDouble(paidPrice)!;
    _checkedPriceWithoutDiscount = null;
    if (promo) {
      if (priceWithoutDiscount.isNotEmpty) {
        _checkedPriceWithoutDiscount = validateDouble(priceWithoutDiscount);
        if (_checkedPriceWithoutDiscount == null) {
          return appLocalizations.prices_amount_price_incorrect;
        }
      }
    }
    return null;
  }
}
