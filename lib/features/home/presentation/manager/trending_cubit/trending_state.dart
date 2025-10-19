part of 'trending_cubit.dart';


sealed class TrendingState extends Equatable {
  const TrendingState();

  @override
  List<Object?> get props => [];
}

final class TrendingInitial extends TrendingState {}

final class TrendingLoading extends TrendingState {}

final class TrendingSuccess extends TrendingState {
  final MovieResponse movieResponse;
  const TrendingSuccess(this.movieResponse);

  @override
  List<Object?> get props => [movieResponse];
}

final class TrendingFailure extends TrendingState {
  final String error;
  const TrendingFailure(this.error);

  @override
  List<Object?> get props => [error];
}
