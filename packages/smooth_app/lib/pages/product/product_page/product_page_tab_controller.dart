import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/helpers/analytics_helper.dart';
import 'package:smooth_app/pages/product/product_page/header/product_page_tabs.dart';
import 'package:smooth_app/pages/product/product_page/header/product_page_tabs_order.dart';

class ProductPageTabController extends StatefulWidget {
  const ProductPageTabController({
    required this.product,
    required this.childBuilder,
  });

  final Product product;
  final Widget Function(List<ProductPageTab> tabs, TabController tabController)
  childBuilder;

  @override
  State<ProductPageTabController> createState() =>
      _ProductPageTabControllerState();
}

class _ProductPageTabControllerState extends State<ProductPageTabController>
    with TickerProviderStateMixin {
  late List<ProductPageTab> _tabs;
  late List<String> _savedOrder;
  late TabController _tabController;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final List<String> savedOrder = context
        .watch<UserPreferences>()
        .productPageTabs;
    if (!_isInitialized) {
      _tabs = _generateTabs();
      _tabController = _createController(0);
      _isInitialized = true;
    } else if (!listEquals(savedOrder, _savedOrder)) {
      // No need to generate the tabs again: that would download their counters.
      _updateTabs(ProductPageTabsOrder.sort(_tabs, savedOrder));
    }
    _savedOrder = savedOrder;
  }

  @override
  void didUpdateWidget(covariant ProductPageTabController oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.product != oldWidget.product) {
      _updateTabs(_generateTabs());
      _savedOrder = context.read<UserPreferences>().productPageTabs;
    }
  }

  List<ProductPageTab> _generateTabs() =>
      const ProductPageTabsGenerator().getTabs(context, widget.product);

  TabController _createController(int initialIndex) => TabController(
    length: _tabs.length,
    vsync: this,
    initialIndex: initialIndex,
  )..addListener(_onTabChanged);

  void _updateTabs(List<ProductPageTab> newTabs) {
    // Every page rebuild brings a new copy of the product: a new controller
    // would cancel a swipe in progress.
    if (listEquals(_ids(newTabs), _ids(_tabs))) {
      _tabs = newTabs;
      return;
    }

    // The selected tab remains selected, even if its position is different.
    final int oldIndex = _tabController.index;
    final String selectedTab = _tabs[oldIndex].orderId;
    final int newIndex = newTabs.indexWhere(
      (ProductPageTab tab) => tab.orderId == selectedTab,
    );
    _tabController.dispose();

    _tabs = newTabs;
    _tabController = _createController(
      newIndex >= 0 ? newIndex : (oldIndex < _tabs.length ? oldIndex : 0),
    );
  }

  List<String> _ids(List<ProductPageTab> tabs) =>
      tabs.map((ProductPageTab tab) => tab.id).toList(growable: false);

  void _onTabChanged() {
    if (!_tabController.indexIsChanging) {
      AnalyticsHelper.trackEvent(
        AnalyticsEvent.productPageTabSelected,
        action: _tabs[_tabController.index].id,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.childBuilder(_tabs, _tabController);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
