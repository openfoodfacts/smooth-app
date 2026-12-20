import 'package:material_ui/material_ui.dart';

/// Common search preloaded list item.
abstract class SearchPreloadedItem {
  /// Displays the list item.
  ///
  /// [onDeleteItem] is called when the user asks to remove the item. Without
  /// it, the item cannot be removed.
  /// [onFavoriteChanged] is called once the item changed its favorite status.
  Widget getWidget(
    BuildContext context, {
    VoidCallback? onDeleteItem,
    VoidCallback? onFavoriteChanged,
  });

  /// Whether this item must be displayed before the others.
  bool isPinned(BuildContext context) => false;

  /// Whether an unpinned item still belongs in the history list.
  Future<bool> hasHistory(BuildContext context) async => true;

  /// Removes this item from history and returns whether to remove it from the list.
  Future<bool> delete(BuildContext context);
}
