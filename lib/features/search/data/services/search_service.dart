import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:learn_football/features/home/data/models/film_types/movie.dart';

class SearchService {
  final String _apiKey = '5093b1b54b31698aff83682d27787e03';
  final String _baseUrl = 'https://api.themoviedb.org/3/search/movie';

  Future<List<Movie>> searchMovies(String query) async {
    final url = Uri.parse('$_baseUrl?api_key=$_apiKey&query=$query');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      final results = jsonData['results'] as List;
      return results.map((e) => Movie.fromJson(e)).toList();
    } else {
      throw Exception('Failed to search movies');
    }
  }
}
