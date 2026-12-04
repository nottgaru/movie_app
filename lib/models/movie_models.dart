import 'dart:convert';

MovieModel movieModelFromJson(String str) =>
    MovieModel.fromJson(json.decode(str));

String movieModelToJson(MovieModel data) =>
    json.encode(data.toJson());

class MovieModel {
  MovieModel({
    required this.id,
    required this.title,
    required this.posterPath,
  });

  int id;
  String title;
  String posterPath;

  factory MovieModel.fromJson(Map<String, dynamic> json) => MovieModel(
    id: json["id"],
    title: json["title"] ?? '',
    posterPath: json["poster_path"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "poster_path": posterPath,
  };
}

