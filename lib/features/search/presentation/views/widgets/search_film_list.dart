import 'package:flutter/material.dart';
import 'package:learn_football/features/film_details/presentation/views/film_details_view.dart';
import 'package:learn_football/features/home/data/models/film_types/movie.dart';

class film_search_list extends StatelessWidget {
  const film_search_list({
    super.key,
    required this.movie,
  });

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        // 👇 لما يضغط على الفيلم — تروح لصفحة التفاصيل
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => FilmDetailsView(movieId: movie.id),
          ) as Route<Object?>,
        );
      },
      leading: movie.posterPath != null
          ? Image.network(
              'https://image.tmdb.org/t/p/w92${movie.posterPath}',
              width: 50,
              fit: BoxFit.cover,
            )
          : const Icon(Icons.movie),
      title: Text(
        movie.title ,
        style: const TextStyle(color: Colors.white),
      ),
      subtitle: Text(
        movie.releaseDate,
        style: const TextStyle(color: Colors.white70),
      ),
    );
  }
}

