import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:learn_football/features/home/data/models/film_types/movie.dart';
import 'package:learn_football/features/search/data/services/search_service.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchService _service;
  SearchCubit(this._service) : super(SearchInitial());

  Future<void> search(String query) async {
    if (query.isEmpty) {
      emit(SearchInitial());
      return;
    }

    emit(SearchLoading());
    try {
      final movies = await _service.searchMovies(query);
      emit(SearchSuccess(movies));
    } catch (e) {
      emit(SearchFailure(e.toString()));
    }
  }
}
