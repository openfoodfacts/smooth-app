import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/helpers/num_utils.dart';
import 'package:smooth_app/pages/product/product_type_extensions.dart';
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';
import 'package:smooth_app/widgets/v2/smooth_leading_button.dart';
import 'package:vector_graphics/vector_graphics.dart';

class SmoothTopBar2 extends StatefulWidget implements PreferredSizeWidget {
  const SmoothTopBar2({
    required this.title,
    required this.productType,
    this.subTitle,
    this.topWidget,
    this.leadingAction,
    this.forceMultiLines = false,
    this.reducedHeightOnScroll = false,
    this.elevation = 4.0,
    this.elevationColor,
    this.elevationOnScroll = true,
    this.foregroundColor,
    this.backgroundColor,
    this.theme,
    super.key,
  }) : assert(title.length > 0),
       assert(forceMultiLines == false || subTitle == null);

  /// Height without the top view padding
  static const double kTopBar2Height = 100;

  final String title;
  final String? subTitle;
  final double elevation;
  final Color? elevationColor;
  final bool elevationOnScroll;
  final Color? foregroundColor;
  final Color? backgroundColor;
  final bool forceMultiLines;
  final bool reducedHeightOnScroll;
  final ProductType? productType;
  final SmoothTopBar2Theme? theme;

  final PreferredSizeWidget? topWidget;
  final SmoothLeadingAction? leadingAction;

  @override
  State<SmoothTopBar2> createState() => _SmoothTopBar2State();

  @override
  Size get preferredSize => Size(
    double.infinity,
    kTopBar2Height + (topWidget?.preferredSize.height ?? 0.0),
  );
}

class _SmoothTopBar2State extends State<SmoothTopBar2> {
  double _progress = 0.0;
  double _elevation = 0.0;
  ScrollController? _scrollController;

  bool get _needsScrollListener =>
      widget.elevationOnScroll || widget.reducedHeightOnScroll;

  @override
  void initState() {
    super.initState();

    if (!widget.elevationOnScroll) {
      _elevation = widget.elevation;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateScrollController(PrimaryScrollController.maybeOf(context));
  }

  @override
  void didUpdateWidget(covariant SmoothTopBar2 oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.elevationOnScroll != oldWidget.elevationOnScroll ||
        widget.reducedHeightOnScroll != oldWidget.reducedHeightOnScroll) {
      _updateScrollController(PrimaryScrollController.maybeOf(context));
    }

    if (!widget.elevationOnScroll) {
      _elevation = widget.elevation;
    } else if (oldWidget.elevationOnScroll != widget.elevationOnScroll ||
        oldWidget.elevation != widget.elevation) {
      _elevation = widget.elevation * _currentScrollProgress();
    }

    if (!widget.reducedHeightOnScroll) {
      _progress = 0.0;
    } else if (oldWidget.reducedHeightOnScroll !=
        widget.reducedHeightOnScroll) {
      _progress = _currentScrollProgress();
    }
  }

  @override
  void dispose() {
    _scrollController?.removeListener(_onScroll);
    _scrollController = null;
    super.dispose();
  }

  void _updateScrollController(ScrollController? controller) {
    final ScrollController? targetController = _needsScrollListener
        ? controller
        : null;
    if (_scrollController == targetController) {
      return;
    }
    _scrollController?.removeListener(_onScroll);
    _scrollController = targetController;
    _scrollController?.addListener(_onScroll);
  }

  double _currentScrollProgress() {
    final ScrollController? controller = _scrollController;
    if (controller == null ||
        !controller.hasClients ||
        controller.positions.length != 1) {
      return 0.0;
    }
    return controller.offset.progressAndClamp(
      0.0,
      HEADER_ROUNDED_RADIUS.x * 2.0,
      1.0,
    );
  }

  void _onScroll() {
    final ScrollController? controller = _scrollController;
    if (!mounted ||
        controller == null ||
        !controller.hasClients ||
        controller.positions.length != 1) {
      return;
    }
    final double newProgress = controller.offset.progressAndClamp(
      0.0,
      HEADER_ROUNDED_RADIUS.x * 2.0,
      1.0,
    );
    final double newElevation = widget.elevationOnScroll
        ? widget.elevation * newProgress
        : widget.elevation;
    final double targetProgress = widget.reducedHeightOnScroll
        ? newProgress
        : 0.0;

    if (targetProgress != _progress || newElevation != _elevation) {
      setState(() {
        _elevation = newElevation;
        _progress = targetProgress;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final SmoothColorsThemeExtension colors = context
        .extension<SmoothColorsThemeExtension>();
    final TextDirection textDirection = Directionality.of(context);
    final bool lightTheme = context.lightTheme();

    final double imageWidth = MediaQuery.sizeOf(context).width * 0.22;
    final double imageHeight = imageWidth * 114 / 92;
    final BorderRadius borderRadius = BorderRadius.vertical(
      bottom: Radius.circular(
        HEADER_BORDER_RADIUS.topRight.x * (1 - _progress),
      ),
    );

    final Color backgroundColor = _backgroundColor(colors, lightTheme);
    final Color? foregroundColor = _foregroundColor(colors, lightTheme);

    return PhysicalModel(
      color: Colors.transparent,
      elevation: _elevation,
      shadowColor:
          widget.elevationColor ??
          (lightTheme ? Colors.black12 : Colors.white10),
      borderRadius: borderRadius,
      child: ClipRRect(
        borderRadius: borderRadius,
        clipBehavior: Clip.antiAlias,
        child: ColoredBox(
          color: backgroundColor,
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              top: MediaQuery.viewPaddingOf(context).top,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                if (widget.topWidget != null)
                  SizedBox.fromSize(
                    size: widget.topWidget!.preferredSize,
                    child: widget.topWidget,
                  ),
                SizedBox(
                  height: _computeHeight(),
                  child: Stack(
                    children: <Widget>[
                      _getImageAsset(
                        backgroundColor: backgroundColor,
                        textDirection: textDirection,
                        imageWidth: imageWidth,
                        imageHeight: imageHeight,
                      ),
                      Positioned.directional(
                        textDirection: textDirection,
                        top: 0.0,
                        bottom: VERY_LARGE_SPACE * (1 - _progress),
                        start: widget.leadingAction != null
                            ? BALANCED_SPACE
                            : VERY_LARGE_SPACE,
                        end:
                            (imageWidth * 0.75) *
                            (1 - _progress.progressAndClamp(0.5, 0.9, 1.0)),
                        child: Align(
                          alignment: AlignmentDirectional.topStart,
                          child: Row(
                            crossAxisAlignment: widget.subTitle != null
                                ? CrossAxisAlignment.start
                                : CrossAxisAlignment.center,
                            children: <Widget>[
                              if (widget.leadingAction != null) ...<Widget>[
                                Padding(
                                  padding: const EdgeInsetsDirectional.only(
                                    top: 9.0,
                                  ),
                                  child: SmoothLeadingButton(
                                    action: widget.leadingAction!,
                                    foregroundColor: foregroundColor,
                                  ),
                                ),
                                const SizedBox(width: BALANCED_SPACE),
                              ],
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsetsDirectional.only(
                                    bottom: 1.56 * (1 - _progress),
                                    top: _computeTextTopPadding(),
                                  ),
                                  child: _getText(
                                    lightTheme,
                                    colors,
                                    foregroundColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  double _computeHeight() =>
      kToolbarHeight +
      ((SmoothTopBar2.kTopBar2Height - kToolbarHeight) * (1 - _progress));

  Color _backgroundColor(SmoothColorsThemeExtension colors, bool lightTheme) {
    if (widget.backgroundColor != null) {
      return widget.backgroundColor!;
    }

    return lightTheme ? colors.primaryBlack : colors.primaryUltraBlack;
  }

  Color? _foregroundColor(SmoothColorsThemeExtension colors, bool lightTheme) {
    if (widget.foregroundColor != null) {
      return widget.foregroundColor!;
    }
    if (widget.theme == SmoothTopBar2Theme.dark) {
      return lightTheme ? Colors.white : null;
    }
    return Colors.white;
  }

  Positioned _getImageAsset({
    required Color backgroundColor,
    required TextDirection textDirection,
    required double imageWidth,
    required double imageHeight,
  }) {
    final double progress = _progress.progressAndClamp(0.0, 0.7, 1.0);

    if (widget.productType == null) {
      return Positioned.directional(
        textDirection: textDirection,
        bottom: -(imageHeight / 2.1),
        end: -imageWidth * 0.15,
        child: Offstage(
          offstage: progress == 1.0,
          child: ExcludeSemantics(
            child: SvgPicture.asset(
              'assets/product/product_completed_graphic_light.svg',
              width: MediaQuery.sizeOf(context).width * 0.22,
              height: imageHeight,
            ),
          ),
        ),
      );
    }

    final double height = switch (widget.productType!) {
      ProductType.food => imageHeight / 2.1,
      ProductType.beauty => imageHeight / 2.0,
      ProductType.petFood => imageHeight / 2.7,
      ProductType.product => imageHeight / 2.65,
    };

    return Positioned.directional(
      textDirection: textDirection,
      bottom: 0.0,
      end: 0.0,
      child: Offstage(
        offstage: progress == 1.0,
        child: ExcludeSemantics(
          child: SvgPicture(
            AssetBytesLoader(widget.productType!.getIllustration()),
            width: imageWidth,
            height: height,
            colorFilter: progress == 0.0
                ? null
                : ColorFilter.mode(
                    backgroundColor.withValues(alpha: progress),
                    BlendMode.srcATop,
                  ),
          ),
        ),
      ),
    );
  }

  Widget _getText(
    bool lightTheme,
    SmoothColorsThemeExtension colors,
    Color? defaultColor,
  ) {
    final Widget text = Text(
      widget.title,
      maxLines: widget.subTitle != null ? 1 : 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color:
            defaultColor ??
            (lightTheme ? colors.primaryBlack : colors.primaryMedium),
        fontSize: 20.0,
        height: widget.reducedHeightOnScroll ? 1.3 : 1.5,
        fontWeight: FontWeight.bold,
      ),
    );

    if (widget.forceMultiLines) {
      return SizedBox(
        height: (MediaQuery.textScalerOf(context).scale(20.0) * 2.0) * 1.5,
        child: Align(alignment: AlignmentDirectional.centerStart, child: text),
      );
    } else if (widget.subTitle == null) {
      return text;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        text,
        Text(
          widget.subTitle!,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color:
                defaultColor ??
                (lightTheme ? colors.primaryBlack : colors.primaryMedium),
            fontSize: 16.0,
            height: 1.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  double _computeTextTopPadding() {
    double topPadding = widget.leadingAction != null && widget.subTitle != null
        ? (9.0 * (1 - _progress.progressAndClamp(0.2, 0.9, 0.50)))
        : MEDIUM_SPACE;

    if (widget.subTitle != null) {
      topPadding += 4.5 * (1 - _progress);
    }

    return topPadding;
  }
}

enum SmoothTopBar2Theme { light, dark }
