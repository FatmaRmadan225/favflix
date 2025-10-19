



part of 'film_details_cubit.dart';
sealed class MovieDetailsState extends Equatable {
  const MovieDetailsState();

  @override
  List<Object?> get props => [];
}

final class MovieDetailsInitial extends MovieDetailsState {}

final class MovieDetailsLoading extends MovieDetailsState {}

final class MovieDetailsSuccess extends MovieDetailsState {
  final MovieDetails movie;

  const MovieDetailsSuccess(this.movie);

  @override
  List<Object?> get props => [movie];
}

final class MovieDetailsFailure extends MovieDetailsState {
  final String error;

  const MovieDetailsFailure(this.error);

  @override
  List<Object?> get props => [error];
}
