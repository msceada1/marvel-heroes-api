import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../model/hero_item.dart';

part 'favorites_database.g.dart';

class FavoriteHeroes extends Table {
  TextColumn get heroId => text()();
  TextColumn get name => text().nullable()();
  TextColumn get imageUrl => text().nullable()();
  IntColumn get power => integer().nullable()();
  IntColumn get intelligence => integer().nullable()();

  @override
  Set<Column> get primaryKey => {heroId};
}

@DriftDatabase(tables: [FavoriteHeroes])
class FavoritesDatabase extends _$FavoritesDatabase {
  FavoritesDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'marvel_heroes_ud3'));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(onUpgrade: (m, from, to) async {
    if (from < 2) {
      await m.addColumn(favoriteHeroes, favoriteHeroes.name);
      await m.addColumn(favoriteHeroes, favoriteHeroes.imageUrl);
      await m.addColumn(favoriteHeroes, favoriteHeroes.power);
      await m.addColumn(favoriteHeroes, favoriteHeroes.intelligence);
    }
  });

  // RETO UD3 A2: leer filas y reconstruir las fichas de Favoritos.
  Future<List<HeroItem>> readFavorites() async {
    final rows = await (select(favoriteHeroes)
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
    return rows
        .map((row) => HeroItem(row.heroId, row.name ?? row.heroId, row.power,
            row.intelligence, '',
            imageUrl: row.imageUrl))
        .toList();
  }

  // RETO UD3 A2: guarda los campos de la ficha remota, con heroId como clave.
  Future<void> saveFavorite(HeroItem hero) async {
    await into(favoriteHeroes).insertOnConflictUpdate(
      FavoriteHeroesCompanion.insert(
        heroId: hero.id,
        name: Value(hero.name),
        imageUrl: Value(hero.imageUrl),
        power: Value(hero.power),
        intelligence: Value(hero.intelligence),
      ),
    );
  }

  // RETO UD3 A2: elimina solo la fila correspondiente al ID.
  Future<void> removeFavorite(String id) async {
    await (delete(favoriteHeroes)..where((t) => t.heroId.equals(id))).go();
  }

}
