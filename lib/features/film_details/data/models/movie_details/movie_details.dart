import 'package:equatable/equatable.dart';
import 'package:learn_football/features/film_details/data/models/movie_details/cridets.dart';
import 'package:learn_football/features/film_details/data/models/movie_details/gener.dart';

class MovieDetails extends Equatable {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final String? backdropPath;
  final String originalLanguage;
  final String releaseDate;
  final double voteAverage;
  final int voteCount;
  final int runtime;
  final List<Genre> genres;
  final Credits credits;

  /// ✅ المتغير الجديد
  final bool isFavorite;

  const MovieDetails({
    required this.id,
    required this.title,
    required this.overview,
    this.posterPath,
    this.backdropPath,
    required this.originalLanguage,
    required this.releaseDate,
    required this.voteAverage,
    required this.voteCount,
    required this.runtime,
    required this.genres,
    required this.credits,
    this.isFavorite = false, // ✅ القيمة الافتراضية false
  });

  factory MovieDetails.fromJson(Map<String, dynamic> json) {
    return MovieDetails(
      id: json['id'],
      title: json['title'] ?? '',
      overview: json['overview'] ?? '',
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
      originalLanguage: json['original_language'] ?? '',
      releaseDate: json['release_date'] ?? '',
      voteAverage: (json['vote_average'] ?? 0).toDouble(),
      voteCount: json['vote_count'] ?? 0,
      runtime: json['runtime'] ?? 0,
      genres: (json['genres'] as List).map((e) => Genre.fromJson(e)).toList(),
      credits: Credits.fromJson(json['credits']),
      // ⚠️ لاحظ: isFavorite مش من الـ API، هنغيره لاحقًا في التطبيق.
    );
  }

  /// 🪄 لو عايزة تعدلي isFavorite لاحقًا من غير ما تعدلي باقي الخصائص
  MovieDetails copyWith({bool? isFavorite}) {
    return MovieDetails(
      id: id,
      title: title,
      overview: overview,
      posterPath: posterPath,
      backdropPath: backdropPath,
      originalLanguage: originalLanguage,
      releaseDate: releaseDate,
      voteAverage: voteAverage,
      voteCount: voteCount,
      runtime: runtime,
      genres: genres,
      credits: credits,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        overview,
        posterPath,
        backdropPath,
        originalLanguage,
        releaseDate,
        voteAverage,
        voteCount,
        runtime,
        genres,
        credits,
        isFavorite, // ✅ أضفناه للمقارنة
      ];
}
