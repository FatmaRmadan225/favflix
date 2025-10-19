import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:learn_football/features/home/data/models/film_types/movie_respons.dart';

class FilmTypesService {
  final String _baseUrl = 'https://api.themoviedb.org/3/discover/movie';
  final String _apiKey = '5093b1b54b31698aff83682d27787e03';

  Future<MovieResponse> getFilmsByGenre(int genreId) async {
    final Uri url = Uri.parse('$_baseUrl?api_key=$_apiKey&with_genres=$genreId');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return MovieResponse.fromJson(data);
      } else {
        // Handle server error response
        throw Exception('Failed to fetch data: ${response.statusCode}');
      }
    } catch (e) {
      // Handle network, parsing or other errors
      throw Exception('An error occurred while fetching data: $e');
    }
  }
}
