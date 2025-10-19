part of 'film_type_cubit.dart';

sealed class FilmTypeCubitState extends Equatable {
  const FilmTypeCubitState();

  @override
  List<Object?> get props => [];
}

final class FilmTypeInitial extends FilmTypeCubitState {}

final class FilmTypeLoading extends FilmTypeCubitState {}

final class FilmTypeSuccess extends FilmTypeCubitState {
  final MovieResponse movieResponse;

  const FilmTypeSuccess(this.movieResponse);

  @override
  List<Object?> get props => [movieResponse];
}

final class FilmTypeFailure extends FilmTypeCubitState {
  final String error;

  const FilmTypeFailure(this.error);

  @override
  List<Object?> get props => [error];
}
