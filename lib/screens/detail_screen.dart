import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../model/hero_item.dart';
import '../state/heroes_controller.dart';
import '../widgets/hero_image.dart';
import '../widgets/hero_stats.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.hero, required this.controller});
  final HeroItem hero;
  final HeroesController controller;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: controller,
    builder: (context, _) {
      final t = AppLocalizations.of(context)!;
      final isFavorite = controller.isFavorite(hero.id);
      return Scaffold(
        appBar: AppBar(title: Text(hero.name)),
        body: SafeArea(child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            HeroImage(hero: hero, height: 230),
            const SizedBox(height: 16),
            if (hero.team case final team?) Text(team, key: const ValueKey('hero-team')),
            Text(
              hero.description.isEmpty
                  ? 'Ficha guardada. El detalle completo está disponible en el catálogo con conexión.'
                  : hero.description,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            HeroStats(power: hero.power, intelligence: hero.intelligence),
            FilledButton.icon(key: const ValueKey('detail-action'),
              onPressed: controller.isSaving(hero.id) ? null : () => Navigator.pop(context, true),
              icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
              label: Text(isFavorite ? t.removeFavorite : t.addFavorite)),
            TextButton(onPressed: () => Navigator.pop(context, false), child: Text(t.back)),
          ],
        )),
      );
    },
  );
}
