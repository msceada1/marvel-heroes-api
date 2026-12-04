import 'package:flutter/material.dart';
import '../model/hero_item.dart';

class HeroImage extends StatelessWidget {
  const HeroImage({super.key, required this.hero, required this.height});

  final HeroItem hero;
  final double height;

  @override
  Widget build(BuildContext context) {
    final source = hero.imageUrl;
    final placeholder = SizedBox(
      height: height,
      child: const Center(child: Icon(Icons.image_not_supported_outlined)),
    );
    if (source == null) return placeholder;
    if (source.startsWith('assets/')) {
      return Image.asset(source, height: height, fit: BoxFit.contain,
        semanticLabel: hero.name, errorBuilder: (_, _, _) => placeholder);
    }
    return Image.network(source, height: height, fit: BoxFit.contain,
      semanticLabel: hero.name, errorBuilder: (_, _, _) => placeholder);
  }
}
