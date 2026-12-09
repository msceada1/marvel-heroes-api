import 'dart:convert';

import 'package:http/http.dart' as http;
import '../model/hero_item.dart';

class HeroApiService {
  HeroApiService({http.Client? client, String? projectUrl, String? publishableKey})
      : _client = client ?? http.Client(),
        projectUrl = projectUrl ?? const String.fromEnvironment('SUPABASE_URL'),
        publishableKey = publishableKey ??
            const String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');

  final http.Client _client;
  final String projectUrl;
  final String publishableKey;

  /// Columnas de `hero_extras` que necesita [HeroItem.fromJson].
  static const _fields = 'hero_id,nombre,imagen_url,team,extra_info,estadisticas';

  // RETO UD3 A1: GET HTTPS, cabeceras, estado, lista JSON y HeroItem.fromJson.
  Future<List<HeroItem>> fetchCatalog() async {
    if (projectUrl.isEmpty || publishableKey.isEmpty) {
      throw StateError('Falta la configuración de la API: ejecuta con '
          '--dart-define-from-file=config/conexion_api_UD3.json');
    }

    final uri = Uri.parse('$projectUrl/rest/v1/hero_extras').replace(
      queryParameters: {'select': _fields, 'order': 'nombre.asc'},
    );
    if (uri.scheme != 'https') {
      throw StateError('La API debe usar HTTPS: $uri');
    }

    final response = await _client.get(uri, headers: {
      'apikey': publishableKey,
      'Authorization': 'Bearer $publishableKey',
      'Accept': 'application/json',
    }).timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw http.ClientException(
          'HTTP ${response.statusCode} al leer el catálogo', uri);
    }

    // bodyBytes + utf8: response.body usaría latin1 si falta el charset
    // y estropearía tildes y eñes («Capitán América», «Viuda Negra»...).
    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! List) {
      throw const FormatException('Se esperaba una lista JSON de héroes');
    }
    return decoded
        .map((row) => HeroItem.fromJson(row as Map<String, dynamic>))
        .toList();
  }

  void close() => _client.close();
}
