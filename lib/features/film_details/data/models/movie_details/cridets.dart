import 'package:equatable/equatable.dart';
import 'package:learn_football/features/film_details/data/models/movie_details/cast.dart';
import 'package:learn_football/features/film_details/data/models/movie_details/crew.dart';

class Credits extends Equatable {
  final List<Cast> cast;
  final List<Crew> crew;

  const Credits({required this.cast, required this.crew});

  factory Credits.fromJson(Map<String, dynamic> json) {
    return Credits(
      cast: (json['cast'] as List)
          .map((e) => Cast.fromJson(e))
          .toList(),
      crew: (json['crew'] as List)
          .map((e) => Crew.fromJson(e))
          .toList(),
    );
  }

  @override
  List<Object?> get props => [cast, crew];
}
