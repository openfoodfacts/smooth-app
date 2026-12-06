import 'package:material_ui/material_ui.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/helpers/color_extension.dart';
import 'package:smooth_app/helpers/provider_helper.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/product/product_page/new_product_page.dart';
import 'package:smooth_app/resources/app_animations.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/smooth_banner.dart';

/// "Uploading your edits…" banner, that can be minimized with an arrow.
class ProductPageLoadingIndicator extends StatefulWidget {
  const ProductPageLoadingIndicator({this.addSafeArea = false, super.key});

  final bool addSafeArea;

  @override
  State<ProductPageLoadingIndicator> createState() =>
      _ProductPageLoadingIndicatorState();
}

class _ProductPageLoadingIndicatorState
    extends State<ProductPageLoadingIndicator> {
  bool _collapsed = false;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations appLocalizations = AppLocalizations.of(context);

    final bool lightTheme = context.lightTheme();
    final Color color =
        context.watchSafe<ProductPageCompatibility>()?.color ??
        (lightTheme ? Colors.grey : Colors.grey[600]!);
    final Color contentBackgroundColor = lightTheme
        ? color.lighten(0.6)
        : color.darken(0.3);
    final Color? textColor = lightTheme ? null : Colors.white;

    return AnimatedSize(
      duration: const Duration(milliseconds: 200),
      alignment: AlignmentDirectional.bottomCenter,
      child: _collapsed
          ? _buildCollapsed(
              appLocalizations,
              color: color,
              backgroundColor: contentBackgroundColor,
              textColor: textColor,
            )
          : _buildExpanded(
              appLocalizations,
              color: color,
              backgroundColor: contentBackgroundColor,
              textColor: textColor,
              lightTheme: lightTheme,
            ),
    );
  }

  Widget _buildExpanded(
    AppLocalizations appLocalizations, {
    required Color color,
    required Color backgroundColor,
    required Color? textColor,
    required bool lightTheme,
  }) => Stack(
    children: <Widget>[
      SmoothBanner(
        icon: CloudUploadAnimation(
          size: MediaQuery.sizeOf(context).width * 0.10,
        ),
        iconAlignment: AlignmentDirectional.center,
        iconBackgroundColor: color,
        title: appLocalizations.product_page_pending_operations_banner_title,
        titleColor: textColor,
        contentBackgroundColor: backgroundColor,
        contentColor: lightTheme ? null : Colors.grey[200],
        topShadow: true,
        content:
            appLocalizations.product_page_pending_operations_banner_message,
        addSafeArea: widget.addSafeArea,
      ),
      PositionedDirectional(
        top: 0.0,
        end: 0.0,
        child: _ToggleButton(
          icon: icons.Chevron.down(color: textColor),
          tooltip:
              appLocalizations.product_page_pending_operations_banner_collapse,
          onPressed: () => setState(() => _collapsed = true),
        ),
      ),
    ],
  );

  Widget _buildCollapsed(
    AppLocalizations appLocalizations, {
    required Color color,
    required Color backgroundColor,
    required Color? textColor,
  }) => Material(
    color: backgroundColor,
    elevation: 4.0,
    child: Padding(
      padding: EdgeInsetsDirectional.only(
        bottom: widget.addSafeArea
            ? MediaQuery.viewPaddingOf(context).bottom
            : 0.0,
      ),
      child: Row(
        children: <Widget>[
          Container(
            color: color,
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: MEDIUM_SPACE,
              vertical: SMALL_SPACE,
            ),
            child: const icons.Upload(color: Colors.white, size: 20.0),
          ),
          const SizedBox(width: MEDIUM_SPACE),
          Expanded(
            child: Text(
              appLocalizations.product_page_pending_operations_banner_title,
              style: TextStyle(fontWeight: FontWeight.bold, color: textColor),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          _ToggleButton(
            icon: icons.Chevron.up(color: textColor),
            tooltip:
                appLocalizations.product_page_pending_operations_banner_expand,
            onPressed: () => setState(() => _collapsed = false),
          ),
        ],
      ),
    ),
  );
}

class _ToggleButton extends StatelessWidget {
  const _ToggleButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final Widget icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => IconButton(
    icon: icon,
    iconSize: 18.0,
    tooltip: tooltip,
    onPressed: onPressed,
  );
}
