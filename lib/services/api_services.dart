import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../models/movie_detail_model.dart';
import '../models/movie_models.dart';
import '../ui/utils/constants.dart';

class APIServices {
  /// Obtiene la lista de películas descubiertas en TMDB.
  Future<List<MovieModel>> getMovies() async {
    if (apiKey.isEmpty) {
      debugPrint(
        'Falta configurar TMDB_API_KEY. Ejecuta la app con --dart-define.',
      );
      return [];
    }

    try {
      final uri = Uri.parse(
        '$pathProduction/discover/movie?api_key=$apiKey&language=es-ES',
      );
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final results = data['results'] as List<dynamic>;
        return results
            .map((movie) => MovieModel.fromJson(movie))
            .toList();
      }

      debugPrint('TMDB respondió con el código ${response.statusCode}.');
    } catch (error) {
      debugPrint('Error en getMovies: $error');
    }

    return [];
  }

  /// Obtiene el detalle de una película por su ID de TMDB.
  Future<MovieDetailModel?> getMovieDetail(int movieId) async {
    if (apiKey.isEmpty) {
      debugPrint(
        'Falta configurar TMDB_API_KEY. Ejecuta la app con --dart-define.',
      );
      return null;
    }

    try {
      final uri = Uri.parse(
        '$pathProduction/movie/$movieId?api_key=$apiKey&language=es-ES',
      );
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        return MovieDetailModel.fromJson(data);
      }

      debugPrint(
        'TMDB respondió con el código ${response.statusCode} al consultar '
        'la película $movieId.',
      );
    } catch (error) {
      debugPrint('Error en getMovieDetail: $error');
    }

    return null;
  }
}
