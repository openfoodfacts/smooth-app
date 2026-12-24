import 'package:smooth_app/pages/product/product_page/header/product_page_tabs.dart';

/// Order of the tabs of the product page, as selected by the user.
///
/// The tabs depend on the product (e.g. no health tab for some of them), so the
/// saved order may contain tabs that are not displayed, and the other way round.
class ProductPageTabsOrder {
  const ProductPageTabsOrder._();

  /// The same tab has a different id when the simplified panels are used.
  static String getOrderId(String tabId) => tabId.replaceAll('_simplified', '');

  /// Returns the [tabs] in the [savedOrder], or in the default one if empty.
  ///
  /// The tabs that are not in [savedOrder] stay next to the tab they follow by
  /// default.
  static List<ProductPageTab> sort(
    List<ProductPageTab> tabs,
    List<String> savedOrder,
  ) {
    final List<ProductPageTab> result = List<ProductPageTab>.of(tabs)
      ..sort(
        (ProductPageTab a, ProductPageTab b) =>
            a.defaultPosition.compareTo(b.defaultPosition),
      );
    if (savedOrder.isEmpty) {
      return result;
    }
    final List<String> order = merge(
      savedOrder,
      result.map((ProductPageTab tab) => tab.orderId),
    );
    return result..sort(
      (ProductPageTab a, ProductPageTab b) =>
          order.indexOf(a.orderId).compareTo(order.indexOf(b.orderId)),
    );
  }

  /// Returns [order], completed with the missing items of [other].
  ///
  /// Each missing item is added after the item it follows in [other].
  static List<String> merge(Iterable<String> order, Iterable<String> other) {
    final List<String> result = List<String>.of(order);
    String? previous;
    for (final String item in other) {
      if (!result.contains(item)) {
        result.insert(
          previous == null ? 0 : result.indexOf(previous) + 1,
          item,
        );
      }
      previous = item;
    }
    return result;
  }
}
