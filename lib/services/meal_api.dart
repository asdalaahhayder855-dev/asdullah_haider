import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal.dart';

/// Talks to TheMealDB search API.
class MealApi {
  Future<List<Meal>> search(String query) async {
    final uri = Uri.https(
        'www.themealdb.com', '/api/json/v1/1/search.php', {'s': query});
    final response = await http.get(uri).timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) {
      throw Exception('HTTP ${response.statusCode}');
    }
    final data =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    // "meals" is null when nothing matches.
    return (data['meals'] as List<dynamic>? ?? [])
        .map((e) => Meal.fromApi(e as Map<String, dynamic>))
        .toList();
  }
}
