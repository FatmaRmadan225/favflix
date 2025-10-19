// search_state.dart
part of 'search_cubit.dart';

abstract class SearchState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SearchInitial extends SearchState {}
class SearchLoading extends SearchState {}
class SearchSuccess extends SearchState {
  final List<Movie> movies;
  SearchSuccess(this.movies);
}
class SearchFailure extends SearchState {
  final String error;
  SearchFailure(this.error);
}
