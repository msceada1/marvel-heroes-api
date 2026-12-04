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

  // RETO UD3 A1: GET HTTPS, cabeceras, estado, lista JSON y HeroItem.fromJson.
  Future<List<HeroItem>> fetchCatalog() async {
    throw UnimplementedError('RETO UD3 A1: completar el catálogo HTTPS');
  }

  void close() => _client.close();
}
