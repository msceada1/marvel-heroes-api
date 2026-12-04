class HeroItem {
  const HeroItem(this.id, this.name, this.power, this.intelligence, this.description,
      {this.imageUrl, this.team});

  final String id;
  final String name;
  final int? power;
  final int? intelligence;
  final String description;
  final String? imageUrl;
  final String? team;

  factory HeroItem.fromJson(Map<String, dynamic> json) {
    final id = json['hero_id'];
    final name = json['nombre'];
    final imageUrl = json['imagen_url'];
    final team = json['team'];
    final description = json['extra_info'];
    final stats = json['estadisticas'];
    final uri = imageUrl is String ? Uri.tryParse(imageUrl) : null;
    if (id is! String || id.isEmpty || name is! String || name.isEmpty ||
        imageUrl is! String || uri == null || uri.scheme != 'https' ||
        uri.host.isEmpty || team is! String || description is! String ||
        stats is! Map<String, dynamic>) {
      throw const FormatException('Ficha de héroe incompleta');
    }
    final power = stats['poder'];
    final intelligence = stats['inteligencia'];
    return HeroItem(id, name, power is int ? power : null,
        intelligence is int ? intelligence : null, description,
        imageUrl: imageUrl, team: team);
  }
}
