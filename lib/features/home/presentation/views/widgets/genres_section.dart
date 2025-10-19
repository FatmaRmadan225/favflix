import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_football/features/home/data/services/film_types_service.dart';
import 'package:learn_football/features/home/presentation/manager/film_type_cubit/film_type_cubit.dart';
import 'package:learn_football/features/film_details/presentation/views/film_details_view.dart';

class GenreSection extends StatelessWidget {
  final int genreId;
  final String genreName;

  const GenreSection({
    super.key,
    required this.genreId,
    required this.genreName,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          FilmTypeCubit(FilmTypesService())..getFilmsByGenre(genreId),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Text(
              genreName,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          SizedBox(
            height: 240,
            child: BlocBuilder<FilmTypeCubit, FilmTypeCubitState>(
              builder: (context, state) {
                if (state is FilmTypeLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is FilmTypeSuccess) {
                  final movies = state.movieResponse.results;
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: movies.length,
                    itemBuilder: (context, index) {
                      final movie = movies[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    FilmDetailsView(movieId: movie.id),
                              ),
                            );
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  'https://image.tmdb.org/t/p/w500${movie.posterPath}',
                                  width: 120,
                                  height: 180,
                                  fit: BoxFit.cover,
                                  loadingBuilder:
                                      (context, child, loadingProgress) {
                                    if (loadingProgress == null) return child;
                                    return Container(
                                      width: 120,
                                      height: 180,
                                      color: Colors.grey[300],
                                      child: const Center(
                                        child: CircularProgressIndicator(
                                            strokeWidth: 2),
                                      ),
                                    );
                                  },
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      width: 120,
                                      height: 180,
                                      color: Colors.grey,
                                      child: const Icon(Icons.broken_image,
                                          size: 40),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: 5),
                              SizedBox(
                                width: 120,
                                child: Text(
                                  movie.title ?? '',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                } else if (state is FilmTypeFailure) {
                  return Center(child: Text('Error: ${state.error}'));
                } else {
                  return const SizedBox();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
