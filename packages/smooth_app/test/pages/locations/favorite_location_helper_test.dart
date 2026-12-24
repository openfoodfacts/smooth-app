import 'package:flutter_test/flutter_test.dart';
import 'package:openfoodfacts/openfoodfacts.dart';
import 'package:smooth_app/database/dao_osm_location.dart';
import 'package:smooth_app/database/dao_string_list.dart';
import 'package:smooth_app/pages/locations/favorite_location_helper.dart';
import 'package:smooth_app/pages/locations/osm_location.dart';
import 'package:sqflite/sqflite.dart';

import '../../tests_utils/favorite_locations_test_database.dart';

const OsmLocation _store = OsmLocation(
  osmId: 123,
  osmType: LocationOSMType.node,
  longitude: 2.3,
  latitude: 48.8,
  name: 'Local store',
  city: 'Paris',
);

const OsmLocation _otherStore = OsmLocation(
  osmId: 123,
  osmType: LocationOSMType.way,
  longitude: 2.4,
  latitude: 48.9,
  name: 'Other store',
);

/// Finish a write after SQLite takes its snapshot but before the DAO sees it.
class _OverlappingReadDatabase extends Fake implements Database {
  _OverlappingReadDatabase(this.database);

  @override
  final Database database;
  Future<void> Function()? afterRead;
  int queryCount = 0;

  @override
  Future<List<Map<String, Object?>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  }) async {
    queryCount++;
    final List<Map<String, Object?>> rows = await database.query(
      table,
      columns: columns,
      orderBy: orderBy,
    );
    final Future<void> Function()? write = afterRead;
    afterRead = null;
    await write?.call();
    return rows;
  }

  @override
  Future<int> insert(
    String table,
    Map<String, Object?> values, {
    String? nullColumnHack,
    ConflictAlgorithm? conflictAlgorithm,
  }) => database.insert(table, values, conflictAlgorithm: conflictAlgorithm);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final FavoriteLocationHelper helper = FavoriteLocationHelper();
  late FavoriteLocationsTestStorage storage;

  setUp(() async {
    storage = FavoriteLocationsTestStorage();
    await storage.init();
  });

  tearDown(() => storage.delete());

  test(
    'reads query once and the next read sees overlapping writes',
    () async {
      final _OverlappingReadDatabase sql = _OverlappingReadDatabase(
        storage.localDatabase.database,
      );
      final FavoriteLocationsTestDatabase database =
          FavoriteLocationsTestDatabase(sql);
      addTearDown(database.dispose);
      sql.afterRead = () => helper.setFavorite(database, _store, true);
      final Map<String, OsmLocation> favorites = await helper.getFavorites(
        database,
      );
      expect(sql.queryCount, 1);
      expect(favorites, isEmpty);
      expect(
        (await helper.getFavorites(database))['LocationOSMType.node-123']?.city,
        _store.city,
      );
      expect(sql.queryCount, 2);

      sql.afterRead = () => helper.setFavorite(database, _otherStore, true);
      final List<OsmLocation> locations = await helper.getSearchLocations(
        database,
      );
      expect(sql.queryCount, 3);
      expect(locations.single.name, _store.name);
      expect(
        (await helper.getSearchLocations(database)).map(
          (OsmLocation item) => item.name,
        ),
        unorderedEquals(<String?>[_store.name, _otherStore.name]),
      );
      expect(sql.queryCount, 4);
      expect(await DaoOsmLocation(storage.localDatabase).getAll(), isEmpty);
    },
  );

  test('starts empty and caches details when adding a search result', () async {
    expect(await helper.getFavorites(storage.localDatabase), isEmpty);
    await helper.setFavorite(storage.localDatabase, _store, true);

    expect(helper.isFavorite(storage.localDatabase, _store), isTrue);
    final Map<String, OsmLocation> favorites = await helper.getFavorites(
      storage.localDatabase,
    );
    expect(favorites.values.single.name, _store.name);
    expect(favorites.values.single.city, _store.city);
    expect(await DaoOsmLocation(storage.localDatabase).getAll(), isEmpty);
    expect(
      (await helper.getSearchLocations(storage.localDatabase)).single.osmId,
      _store.osmId,
    );
  });

  test(
    'favoriting a partial result preserves address, access time and order',
    () async {
      final DaoOsmLocation dao = DaoOsmLocation(storage.localDatabase);
      await dao.put(_store);
      await storage.localDatabase.database.execute(
        'UPDATE osm_location SET last_access = 1',
      );
      await dao.put(_otherStore);
      const OsmLocation partial = OsmLocation(
        osmId: 123,
        osmType: LocationOSMType.node,
        longitude: 0,
        latitude: 0,
      );

      await helper.setFavorite(storage.localDatabase, partial, true);
      await helper.setFavorite(storage.localDatabase, partial, false);
      await helper.setFavorite(storage.localDatabase, partial, true);

      final List<OsmLocation> recent = await dao.getAll();
      expect(recent.map((OsmLocation item) => item.name), <String?>[
        _otherStore.name,
        _store.name,
      ]);
      expect(recent.last.city, _store.city);
      expect(recent.last.longitude, _store.longitude);
      expect(
        (await storage.localDatabase.database.query(
          'osm_location',
          orderBy: 'last_access',
        )).first['last_access'],
        1,
      );
    },
  );

  test('only selecting a favorite records it in history', () async {
    final DaoOsmLocation dao = DaoOsmLocation(storage.localDatabase);
    await dao.put(_otherStore);
    await helper.setFavorite(storage.localDatabase, _store, true);
    expect(
      await helper.getSearchLocations(storage.localDatabase),
      hasLength(2),
    );
    expect((await dao.getAll()).single.name, _otherStore.name);
    await dao.put(_store);
    await helper.setFavorite(storage.localDatabase, _store, false);
    expect(await dao.getAll(), hasLength(2));
    expect(
      await helper.getSearchLocations(storage.localDatabase),
      hasLength(2),
    );
  });

  test(
    'overlapping toggles are applied in order and visible to the next read',
    () async {
      final Future<void> first = helper.toggleFavorite(
        storage.localDatabase,
        _store,
      );
      final Future<void> second = helper.toggleFavorite(
        storage.localDatabase,
        _store,
      );
      expect(await helper.getFavorites(storage.localDatabase), isEmpty);
      await Future.wait(<Future<void>>[first, second]);

      final List<Future<void>> toggles = <Future<void>>[
        helper.toggleFavorite(storage.localDatabase, _store),
        helper.toggleFavorite(storage.localDatabase, _store),
        helper.toggleFavorite(storage.localDatabase, _store),
        helper.toggleFavorite(storage.localDatabase, _otherStore),
      ];
      expect(await helper.getFavorites(storage.localDatabase), hasLength(2));
      await Future.wait(toggles);
      expect(await DaoOsmLocation(storage.localDatabase).getAll(), isEmpty);
    },
  );

  test(
    'removing legacy history keeps favorites and deletes ordinary locations',
    () async {
      final DaoOsmLocation dao = DaoOsmLocation(storage.localDatabase);
      await dao.put(_store);
      await dao.put(_otherStore);
      await DaoStringList(storage.localDatabase).add(
        DaoStringList.keyPriceStores,
        'LocationOSMType.node-123',
      );

      expect(
        await helper.removeFromHistory(storage.localDatabase, _store),
        isFalse,
      );
      expect(await dao.hasHistory(_store), isFalse);
      expect((await dao.getAll()).single.osmType, _otherStore.osmType);
      expect(
        await helper.removeFromHistory(storage.localDatabase, _otherStore),
        isTrue,
      );

      await storage.close();
      await storage.open();
      final OsmLocation favorite = (await helper.getSearchLocations(
        storage.localDatabase,
      )).single;
      expect(favorite.city, _store.city);
      expect(favorite.longitude, _store.longitude);
      expect(helper.isFavorite(storage.localDatabase, _store), isTrue);
      expect(await DaoOsmLocation(storage.localDatabase).getAll(), isEmpty);
      expect(
        (await storage.localDatabase.database.query('osm_location'))
            .single['last_access'],
        0,
      );
    },
  );

  test('duplicates keep saved order and OSM types remain distinct', () async {
    await helper.setFavorite(storage.localDatabase, _store, true);
    await helper.setFavorite(storage.localDatabase, _otherStore, true);
    final List<String> keys = (await helper.getFavorites(
      storage.localDatabase,
    )).keys.toList();
    await helper.setFavorite(storage.localDatabase, _store, true);

    expect((await helper.getFavorites(storage.localDatabase)).keys, keys);
    expect(keys, hasLength(2));
    expect(helper.isFavorite(storage.localDatabase, _otherStore), isTrue);
  });

  test('favorites and details survive closing and reopening storage', () async {
    await helper.setFavorite(storage.localDatabase, _store, true);
    await storage.close();
    await storage.open();

    expect(helper.isFavorite(storage.localDatabase, _store), isTrue);
    expect(
      (await helper.getFavorites(storage.localDatabase)).values.single.name,
      _store.name,
    );

    await helper.setFavorite(storage.localDatabase, _store, false);
    await storage.close();
    await storage.open();
    expect(helper.isFavorite(storage.localDatabase, _store), isFalse);
    expect(await helper.getFavorites(storage.localDatabase), isEmpty);
    expect(await DaoOsmLocation(storage.localDatabase).getAll(), isEmpty);
    expect(await helper.getSearchLocations(storage.localDatabase), isEmpty);
  });

  test('legacy keys resolve without rewriting the saved identifiers', () async {
    await DaoOsmLocation(storage.localDatabase).put(_store);
    const String key = 'LocationOSMType.node-123';
    await DaoStringList(
      storage.localDatabase,
    ).add(DaoStringList.keyPriceStores, key);

    final Map<String, OsmLocation> favorites = await helper.getFavorites(
      storage.localDatabase,
    );
    expect(favorites.keys, <String>[key]);
    expect(favorites[key]?.name, _store.name);
    expect(helper.isFavorite(storage.localDatabase, _store), isTrue);
  });

  test(
    'missing details stay hidden and recover without rewriting saved keys',
    () async {
      const String key = 'LocationOSMType.node-123';
      await helper.setFavorite(storage.localDatabase, _store, true);
      await helper.setFavorite(storage.localDatabase, _otherStore, true);
      await DaoOsmLocation(storage.localDatabase).delete(_store);
      await storage.close();
      await storage.open();
      final DaoStringList dao = DaoStringList(storage.localDatabase);
      expect((await helper.getFavorites(storage.localDatabase)).keys, <String>[
        'LocationOSMType.way-123',
      ]);
      expect(
        (await helper.getSearchLocations(storage.localDatabase)).single.name,
        _otherStore.name,
      );
      expect(dao.getAll(DaoStringList.keyPriceStores), <String>[
        key,
        'LocationOSMType.way-123',
      ]);

      await DaoOsmLocation(storage.localDatabase)
          .put(_store, favoriteOnly: true);
      final Map<String, OsmLocation> favorites = await helper.getFavorites(
        storage.localDatabase,
      );
      expect(favorites.keys, <String>[key, 'LocationOSMType.way-123']);
      expect(favorites[key]?.city, _store.city);
      expect(await DaoOsmLocation(storage.localDatabase).getAll(), isEmpty);
    },
  );

  test(
    'failed writes reach the caller and do not block later writes',
    () async {
      final FavoriteLocationsTestDatabase database = storage.localDatabase;
      await database.database.execute('DROP TABLE osm_location');
      await expectLater(
        helper.toggleFavorite(database, _store),
        throwsA(isA<DatabaseException>()),
      );
      expect(helper.isFavorite(database, _store), isFalse);
      await DaoOsmLocation.onUpgrade(database.database, 0, 9);
      await helper.toggleFavorite(database, _store);
      expect(helper.isFavorite(database, _store), isTrue);
    },
  );

  test('changes notify existing location consumers after saving', () async {
    int notifications = 0;
    storage.localDatabase.addListener(() => notifications++);

    await helper.setFavorite(storage.localDatabase, _store, true);
    expect(notifications, 1);
    await helper.setFavorite(storage.localDatabase, _store, true);
    expect(notifications, 1);
    await helper.setFavorite(storage.localDatabase, _store, false);
    expect(notifications, 2);
  });
}
