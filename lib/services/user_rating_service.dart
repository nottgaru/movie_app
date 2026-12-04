import 'package:shared_preferences/shared_preferences.dart';

/// Guarda las valoraciones personales del usuario en el dispositivo.
///
/// Cada película utiliza una clave distinta basada en su ID de TMDB.
class UserRatingService {
  UserRatingService({SharedPreferencesAsync? preferences})
      : _preferences = preferences ?? SharedPreferencesAsync();

  final SharedPreferencesAsync _preferences;

  String _keyFor(int movieId) => 'movie_rating_$movieId';

  /// Devuelve una valoración entre 1 y 5, o 0 si todavía no existe.
  Future<int> getRating(int movieId) async {
    final rating = await _preferences.getInt(_keyFor(movieId));
    if (rating == null || rating < 1 || rating > 5) {
      return 0;
    }
    return rating;
  }

  /// Guarda una valoración personal entre 1 y 5.
  Future<void> saveRating(int movieId, int rating) async {
    if (rating < 1 || rating > 5) {
      throw ArgumentError.value(
        rating,
        'rating',
        'La valoración debe estar entre 1 y 5 estrellas.',
      );
    }

    await _preferences.setInt(_keyFor(movieId), rating);
  }
}
