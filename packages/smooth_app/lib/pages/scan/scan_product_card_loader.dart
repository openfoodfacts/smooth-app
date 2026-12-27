import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/cards/product_cards/smooth_product_base_card.dart';
import 'package:smooth_app/cards/product_cards/smooth_product_card_loading.dart';
import 'package:smooth_app/database/dao_product.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/pages/scan/scan_product_card.dart';

/// Display of product for the scan page, after async load from local database.
class ScanProductCardLoader extends StatefulWidget {
  const ScanProductCardLoader({
    required this.barcode,
    required this.onRemoveProduct,
    this.onProductUnavailable,
    super.key,
  });

  final String barcode;
  final OnRemoveCallback onRemoveProduct;

  /// Called (once) when the product is neither in the local database nor in
  /// the local pending changes, e.g. to fetch it again from the server.
  final VoidCallback? onProductUnavailable;

  @override
  State<ScanProductCardLoader> createState() => _ScanProductCardLoaderState();
}

class _ScanProductCardLoaderState extends State<ScanProductCardLoader> {
  String? _notifiedBarcode;

  @override
  void didUpdateWidget(covariant ScanProductCardLoader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.barcode != widget.barcode) {
      _notifiedBarcode = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final LocalDatabase localDatabase = context.watch<LocalDatabase>();
    return FutureBuilder<Product?>(
      future: DaoProduct(localDatabase).get(widget.barcode),
      builder: (BuildContext context, AsyncSnapshot<Product?> snapshot) {
        if (snapshot.data != null && snapshot.data!.barcode == widget.barcode) {
          return ScanProductCardFound(
            product: snapshot.data!,
            onRemoveProduct: widget.onRemoveProduct,
          );
        }
        if (snapshot.connectionState == ConnectionState.done) {
          if (localDatabase.upToDate.hasPendingChanges(widget.barcode)) {
            // Not in the local database yet (e.g. a new product being
            // uploaded, possibly offline): we display its local pending
            // changes instead.
            return ScanProductCardFound(
              product: localDatabase.upToDate.getLocalUpToDate(
                Product(barcode: widget.barcode),
              ),
              onRemoveProduct: widget.onRemoveProduct,
            );
          }
          _notifyUnavailable();
        }
        return ScanProductCardLoading(
          barcode: widget.barcode,
          onRemoveProduct: widget.onRemoveProduct,
        );
      },
    );
  }

  /// Without that, the card would keep loading with no way to retry.
  void _notifyUnavailable() {
    final String barcode = widget.barcode;
    final VoidCallback? onProductUnavailable = widget.onProductUnavailable;
    if (_notifiedBarcode == barcode || onProductUnavailable == null) {
      return;
    }
    _notifiedBarcode = barcode;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || widget.barcode != barcode) {
        return;
      }
      onProductUnavailable();
    });
  }
}
