import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:learn_football/features/home/data/models/film_types/movie_respons.dart';

class TrendingService {
  final String _baseUrl = 'https://api.themoviedb.org/3/trending/movie/day';
  final String _apiKey = '5093b1b54b31698aff83682d27787e03';

  Future<MovieResponse> getTrendingMovies() async {
    final Uri url = Uri.parse('$_baseUrl?api_key=$_apiKey');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return MovieResponse.fromJson(data);
    } else {
      throw Exception('Failed to fetch trending movies');
    }
  }
}
