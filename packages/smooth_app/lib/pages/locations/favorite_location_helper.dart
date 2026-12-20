import 'package:smooth_app/database/dao_osm_location.dart';
import 'package:smooth_app/database/dao_string_list.dart';
import 'package:smooth_app/database/local_database.dart';
import 'package:smooth_app/pages/locations/osm_location.dart';

/// Helper used to set/unset stores as user favorites.
class FavoriteLocationHelper {
  factory FavoriteLocationHelper() {
    _instance ??= FavoriteLocationHelper._();
    return _instance!;
  }

  FavoriteLocationHelper._();

  static FavoriteLocationHelper? _instance;
  static const String _key = DaoStringList.keyPriceStores;

  final Map<(LocalDatabase, String), Future<void>> _pending =
      <(LocalDatabase, String), Future<void>>{};
  final Expando<int> _writeGeneration = Expando<int>();

  /// Sets a store as a favorite store (or not, depending on [isFavorite]).
  Future<void> setFavorite(
    LocalDatabase localDatabase,
    OsmLocation location,
    bool isFavorite,
  ) => _serialize(
    localDatabase,
    _locationToString(location),
    () => _setFavorite(localDatabase, location, isFavorite),
  );

  /// Evaluate each tap after the previous write for this store has finished.
  Future<void> toggleFavorite(
    LocalDatabase localDatabase,
    OsmLocation location,
  ) => _serialize(
    localDatabase,
    _locationToString(location),
    () => _setFavorite(
      localDatabase,
      location,
      !isFavorite(localDatabase, location),
    ),
  );

  /// A second tap can queue another write while the picker checks history.
  Future<bool> hasHistory(LocalDatabase database, OsmLocation location) async {
    final (LocalDatabase, String) key = (database, _locationToString(location));
    final DaoOsmLocation dao = DaoOsmLocation(database);
    while (true) {
      final bool selected = await dao.hasHistory(location);
      final Future<void>? write = _pending[key];
      if (write == null) {
        return selected;
      }
      await write;
    }
  }

  /// Returns whether the location should also leave the picker.
  Future<bool> removeFromHistory(
    LocalDatabase localDatabase,
    OsmLocation location,
  ) => _serialize(localDatabase, _locationToString(location), () async {
    final DaoOsmLocation dao = DaoOsmLocation(localDatabase);
    if (isFavorite(localDatabase, location)) {
      await dao.clearHistory(location);
      return false;
    }
    await dao.delete(location);
    return true;
  });

  Future<T> _serialize<T>(
    LocalDatabase database,
    String locationKey,
    Future<T> Function() action,
  ) async {
    final (LocalDatabase, String) key = (database, locationKey);
    _writeGeneration[database] = (_writeGeneration[database] ?? 0) + 1;
    final Future<T> result = (_pending[key] ?? Future<void>.value()).then(
      (_) => action(),
    );
    // A failed write still reaches its caller. Later operations must be able to proceed.
    final Future<void> completion = result.then<void>(
      (_) {},
      onError: (Object _, StackTrace _) {},
    );
    _pending[key] = completion;
    try {
      return await result;
    } finally {
      if (_pending[key] == completion) {
        _pending.remove(key);
      }
    }
  }

  Future<void> _setFavorite(
    LocalDatabase localDatabase,
    OsmLocation location,
    bool isFavorite,
  ) async {
    final DaoStringList daoStringList = DaoStringList(localDatabase);
    final String locationKey = _locationToString(location);
    if (!isFavorite) {
      await daoStringList.remove(_key, locationKey);
      return;
    }
    // Search results can be favorited without first selecting the location.
    await DaoOsmLocation(localDatabase).put(location, favoriteOnly: true);
    if (!daoStringList.getAll(_key).contains(locationKey)) {
      await daoStringList.add(_key, locationKey);
    }
  }

  /// Include active favorites alongside history, even before first selection.
  Future<List<OsmLocation>> getSearchLocations(
    LocalDatabase localDatabase,
  ) async => (await _readLocations(localDatabase)).locations;

  /// Retry even if a write started and finished during the SQL query.
  Future<({List<OsmLocation> locations, Set<String> keys})> _readLocations(
    LocalDatabase database,
  ) async {
    while (true) {
      final int? generation = _writeGeneration[database];
      await Future.wait(<Future<void>>[
        for (final MapEntry<(LocalDatabase, String), Future<void>> entry
            in _pending.entries)
          if (identical(entry.key.$1, database)) entry.value,
      ]);
      final Set<String> keys = DaoStringList(database).getAll(_key).toSet();
      final List<OsmLocation> locations = await DaoOsmLocation(database).getAll(
        includeUnselected: (OsmLocation location) =>
            keys.contains(_locationToString(location)),
      );
      if (generation == _writeGeneration[database]) {
        return (locations: locations, keys: keys);
      }
    }
  }

  /// Saved favorites in order, including keys whose location details are missing.
  Future<Map<String, OsmLocation?>> getFavorites(
    LocalDatabase localDatabase,
  ) async {
    final (:List<OsmLocation> locations, :Set<String> keys) =
        await _readLocations(localDatabase);
    final Map<String, OsmLocation> byKey = <String, OsmLocation>{
      for (final OsmLocation location in locations)
        _locationToString(location): location,
    };
    return <String, OsmLocation?>{
      for (final String key in keys) key: byKey[key],
    };
  }

  /// Removes keys whose details are still missing when the cleanup runs.
  Future<void> removeUnavailableFavorites(
    LocalDatabase localDatabase,
    Iterable<String> keys,
  ) async {
    for (final String key in keys) {
      await _serialize(localDatabase, key, () async {
        final List<OsmLocation> locations = await DaoOsmLocation(
          localDatabase,
        ).getAll(includeUnselected: (_) => true);
        if (!locations.any(
          (OsmLocation item) => _locationToString(item) == key,
        )) {
          await DaoStringList(localDatabase).remove(_key, key);
        }
      });
    }
  }

  bool isFavorite(LocalDatabase localDatabase, OsmLocation location) =>
      DaoStringList(localDatabase)
          .getAll(_key)
          .contains(_locationToString(location));

  String _locationToString(OsmLocation location) =>
      '${location.osmType}-${location.osmId}';
}
