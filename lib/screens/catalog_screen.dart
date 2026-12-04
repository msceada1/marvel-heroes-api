import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../model/hero_item.dart';
import '../state/heroes_controller.dart';
import '../state/motion_picker.dart';
import '../widgets/hero_card.dart';
import 'detail_screen.dart';
import 'peer_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key, required this.controller});
  final HeroesController controller;

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final MotionPicker motion = MotionPicker();
  String query = '';
  int destination = 0;
  String sensorMessage = 'Sensor pendiente de activar';
  bool sensorActive = false;

  HeroesController get controller => widget.controller;

  @override
  void dispose() {
    motion.stop();
    super.dispose();
  }

  void startSensor() {
    if (sensorActive || controller.catalog.isEmpty) return;
    setState(() {
      sensorActive = true;
      sensorMessage = 'Agita el móvil para elegir un héroe';
    });
    try {
      motion.start(
        () => controller.catalog,
        (hero) {
          if (mounted) setState(() => sensorMessage = 'Elegido al agitar: ${hero.name}');
        },
        showSensorError,
      );
    } catch (error) {
      showSensorError(error);
    }
  }

  void showSensorError(Object error) {
    if (!mounted) return;
    setState(() {
      sensorActive = false;
      sensorMessage = 'Sensor no disponible: $error';
    });
  }

  Future<void> changeFavorite(HeroItem hero) async {
    if (controller.isSaving(hero.id)) return;
    final t = AppLocalizations.of(context)!;
    final favorite = controller.isFavorite(hero.id);
    if (favorite) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(t.confirmTitle),
          content: Text(t.confirmMessage),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: Text(t.cancel)),
            FilledButton(key: const ValueKey('confirm-remove'),
              onPressed: () => Navigator.pop(context, true), child: Text(t.remove)),
          ],
        ),
      );
      if (!mounted || confirmed != true) return;
    }
    try {
      await controller.setFavorite(hero, !favorite);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se pudo guardar en SQLite: $error')),
        );
      }
    }
  }

  Future<void> open(HeroItem hero) async {
    // Desde Favoritos, abre el detalle completo si el catálogo ya recibió esa fila.
    final record = controller.catalog.where((item) => item.id == hero.id).firstOrNull;
    final changed = await Navigator.push<bool>(context, MaterialPageRoute(
      builder: (_) => DetailScreen(hero: record ?? hero, controller: controller),
    ));
    if (mounted && changed == true) await changeFavorite(hero);
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: controller,
    builder: (context, _) {
      final t = AppLocalizations.of(context)!;
      final inFavorites = destination == 1;
      final source = inFavorites ? controller.favorites : controller.catalog;
      final term = query.trim().toLowerCase();
      final shown = source.where((hero) => hero.name.toLowerCase().contains(term)).toList();
      final loading = inFavorites ? controller.loadingFavorites : controller.loadingCatalog;
      final error = inFavorites ? controller.favoritesError : controller.catalogError;
      return Scaffold(
        appBar: AppBar(title: const Text('MarvelHeroes'), actions: [
          IconButton(tooltip: 'Activar sensor',
            onPressed: controller.catalog.isEmpty ? null : startSensor, icon: const Icon(Icons.sensors)),
          IconButton(tooltip: 'Intercambio Wi-Fi',
            onPressed: () => Navigator.push(context, MaterialPageRoute<void>(
              builder: (_) => PeerScreen(catalog: controller.catalog),
            )),
            icon: const Icon(Icons.wifi)),
        ]),
        body: SafeArea(child: Column(children: [
          Padding(padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(sensorMessage, key: const ValueKey('sensor-status'))),
          Padding(padding: const EdgeInsets.all(12), child: TextField(
            key: const ValueKey('search'),
            decoration: InputDecoration(labelText: t.search,
              prefixIcon: const Icon(Icons.search), border: const OutlineInputBorder()),
            onChanged: (value) => setState(() => query = value),
          )),
          if (loading) const LinearProgressIndicator(),
          if (error != null)
            Expanded(child: Center(child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(padding: const EdgeInsets.all(12), child: Text(error, textAlign: TextAlign.center)),
                TextButton(onPressed: inFavorites ? controller.loadFavorites : controller.loadCatalog,
                  child: const Text('Reintentar')),
              ],
            )))
          else if (!loading && shown.isEmpty)
            Expanded(child: Center(child: Padding(padding: const EdgeInsets.all(24),
              child: Text(source.isNotEmpty ? t.noResults : inFavorites ? t.noFavorites : 'El catálogo está vacío.'),
            )))
          else
            Expanded(child: LayoutBuilder(builder: (context, constraints) {
              final columns = constraints.maxWidth >= 600 ? 2 : 1;
              return GridView.builder(
                key: const ValueKey('catalog-scroll'),
                padding: const EdgeInsets.all(8),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns, mainAxisExtent: 330, crossAxisSpacing: 8, mainAxisSpacing: 8,
                ),
                itemCount: shown.length,
                itemBuilder: (context, index) {
                  final hero = shown[index];
                  return HeroCard(
                    hero: hero,
                    favorite: controller.isFavorite(hero.id),
                    onOpen: () => open(hero),
                    onFavorite: controller.isSaving(hero.id) ? null : () => changeFavorite(hero),
                  );
                },
              );
            })),
        ])),
        bottomNavigationBar: NavigationBar(selectedIndex: destination,
          onDestinationSelected: (value) => setState(() => destination = value),
          destinations: [
            NavigationDestination(icon: const Icon(Icons.grid_view), label: t.catalog),
            NavigationDestination(icon: const Icon(Icons.favorite), label: t.favorites),
          ],
        ),
      );
    },
  );
}
