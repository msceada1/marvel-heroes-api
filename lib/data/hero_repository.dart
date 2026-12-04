import '../model/hero_item.dart';
import 'favorites_database.dart';
import 'hero_api_service.dart';

class HeroRepository {
  HeroRepository(this.database, this.api);
  final FavoritesDatabase database;
  final HeroApiService api;

  Future<List<HeroItem>> catalog() => api.fetchCatalog();
  Future<List<HeroItem>> favorites() => database.readFavorites();
  Future<void> saveFavorite(HeroItem hero) => database.saveFavorite(hero);
  Future<void> deleteFavorite(String id) => database.removeFavorite(id);

  Future<void> close() async {
    api.close();
    await database.close();
  }
}
