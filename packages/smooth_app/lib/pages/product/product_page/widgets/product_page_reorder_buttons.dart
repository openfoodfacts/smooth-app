import 'package:material_ui/material_ui.dart';
import 'package:smooth_app/generic_lib/duration_constants.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';

/// Button that moves an item up, in a list that can be reordered.
class ProductPageMoveUpButton extends StatelessWidget {
  const ProductPageMoveUpButton({
    required this.visible,
    required this.enabled,
    required this.onTap,
  });

  final bool visible;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final SmoothColorsThemeExtension extension = Theme.of(
      context,
    ).extension<SmoothColorsThemeExtension>()!;

    return ProductPageReorderButton(
      icon: const icons.Chevron.up(size: 14.0),
      semanticsLabel: AppLocalizations.of(
        context,
      ).product_page_action_bar_item_move_up,
      enabled: enabled,
      visible: visible,
      disabledColor: visible ? extension.primaryLight : extension.primaryMedium,
      onTap: enabled ? onTap : () {},
    );
  }
}

/// Button that moves an item down, in a list that can be reordered.
class ProductPageMoveDownButton extends StatelessWidget {
  const ProductPageMoveDownButton({
    required this.visible,
    required this.enabled,
    required this.onTap,
  });

  final bool visible;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final SmoothColorsThemeExtension extension = Theme.of(
      context,
    ).extension<SmoothColorsThemeExtension>()!;

    return ProductPageReorderButton(
      icon: const icons.Chevron.down(size: 14.0),
      padding: const EdgeInsetsDirectional.only(top: 1.0),
      semanticsLabel: AppLocalizations.of(
        context,
      ).product_page_action_bar_item_move_down,
      enabled: enabled,
      visible: visible,
      disabledColor: visible ? extension.primaryLight : extension.primaryMedium,
      onTap: enabled ? onTap : () {},
    );
  }
}

/// Animated round button, for the items of a list that can be reordered.
class ProductPageReorderButton extends StatefulWidget {
  const ProductPageReorderButton({
    required this.icon,
    required this.semanticsLabel,
    required this.enabled,
    required this.visible,
    required this.onTap,
    this.padding,
    this.enabledColor,
    this.disabledColor,
  });

  final Widget icon;
  final EdgeInsetsGeometry? padding;
  final String semanticsLabel;
  final bool enabled;
  final bool visible;
  final Color? enabledColor;
  final Color? disabledColor;
  final VoidCallback onTap;

  @override
  State<ProductPageReorderButton> createState() =>
      _ProductPageReorderButtonState();
}

class _ProductPageReorderButtonState extends State<ProductPageReorderButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Animation<Color?>? _colorAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: SmoothAnimationsDuration.medium,
    );
  }

  @override
  void didUpdateWidget(covariant ProductPageReorderButton oldWidget) {
    super.didUpdateWidget(oldWidget);

    final SmoothColorsThemeExtension extension = Theme.of(
      context,
    ).extension<SmoothColorsThemeExtension>()!;

    Color? initColor;
    Color? endColor;

    if (widget.enabled != oldWidget.enabled) {
      initColor = oldWidget.enabled
          ? (oldWidget.enabledColor ?? _enabledColor(extension))
          : (oldWidget.disabledColor ?? _disabledColor(extension));
      endColor = widget.enabled
          ? (widget.enabledColor ?? _enabledColor(extension))
          : (widget.disabledColor ?? _disabledColor(extension));
    } else if (widget.enabledColor != oldWidget.enabledColor) {
      initColor = oldWidget.enabledColor ?? _enabledColor(extension);
      endColor = widget.enabledColor ?? _enabledColor(extension);
    } else if (widget.disabledColor != oldWidget.disabledColor) {
      initColor = oldWidget.disabledColor ?? _disabledColor(extension);
      endColor = widget.disabledColor ?? _disabledColor(extension);
    }

    if (initColor == null || endColor == null) {
      return;
    }

    _controller.stop();

    _colorAnimation =
        ColorTween(begin: initColor, end: endColor).animate(_controller)
          ..addListener(() {
            setState(() {});
          });

    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    final SmoothColorsThemeExtension extension = Theme.of(
      context,
    ).extension<SmoothColorsThemeExtension>()!;

    return Semantics(
      label: widget.semanticsLabel,
      button: true,
      enabled: widget.enabled,
      onTap: widget.enabled ? widget.onTap : null,
      excludeSemantics: true,
      child: Tooltip(
        message: widget.semanticsLabel,
        preferBelow: false,
        child: IconTheme(
          data: IconThemeData(
            color: context.lightTheme() || widget.enabled || !widget.visible
                ? Colors.white
                : Colors.transparent,
          ),
          child: InkWell(
            onTap: widget.onTap,
            customBorder: const CircleBorder(),
            child: SizedBox.square(
              dimension: 34.0,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:
                      _colorAnimation?.value ??
                      (widget.enabled
                          ? widget.enabledColor ?? _enabledColor(extension)
                          : widget.disabledColor ?? _disabledColor(extension)),
                ),
                child: Padding(
                  padding: widget.padding ?? EdgeInsets.zero,
                  child: Center(child: widget.icon),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _enabledColor(SmoothColorsThemeExtension extension) {
    return extension.primarySemiDark;
  }

  Color _disabledColor(SmoothColorsThemeExtension extension) {
    return extension.primaryMedium;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
