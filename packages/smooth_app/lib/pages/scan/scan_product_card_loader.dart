import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/cards/product_cards/smooth_product_base_card.dart';
import 'package:smooth_app/cards/product_cards/smooth_product_card_loading.dart';
import 'package:smooth_app/database/dao_product.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/pages/scan/scan_product_card.dart';

/// Display of product for the scan page, after async load from local database.
class ScanProductCardLoader extends StatelessWidget {
  const ScanProductCardLoader({
    required this.barcode,
    required this.onRemoveProduct,
  });

  final String barcode;
  final OnRemoveCallback onRemoveProduct;

  @override
  Widget build(BuildContext context) {
    final LocalDatabase localDatabase = context.watch<LocalDatabase>();
    return FutureBuilder<Product?>(
      future: DaoProduct(localDatabase).get(barcode),
      builder: (BuildContext context, AsyncSnapshot<Product?> snapshot) {
        if (snapshot.data != null) {
          return ScanProductCardFound(
            product: snapshot.data!,
            onRemoveProduct: onRemoveProduct,
          );
        }
        if (snapshot.connectionState == ConnectionState.done &&
            localDatabase.upToDate.hasPendingChanges(barcode)) {
          // Not in the local database yet (e.g. a new product being uploaded,
          // possibly offline): we display its local pending changes instead.
          return ScanProductCardFound(
            product: localDatabase.upToDate.getLocalUpToDate(
              Product(barcode: barcode),
            ),
            onRemoveProduct: onRemoveProduct,
          );
        }
        return ScanProductCardLoading(
          barcode: barcode,
          onRemoveProduct: onRemoveProduct,
        );
      },
    );
  }
}
