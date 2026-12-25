import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_text_form_field.dart';
import 'package:smooth_app/helpers/strings_helper.dart';
import 'package:smooth_app/pages/input/debounced_text_editing_controller.dart';
import 'package:smooth_app/pages/product/autocomplete.dart';

/// Autocomplete text field.
class SmoothAutocompleteTextField extends StatefulWidget {
  const SmoothAutocompleteTextField({
    required this.focusNode,
    required this.controller,
    required this.autocompleteKey,
    required this.hintText,
    required this.constraints,
    required this.manager,
    this.minLengthForSuggestions = 1,
    this.autofocus = false,
    this.allowEmojis = true,
    this.maxLines = 1,
    this.suffixIcon,
    this.borderRadius,
    this.padding,
    this.textStyle,
    this.textCapitalization,
    this.onSelected,
    this.enabled,
    this.getExcludedSuggestions,
  });

  final FocusNode focusNode;
  final bool autofocus;
  final TextEditingController controller;
  final Key autocompleteKey;
  final String hintText;
  final BoxConstraints constraints;
  final int minLengthForSuggestions;
  final AutocompleteManager? manager;
  final bool allowEmojis;
  final int? maxLines;
  final Widget? suffixIcon;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;
  final TextCapitalization? textCapitalization;
  final bool? enabled;

  /// Additional specific action when a suggested item is selected.
  final Function(String)? onSelected;

  /// Returns the items that should not be suggested, e.g. already selected.
  ///
  /// Called for each search, as the user may add or remove items meanwhile.
  final Iterable<String> Function()? getExcludedSuggestions;

  @override
  State<SmoothAutocompleteTextField> createState() =>
      _SmoothAutocompleteTextFieldState();
}

class _SmoothAutocompleteTextFieldState
    extends State<SmoothAutocompleteTextField> {
  final Map<String, _SearchResults> _suggestions = <String, _SearchResults>{};
  bool _loading = false;

  /// Last value asked for [_loading], which is only applied after the frame.
  bool _requestedLoading = false;
  String? _selectedSearch;

  late DebouncedTextEditingController _debouncedController;

  @override
  void initState() {
    super.initState();
    _debouncedController = DebouncedTextEditingController(
      controller: widget.controller,
    );
  }

  @override
  void dispose() {
    _debouncedController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(SmoothAutocompleteTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    _debouncedController.replaceWith(widget.controller);
  }

  @override
  Widget build(BuildContext context) {
    return RawAutocomplete<String>(
      key: widget.autocompleteKey,
      focusNode: widget.focusNode,
      textEditingController: _debouncedController,
      optionsBuilder: (TextEditingValue value) {
        return _getSuggestions(value.text);
      },
      fieldViewBuilder:
          (
            BuildContext context,
            TextEditingController textEditingController,
            FocusNode focusNode,
            VoidCallback onFieldSubmitted,
          ) => TextField(
            enabled: widget.enabled,
            maxLines: widget.maxLines,
            controller: widget.controller,
            onChanged: (_) {
              if (mounted) {
                setState(() => _selectedSearch = null);
              }
            },
            inputFormatters: <TextInputFormatter>[
              if (!widget.allowEmojis)
                FilteringTextInputFormatter.deny(TextHelper.emojiRegex),
            ],
            textCapitalization:
                widget.textCapitalization ?? TextCapitalization.none,
            style:
                widget.textStyle ??
                DefaultTextStyle.of(context).style.copyWith(fontSize: 15.0),
            decoration: InputDecoration(
              contentPadding:
                  widget.padding ??
                  const EdgeInsets.symmetric(
                    horizontal: SMALL_SPACE,
                    vertical: SMALL_SPACE,
                  ),
              isDense: widget.padding != null,
              suffixIcon: widget.suffixIcon,
              filled: true,
              hintStyle: SmoothTextFormField.defaultHintTextStyle(context),
              hintText: widget.hintText,
              border: OutlineInputBorder(
                borderRadius: widget.borderRadius ?? ANGULAR_BORDER_RADIUS,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: widget.borderRadius ?? CIRCULAR_BORDER_RADIUS,
                borderSide: const BorderSide(
                  color: Colors.transparent,
                  width: 5.0,
                ),
              ),
              suffix: Offstage(
                offstage: !_loading,
                child: SizedBox(
                  width:
                      Theme.of(context).textTheme.titleMedium?.fontSize ?? 15,
                  height:
                      Theme.of(context).textTheme.titleMedium?.fontSize ?? 15,
                  child: const CircularProgressIndicator.adaptive(
                    strokeWidth: 1.0,
                  ),
                ),
              ),
            ),
            autofocus: widget.autofocus,
            focusNode: focusNode,
          ),
      onSelected: (String search) {
        _selectedSearch = search;
        _setLoading(false);
        widget.onSelected?.call(search);
      },
      optionsViewBuilder:
          (
            BuildContext lContext,
            AutocompleteOnSelected<String> onSelected,
            Iterable<String> options,
          ) {
            String input = '';

            for (final String key in _suggestions.keys) {
              if (_suggestions[key].hashCode == options.hashCode) {
                input = key;
                break;
              }
            }

            if (input == _searchInput) {
              _setLoading(false);
            }

            return AutocompleteOptions<String>(
              displayStringForOption: RawAutocomplete.defaultStringForOption,
              onSelected: onSelected,
              options: options,
              // Width = Row width - horizontal padding
              maxOptionsWidth: widget.constraints.maxWidth - (LARGE_SPACE * 2),
              maxOptionsHeight: _getMaxOptionsHeight(),
              search: input,
            );
          },
    );
  }

  /// Max height that keeps the options above the bottom of the scrollable.
  double _getMaxOptionsHeight() {
    final double maxHeight = MediaQuery.sizeOf(context).height / 3;
    final RenderBox? field = context.findRenderObject() as RenderBox?;
    final RenderBox? scrollable =
        Scrollable.maybeOf(
              context,
              axis: Axis.vertical,
            )?.context.findRenderObject()
            as RenderBox?;
    if (field == null || scrollable == null) {
      return maxHeight;
    }
    final double available =
        (scrollable.localToGlobal(Offset.zero) & scrollable.size).bottom -
        (field.localToGlobal(Offset.zero) & field.size).bottom;
    // Not even two rows: overlapping what's below beats unusable options.
    if (available < MINIMUM_TOUCH_SIZE * 2) {
      return maxHeight;
    }
    return available > maxHeight ? maxHeight : available;
  }

  String get _searchInput => widget.controller.text.trim();

  void _setLoading(bool loading) {
    if (_requestedLoading != loading) {
      _requestedLoading = loading;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _loading != _requestedLoading) {
          setState(() => _loading = _requestedLoading);
        }
      });
    }
  }

  Future<_SearchResults> _getSuggestions(String search) async {
    if (search == _selectedSearch) {
      return _SearchResults.empty();
    }

    final DateTime start = DateTime.now();

    if (_suggestions[search] != null) {
      final _SearchResults results = _withoutExcluded(_suggestions[search]!);
      _stopLoadingIfEmpty(search, results);
      return results;
    } else if (widget.manager == null ||
        search.length < widget.minLengthForSuggestions) {
      _suggestions[search] = _SearchResults.empty();
      _stopLoadingIfEmpty(search, _suggestions[search]!);
      return _suggestions[search]!;
    }

    _setLoading(true);

    try {
      _suggestions[search] = _SearchResults(
        await widget.manager!.getSuggestions(search),
      );
    } catch (_) {}

    final _SearchResults results = _withoutExcluded(
      _suggestions[search] ?? _SearchResults.empty(),
    );

    _stopLoadingIfEmpty(search, results);

    if (_searchInput != search &&
        start.difference(DateTime.now()).inSeconds > 5) {
      // Ignore this request, it's too long and this is not even the current search
      return _SearchResults.empty();
    } else {
      return results;
    }
  }

  /// Without results, the options are not built, and cannot stop the loading.
  ///
  /// Only for the current search: a more recent one may still be loading.
  void _stopLoadingIfEmpty(String search, _SearchResults results) {
    if (results.isEmpty && search == widget.controller.text) {
      _setLoading(false);
    }
  }

  /// Removes the items that should not be suggested, ignoring the case.
  ///
  /// The cached [results] are left untouched: an item that is excluded now may
  /// be suggested again later, if the user removes it from the selection.
  _SearchResults _withoutExcluded(_SearchResults results) {
    final Set<String>? excluded = widget.getExcludedSuggestions
        ?.call()
        .map(_normalize)
        .toSet();
    if (excluded == null || excluded.isEmpty) {
      return results;
    }
    return _SearchResults.filtered(
      results,
      (String suggestion) => !excluded.contains(_normalize(suggestion)),
    );
  }

  static String _normalize(String value) => value.trim().toLowerCase();
}

@immutable
class _SearchResults extends DelegatingList<String> {
  _SearchResults(List<String>? results)
    : _uniqueId = DateTime.now().millisecondsSinceEpoch,
      super(results ?? <String>[]);

  _SearchResults.empty() : this(null);

  /// Keeps the id of [source], as it's still the result of the same search.
  _SearchResults.filtered(_SearchResults source, bool Function(String) test)
    : _uniqueId = source._uniqueId,
      super(source.where(test).toList());

  final int _uniqueId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _SearchResults &&
          runtimeType == other.runtimeType &&
          _uniqueId == other._uniqueId;

  @override
  int get hashCode => _uniqueId;
}
