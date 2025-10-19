import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_football/features/favourite/presentation/manager/favourite_cubit/favourite_cubit.dart';
import 'package:learn_football/features/favourite/presentation/manager/favourite_cubit/favourite_states.dart';
import 'package:learn_football/features/film_details/data/models/movie_details/movie_details.dart';
import 'package:learn_football/features/film_details/presentation/views/widgets/cast.dart';
import 'package:learn_football/features/film_details/presentation/views/widgets/favorite.dart';

class FilmInfo extends StatelessWidget {
  final MovieDetails movie;
  const FilmInfo({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FavoriteCubit(),
      child: BlocBuilder<FavoriteCubit,FavoriteState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              /// صورة الفيلم
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  'https://image.tmdb.org/t/p/w500${movie.backdropPath}',
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      movie.title,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Favorite(movie: movie),
                ],
              ),

              const SizedBox(height: 8),
              CastSection(cast: movie.credits.cast),

              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 24),
                  const SizedBox(width: 4),
                  Text(
                    movie.voteAverage.toStringAsFixed(1),
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '(${movie.voteCount} reviews)',
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Text(
                movie.overview,
                style: const TextStyle(fontSize: 16, color: Colors.white70),
              ),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InfoRow(label: 'Release Date', value: movie.releaseDate),
                    InfoRow(label: 'Runtime', value: '${movie.runtime} min'),
                    InfoRow(
                      label: 'Original Language',
                      value: movie.originalLanguage.toUpperCase(),
                    ),
                    InfoRow(
                      label: 'Genres',
                      value: movie.genres.isNotEmpty
                          ? movie.genres.map((g) => g.name).join(', ')
                          : 'N/A',
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const InfoRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$label:',
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white70,
              fontWeight: FontWeight.w500,
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
