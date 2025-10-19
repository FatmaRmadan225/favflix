import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_football/features/film_details/data/services/movie_details_services.dart';
import 'package:learn_football/features/film_details/presentation/manager/cubit/film_details_cubit.dart';
import 'package:learn_football/features/film_details/presentation/views/widgets/cast.dart';
import 'package:learn_football/features/film_details/presentation/views/widgets/film_info.dart';

class FilmDetailsView extends StatelessWidget {
  final int movieId;

  const FilmDetailsView({super.key, required this.movieId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MovieDetailsCubit(MovieDetailsService())..fetchMovieDetails(movieId),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: const Text('Movie Details'),
        ),
        body: BlocBuilder<MovieDetailsCubit, MovieDetailsState>(
          builder: (context, state) {
            if (state is MovieDetailsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is MovieDetailsSuccess) {
              final movie = state.movie;
              return FilmInfo(movie: movie,);
            } else if (state is MovieDetailsFailure) {
              return Center(child: Text('Error: ${state.error}', style: const TextStyle(color: Colors.white)));
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }
}
