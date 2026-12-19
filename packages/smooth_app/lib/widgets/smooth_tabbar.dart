import 'dart:ui' as ui;

import 'package:collection/collection.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/helpers/num_utils.dart';
import 'package:smooth_app/helpers/ui_helpers.dart';
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/themes/theme_provider.dart';

class SmoothTabBar<T> extends StatefulWidget {
  const SmoothTabBar({
    required this.tabController,
    required this.items,
    required this.onTabChanged,
    this.padding,
    this.leadingItems,
    this.trailingItems,
    this.overflowMainColor,
    this.unselectedTabColor,
    this.endButton,
    super.key,
  }) : assert(items.length > 0);

  static const double TAB_BAR_HEIGHT = 46.0;
  static const double END_BUTTON_WIDTH = MINIMUM_TOUCH_SIZE;

  final TabController tabController;
  final Iterable<SmoothTabBarItem<T>> items;
  final Iterable<Widget?>? leadingItems;
  final Iterable<Widget?>? trailingItems;
  final Function(T) onTabChanged;
  final EdgeInsetsGeometry? padding;
  final Color? overflowMainColor;
  final Color? unselectedTabColor;

  /// Button displayed after the last tab: it scrolls with the tabs.
  final Widget? endButton;

  @override
  State<SmoothTabBar<T>> createState() => _SmoothTabBarState<T>();
}

class _SmoothTabBarState<T> extends State<SmoothTabBar<T>> {
  double _horizontalProgress = 0.0;

  /// Distance between the current scroll position and the end of the tabs.
  final ValueNotifier<double> _extentAfter = ValueNotifier<double>(
    double.infinity,
  );

  ScrollPosition? _scrollPosition;

  @override
  void didUpdateWidget(covariant SmoothTabBar<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.tabController != oldWidget.tabController) {
      // With a new controller, the [TabBar] scrolls without any notification.
      onNextFrame(() {
        final ScrollPosition? position = _scrollPosition;
        if (mounted && position != null && position.hasContentDimensions) {
          _updateExtentAfter(position);
          setState(() => _horizontalProgress = _getProgress(position));
        }
      });
    }
  }

  double _getProgress(ScrollMetrics metrics) => metrics.maxScrollExtent == 0.0
      ? 0.0
      : metrics.pixels / metrics.maxScrollExtent;

  void _updateExtentAfter(ScrollMetrics metrics) {
    final double extentAfter = metrics.maxScrollExtent - metrics.pixels;
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      onNextFrame(() {
        if (mounted) {
          _extentAfter.value = extentAfter;
        }
      });
    } else {
      _extentAfter.value = extentAfter;
    }
  }

  @override
  void dispose() {
    _extentAfter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Widget tabBar = _buildTabBar(context);
    if (widget.endButton == null) {
      return tabBar;
    }
    final double direction = Directionality.of(context) == TextDirection.ltr
        ? 1.0
        : -1.0;
    return NotificationListener<ScrollMetricsNotification>(
      onNotification: (ScrollMetricsNotification notif) {
        _scrollPosition = Scrollable.maybeOf(notif.context)?.position;
        _updateExtentAfter(notif.metrics);
        return false;
      },
      child: Stack(
        fit: StackFit.passthrough,
        clipBehavior: Clip.hardEdge,
        children: <Widget>[
          tabBar,
          // In the space reserved after the last tab
          PositionedDirectional(
            end: 0.0,
            top: 0.0,
            bottom: 0.0,
            width: SmoothTabBar.END_BUTTON_WIDTH,
            child: ValueListenableBuilder<double>(
              valueListenable: _extentAfter,
              builder: (_, double extentAfter, Widget? child) =>
                  extentAfter < SmoothTabBar.END_BUTTON_WIDTH
                  ? ClipRect(
                      child: Transform.translate(
                        offset: Offset(extentAfter * direction, 0.0),
                        child: child,
                      ),
                    )
                  : EMPTY_WIDGET,
              child: widget.endButton,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar(BuildContext context) {
    final SmoothColorsThemeExtension theme = context
        .extension<SmoothColorsThemeExtension>();
    final bool lightTheme = context.lightTheme();

    return CustomPaint(
      foregroundPainter: _ProductHeaderTabBarPainter(
        progress: _horizontalProgress,
        primaryColor:
            widget.overflowMainColor ??
            (lightTheme ? theme.primaryLight : theme.primaryDark),
        bottomSeparatorColor: lightTheme
            ? theme.secondaryLight
            : theme.primaryNormal,
      ),
      child: SizedBox(
        height: SmoothTabBar.TAB_BAR_HEIGHT,
        child: NotificationListener<ScrollNotification>(
          onNotification: (ScrollNotification notif) {
            _updateExtentAfter(notif.metrics);
            onNextFrame(() {
              setState(() {
                _horizontalProgress =
                    notif.metrics.pixels / notif.metrics.maxScrollExtent;
              });
            });

            return false;
          },
          child: TabBar(
            controller: widget.tabController,
            tabs: widget.items
                .mapIndexed(
                  (int position, SmoothTabBarItem<T> item) => _SmoothTab<T>(
                    item: item,
                    leading: widget.leadingItems?.elementAtOrNull(position),
                    trailing: widget.trailingItems?.elementAtOrNull(position),
                    selected: widget.tabController.index == position,
                  ),
                )
                .toList(growable: false),
            isScrollable: true,
            padding: widget.endButton == null
                ? widget.padding
                : (widget.padding ?? EdgeInsets.zero).add(
                    const EdgeInsetsDirectional.only(
                      end: SmoothTabBar.END_BUTTON_WIDTH,
                    ),
                  ),
            labelPadding: EdgeInsets.zero,
            tabAlignment: TabAlignment.start,
            overlayColor: WidgetStatePropertyAll<Color>(
              lightTheme
                  ? theme.primaryNormal.withValues(alpha: 0.2)
                  : theme.primaryLight.withValues(alpha: 0.2),
            ),
            unselectedLabelColor: widget.unselectedTabColor ?? Colors.white,
            splashBorderRadius: const BorderRadius.vertical(
              top: Radius.circular(5.0),
            ),
            labelStyle: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15.0,
              color: theme.primaryBlack,
            ),
            unselectedLabelStyle: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15.0,
              color: lightTheme ? theme.primaryBlack : theme.primaryMedium,
            ),
            dividerColor: theme.primaryDark,
            indicator: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: theme.primaryDark, width: 3.0),
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(5.0),
              ),
              color: theme.primaryLight,
            ),
            onTap: (int position) => widget.onTabChanged.call(
              widget.items.elementAt(position).value,
            ),
          ),
        ),
      ),
    );
  }
}

class SmoothTabBarItem<T> {
  const SmoothTabBarItem({required this.label, required this.value})
    : assert(label.length > 0);

  final String label;
  final T value;
}

class _SmoothTab<T> extends StatelessWidget {
  const _SmoothTab({
    required this.item,
    required this.selected,
    this.leading,
    this.trailing,
  });

  final SmoothTabBarItem<T> item;
  final Widget? leading;
  final Widget? trailing;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final Widget child;
    if (leading == null && trailing == null) {
      child = Text(item.label);
    } else {
      child = IconTheme(
        data: IconThemeData(
          color: DefaultTextStyle.of(context).style.color,
          size: 15.0,
        ),
        child: Row(
          children: <Widget>[
            ?leading,
            Padding(
              padding: EdgeInsetsDirectional.only(
                start: leading != null ? SMALL_SPACE : 0.0,
                end: trailing != null ? SMALL_SPACE : 0.0,
              ),
              child: Text(item.label),
            ),
            ?trailing,
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child: Center(child: child),
    );
  }
}

class _ProductHeaderTabBarPainter extends CustomPainter {
  _ProductHeaderTabBarPainter({
    required this.progress,
    required this.primaryColor,
    required this.bottomSeparatorColor,
  });

  final double progress;
  final Color primaryColor;
  final Color bottomSeparatorColor;
  final Paint _paint = Paint();

  @override
  void paint(Canvas canvas, Size size) {
    final double gradientSize = size.width * 0.1;
    final Color backgroundColor = primaryColor.withValues(alpha: 0.0);

    if (progress > 0.0) {
      _paint.shader = ui.Gradient.linear(
        Offset.zero,
        Offset(gradientSize, 0.0),
        <Color>[
          primaryColor.withValues(
            alpha: progress.progressAndClamp(0.0, 0.3, 1.0),
          ),
          backgroundColor,
        ],
      );

      canvas.drawRect(Rect.fromLTWH(0, 0, gradientSize, size.height), _paint);
    }

    if (progress < 1.0) {
      _paint.shader = ui.Gradient.linear(
        Offset(size.width - gradientSize, 0.0),
        Offset(size.width, 0.0),
        <Color>[
          backgroundColor,
          primaryColor.withValues(
            alpha: 1 - progress.progressAndClamp(0.7, 1.0, 1.0),
          ),
        ],
      );

      canvas.drawRect(
        Rect.fromLTWH(size.width - gradientSize, 0, size.width, size.height),
        _paint,
      );
    }

    _paint
      ..shader = null
      ..color = bottomSeparatorColor;
    canvas.drawLine(
      Offset(0, size.height - 1.0),
      Offset(size.width, size.height - 1.0),
      _paint,
    );
  }

  @override
  bool shouldRepaint(_ProductHeaderTabBarPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
