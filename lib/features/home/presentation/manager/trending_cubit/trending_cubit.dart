import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:learn_football/features/home/data/models/film_types/movie_respons.dart';
import 'package:learn_football/features/home/data/services/trending_services.dart';

part 'trending_state.dart';

class TrendingCubit extends Cubit<TrendingState> {
  final TrendingService _trendingService;

  TrendingCubit(this._trendingService) : super(TrendingInitial());

  Future<void> getTrending() async {
    emit(TrendingLoading());
    try {
      final response = await _trendingService.getTrendingMovies();
      emit(TrendingSuccess(response));
    } catch (e) {
      emit(TrendingFailure(e.toString()));
    }
  }
}
