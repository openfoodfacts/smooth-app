import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/generic_lib/design_constants.dart';
import 'package:smooth_app/generic_lib/widgets/smooth_card.dart';
import 'package:smooth_app/l10n/app_localizations.dart';
import 'package:smooth_app/pages/locations/favorite_location_helper.dart';
import 'package:smooth_app/pages/locations/osm_location.dart';
import 'package:smooth_app/pages/locations/osm_location_kind.dart';
import 'package:smooth_app/pages/locations/search_location_helper.dart';
import 'package:smooth_app/resources/app_icons.dart' as icons;
import 'package:smooth_app/themes/smooth_theme_colors.dart';
import 'package:smooth_app/widgets/smooth_app_bar.dart';
import 'package:smooth_app/widgets/smooth_scaffold.dart';

class FavoriteLocationsPage extends StatefulWidget {
  const FavoriteLocationsPage();

  @override
  State<FavoriteLocationsPage> createState() => _FavoriteLocationsPageState();
}

class _FavoriteLocationsPageState extends State<FavoriteLocationsPage> {
  final FavoriteLocationHelper _helper = FavoriteLocationHelper();
  late final LocalDatabase _database = context.read<LocalDatabase>();
  final Map<String, OsmLocation> _stores = <String, OsmLocation>{};
  final List<String> _unavailableKeys = <String>[];
  bool _busy = false;
  bool _loadFailed = false;

  @override
  void initState() {
    super.initState();
    _syncFavorites();
  }

  Future<void> _syncFavorites({bool search = false}) async {
    if (_busy) {
      return;
    }
    setState(() => _busy = true);
    try {
      if (search) {
        final OsmLocation? location = await SearchLocationHelper.pick(context);
        if (location != null) {
          await _helper.setFavorite(_database, location, true);
        }
      }
      // Search can change hearts even when dismissed without a selection.
      // Merge so accidental removals can be undone until this page closes.
      await _loadFavorites();
      _loadFailed = false;
    } catch (_) {
      _loadFailed = _stores.isEmpty;
      _showError();
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _loadFavorites() async {
    final Map<String, OsmLocation?> favorites = await _helper.getFavorites(
      _database,
    );
    _unavailableKeys.clear();
    for (final MapEntry<String, OsmLocation?> entry in favorites.entries) {
      if (entry.value case final OsmLocation location) {
        _stores[entry.key] = location;
      } else if (!_stores.containsKey(entry.key)) {
        _unavailableKeys.add(entry.key);
      }
    }
  }

  Future<void> _removeUnavailableFavorites() async {
    if (_busy) {
      return;
    }
    setState(() => _busy = true);
    try {
      await _helper.removeUnavailableFavorites(_database, _unavailableKeys);
      await _loadFavorites();
    } catch (_) {
      _showError();
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _toggle(OsmLocation location) async {
    if (_busy) {
      return;
    }
    setState(() => _busy = true);
    try {
      await _helper.toggleFavorite(_database, location);
    } catch (_) {
      _showError();
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  void _showError() {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).error)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations strings = AppLocalizations.of(context);
    return SmoothScaffold(
      appBar: SmoothAppBar(title: Text(strings.prices_favorite_stores)),
      floatingActionButton: FloatingActionButton(
        tooltip: strings.prices_favorite_stores_add,
        onPressed: _busy ? null : () => _syncFavorites(search: true),
        child: const icons.Add(),
      ),
      body: SafeArea(child: _buildStores(strings)),
    );
  }

  Widget _buildStores(AppLocalizations strings) {
    if (_stores.isEmpty && _unavailableKeys.isEmpty) {
      if (_busy) {
        return const Center(child: CircularProgressIndicator.adaptive());
      }
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(LARGE_SPACE),
          child: Text(
            _loadFailed ? strings.error : strings.prices_favorite_stores_empty,
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    final List<OsmLocation> stores = _stores.values.toList();
    final Color heartColor = context
        .extension<SmoothColorsThemeExtension>()
        .secondaryVibrant;
    return ListView.builder(
      padding: const EdgeInsets.only(
        bottom: kToolbarHeight + 2 * kFloatingActionButtonMargin,
      ),
      itemCount: stores.length + (_unavailableKeys.isEmpty ? 0 : 1),
      itemBuilder: (BuildContext context, int index) {
        if (index == stores.length) {
          return Center(
            child: TextButton(
              onPressed: _busy ? null : _removeUnavailableFavorites,
              child: Text(strings.prices_favorite_stores_remove_unavailable),
            ),
          );
        }
        final OsmLocation location = stores[index];
        final bool favorite = _helper.isFavorite(_database, location);
        final String? subtitle = location.getSubtitle();
        return SmoothCard(
          child: ListTile(
            leading: OsmLocationKind.of(location).icon,
            title: Text(location.getTitle() ?? location.primaryKey),
            subtitle: subtitle == null ? null : Text(subtitle),
            trailing: IconButton(
              tooltip: favorite
                  ? strings.search_location_favorite_remove
                  : strings.search_location_favorite_add,
              icon: favorite
                  ? const icons.Heart.filled()
                  : const icons.Heart.outline(),
              color: favorite ? heartColor : null,
              onPressed: _busy ? null : () => _toggle(location),
            ),
          ),
        );
      },
    );
  }
}
