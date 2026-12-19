import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/data_models/preferences/user_preferences.dart';
import 'package:smooth_app/generic_lib/bottom_sheets/smooth_bottom_sheet.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/helpers/haptic_feedback_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/product/product_page/header/product_page_tabs.dart';
import 'package:smooth_app/pages/product/product_page/header/product_page_tabs_order.dart';
import 'package:smooth_app/pages/product/product_page/widgets/product_page_reorder_buttons.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/smooth_list_diff.dart';

/// A Settings button allowing to reorder the tabs of the product page.
class ProductPageTabsSettingsButton extends StatelessWidget {
  const ProductPageTabsSettingsButton(this.tabs);

  final List<ProductPageTab> tabs;

  @override
  Widget build(BuildContext context) {
    final SmoothColorsThemeExtension extension = context
        .extension<SmoothColorsThemeExtension>();
    final bool lightTheme = context.lightTheme();
    final String label = AppLocalizations.of(
      context,
    ).product_page_tabs_settings_accessibility_label;

    return Semantics(
      label: label,
      button: true,
      onTap: () => _openSettings(context),
      excludeSemantics: true,
      child: Tooltip(
        message: label,
        child: InkWell(
          onTap: () => _openSettings(context),
          child: Center(
            child: icons.Personalization(
              size: 18.0,
              color: lightTheme ? extension.primaryBlack : Colors.white70,
            ),
          ),
        ),
      ),
    );
  }

  void _openSettings(BuildContext context) {
    SmoothHapticFeedback.lightNotification();
    final double size =
        SmoothModalSheetHeader.MIN_HEIGHT +
        _ProductPageTabsEditorState.computeHeight(tabs.length) +
        MediaQuery.viewPaddingOf(context).bottom;

    showSmoothModalSheet<void>(
      context: context,
      minHeight: size,
      maxHeight: size,
      builder: (BuildContext context) => SmoothModalSheet(
        title: AppLocalizations.of(context).product_page_tabs_settings_title,
        prefixIndicator: true,
        expandBody: true,
        bodyPadding: EdgeInsets.zero,
        body: _ProductPageTabsEditor(tabs),
      ),
    );
  }
}

class _ProductPageTabsEditor extends StatefulWidget {
  const _ProductPageTabsEditor(this.tabs);

  final List<ProductPageTab> tabs;

  @override
  State<_ProductPageTabsEditor> createState() => _ProductPageTabsEditorState();
}

class _ProductPageTabsEditorState extends State<_ProductPageTabsEditor> {
  static const double _ITEM_HEIGHT = 58.0;
  static const double _RESET_HEIGHT = 48.0;

  late List<ProductPageTab> _tabs = List<ProductPageTab>.of(widget.tabs);

  static double computeHeight(int count) =>
      MEDIUM_SPACE + count * (_ITEM_HEIGHT + MEDIUM_SPACE) + _RESET_HEIGHT;

  List<ProductPageTab> get _defaultTabs =>
      ProductPageTabsOrder.sort(_tabs, const <String>[]);

  @override
  Widget build(BuildContext context) {
    // It may only be about tabs that this product doesn't have.
    final bool hasSavedOrder = context
        .watch<UserPreferences>()
        .productPageTabs
        .isNotEmpty;

    return Column(
      children: <Widget>[
        Expanded(
          child: SmoothAnimatedList<ProductPageTab>(
            // [SmoothAnimatedList] clears the previous list.
            data: List<ProductPageTab>.of(_tabs),
            separatorSize: MEDIUM_SPACE,
            padding: const EdgeInsetsDirectional.all(MEDIUM_SPACE),
            itemBuilder:
                (BuildContext context, ProductPageTab tab, int index) =>
                    KeyedSubtree(
                      key: ValueKey<String>(tab.id),
                      child: _ProductPageTabsEditorItem(
                        label: tab.labelBuilder(context),
                        onMoveUp: index > 0 ? () => _move(tab, -1) : null,
                        onMoveDown: index < _tabs.length - 1
                            ? () => _move(tab, 1)
                            : null,
                      ),
                    ),
          ),
        ),
        SizedBox(
          height: _RESET_HEIGHT,
          child: TextButton(
            style: TextButton.styleFrom(
              foregroundColor: context.lightTheme()
                  ? context.extension<SmoothColorsThemeExtension>().primaryDark
                  : Colors.white,
            ),
            onPressed: hasSavedOrder ? _reset : null,
            child: Text(
              AppLocalizations.of(context).product_page_tabs_settings_reset,
            ),
          ),
        ),
        SizedBox(height: MediaQuery.viewPaddingOf(context).bottom),
      ],
    );
  }

  void _move(ProductPageTab tab, int offset) {
    final int position = _tabs.indexOf(tab) + offset;
    if (position < 0 || position >= _tabs.length) {
      return;
    }
    SmoothHapticFeedback.lightNotification();
    setState(
      () => _tabs = List<ProductPageTab>.of(_tabs)
        ..remove(tab)
        ..insert(position, tab),
    );

    final UserPreferences userPreferences = context.read<UserPreferences>();
    userPreferences.setProductPageTabs(
      // We keep the position of the tabs that this product doesn't have.
      ProductPageTabsOrder.merge(
        _tabs.map((ProductPageTab tab) => tab.orderId),
        userPreferences.productPageTabs,
      ),
    );
  }

  void _reset() {
    SmoothHapticFeedback.lightNotification();
    setState(() => _tabs = _defaultTabs);
    context.read<UserPreferences>().setProductPageTabs(<String>[]);
  }
}

class _ProductPageTabsEditorItem extends StatelessWidget {
  const _ProductPageTabsEditorItem({
    required this.label,
    required this.onMoveUp,
    required this.onMoveDown,
  });

  final String label;
  final VoidCallback? onMoveUp;
  final VoidCallback? onMoveDown;

  @override
  Widget build(BuildContext context) {
    final SmoothColorsThemeExtension extension = context
        .extension<SmoothColorsThemeExtension>();
    final bool lightTheme = context.lightTheme();

    return Container(
      height: _ProductPageTabsEditorState._ITEM_HEIGHT,
      padding: const EdgeInsetsDirectional.symmetric(horizontal: LARGE_SPACE),
      decoration: BoxDecoration(
        color: lightTheme ? extension.primaryMedium : extension.primaryLight,
        borderRadius: ROUNDED_BORDER_RADIUS,
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.bold,
                color: lightTheme ? null : extension.primaryBlack,
              ),
            ),
          ),
          const SizedBox(width: MEDIUM_SPACE),
          ProductPageMoveUpButton(
            visible: true,
            enabled: onMoveUp != null,
            onTap: () => onMoveUp?.call(),
          ),
          const SizedBox(width: SMALL_SPACE),
          ProductPageMoveDownButton(
            visible: true,
            enabled: onMoveDown != null,
            onTap: () => onMoveDown?.call(),
          ),
        ],
      ),
    );
  }
}
