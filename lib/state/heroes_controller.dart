import 'package:flutter/foundation.dart';
import '../data/hero_repository.dart';
import '../model/hero_item.dart';

class HeroesController extends ChangeNotifier {
  HeroesController(this.repository, {this.catalog = const []});
  final HeroRepository repository;

  List<HeroItem> catalog;
  bool loadingCatalog = false;
  String? catalogError;
  final Map<String, HeroItem> _favorites = {};
  final Set<String> _saving = {};
  bool loadingFavorites = true;
  String? favoritesError;
  bool _disposed = false;

  Iterable<HeroItem> get favorites => _favorites.values;

  bool isFavorite(String id) => _favorites.containsKey(id);
  bool isSaving(String id) => loadingFavorites || _saving.contains(id);

  Future<void> loadCatalog() async {
    if (loadingCatalog) return;
    loadingCatalog = true;
    catalogError = null;
    _notify();
    try {
      catalog = await repository.catalog();
    } catch (error) {
      catalog = const [];
      catalogError = 'No se pudo cargar el catálogo: $error';
    } finally {
      loadingCatalog = false;
      _notify();
    }
  }

  Future<void> loadFavorites() async {
    loadingFavorites = true;
    favoritesError = null;
    _notify();
    try {
      final rows = await repository.favorites();
      _favorites
        ..clear()
        ..addEntries(rows.map((hero) => MapEntry(hero.id, hero)));
    } catch (error) {
      favoritesError = 'No se pudo leer SQLite: $error';
    } finally {
      loadingFavorites = false;
      _notify();
    }
  }

  Future<void> setFavorite(HeroItem hero, bool selected) async {
    if (isSaving(hero.id)) return;
    _saving.add(hero.id);
    _notify();
    try {
      if (selected) {
        await repository.saveFavorite(hero);
        _favorites[hero.id] = hero;
      } else {
        await repository.deleteFavorite(hero.id);
        _favorites.remove(hero.id);
      }
    } finally {
      _saving.remove(hero.id);
      _notify();
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
