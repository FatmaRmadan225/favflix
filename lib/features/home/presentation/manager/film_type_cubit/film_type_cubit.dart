import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:learn_football/features/home/data/services/film_types_service.dart';
import 'package:equatable/equatable.dart';
import 'package:learn_football/features/home/data/models/film_types/movie_respons.dart';

part 'film_type_cubit_state.dart';

class FilmTypeCubit extends Cubit<FilmTypeCubitState> {
  final FilmTypesService _filmTypesService;

  FilmTypeCubit(this._filmTypesService) : super(FilmTypeInitial());

  Future<void> getFilmsByGenre(int genreId) async {
    emit(FilmTypeLoading());
    try {
      final MovieResponse response = await _filmTypesService.getFilmsByGenre(genreId);
      emit(FilmTypeSuccess(response));
    } catch (e) {
      emit(FilmTypeFailure(e.toString()));
    }
  }
}
