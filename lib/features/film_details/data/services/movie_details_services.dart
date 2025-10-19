import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:learn_football/features/film_details/data/models/movie_details/movie_details.dart';

class MovieDetailsService {
  final String _baseUrl = 'https://api.themoviedb.org/3/movie';
  final String _apiKey = '5093b1b54b31698aff83682d27787e03';

  Future<MovieDetails> getMovieDetails(int movieId) async {
    final url = Uri.parse('$_baseUrl/$movieId?api_key=$_apiKey&append_to_response=credits');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        return MovieDetails.fromJson(jsonData);
      } else {
        throw Exception('Failed to load movie details: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching movie details: $e');
    }
  }
}
