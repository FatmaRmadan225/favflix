import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:learn_football/features/film_details/data/models/movie_details/movie_details.dart';
import 'package:learn_football/features/film_details/data/services/movie_details_services.dart';

part 'film_details_state.dart';

class MovieDetailsCubit extends Cubit<MovieDetailsState> {
  final MovieDetailsService _service;

  MovieDetailsCubit(this._service) : super(MovieDetailsInitial());

  Future<void> fetchMovieDetails(int movieId) async {
    emit(MovieDetailsLoading());
    try {
      final movie = await _service.getMovieDetails(movieId);
      emit(MovieDetailsSuccess(movie));
    } catch (e) {
      emit(MovieDetailsFailure(e.toString()));
    }
  }
}
