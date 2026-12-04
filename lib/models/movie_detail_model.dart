import 'dart:convert';

MovieDetailModel movieDetailModelFromJson(String str) =>
    MovieDetailModel.fromJson(json.decode(str));

String movieDetailModelToJson(MovieDetailModel data) =>
    json.encode(data.toJson());

class MovieDetailModel {
  MovieDetailModel({
    required this.backdropPath,
    required this.posterPath,
    required this.title,
    required this.overview,
    required this.voteAverage,
    required this.releaseDate,
  });

  String backdropPath;
  String posterPath;
  String title;
  String overview;
  double voteAverage;
  String releaseDate;

  factory MovieDetailModel.fromJson(Map<String, dynamic> json) =>
      MovieDetailModel(
        backdropPath: json["backdrop_path"] ?? '',
        posterPath: json["poster_path"] ?? '',
        title: json["title"] ?? '',
        overview: json["overview"] ?? '',
        voteAverage: (json["vote_average"] ?? 0).toDouble(),
        releaseDate: json["release_date"] ?? '',
      );

  Map<String, dynamic> toJson() => {
    "backdrop_path": backdropPath,
    "poster_path": posterPath,
    "title": title,
    "overview": overview,
    "vote_average": voteAverage,
    "release_date": releaseDate,
  };
}