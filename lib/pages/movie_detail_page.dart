import 'package:flutter/material.dart';

import 'package:practica12/models/movie_detail_model.dart';
import 'package:practica12/services/api_services.dart';
import 'package:practica12/services/user_rating_service.dart';
import 'package:practica12/ui/widgets/movie_rating_widget.dart';
import 'package:practica12/ui/widgets/title_description_widget.dart';

class MovieDetailPage extends StatefulWidget {
  final int movieId;

  const MovieDetailPage({super.key, required this.movieId});

  @override
  State<MovieDetailPage> createState() => _MovieDetailPageState();
}

class _MovieDetailPageState extends State<MovieDetailPage> {
  final APIServices _apiServices = APIServices();
  final UserRatingService _userRatingService = UserRatingService();

  MovieDetailModel? _movieDetail;
  bool _isLoading = true;
  bool _isLoadingRating = true;
  bool _isSavingRating = false;
  int _userRating = 0;

  @override
  void initState() {
    super.initState();
    _loadDetail();
    _loadUserRating();
  }

  Future<void> _loadDetail() async {
    final detail = await _apiServices.getMovieDetail(widget.movieId);

    if (!mounted) return;

    setState(() {
      _movieDetail = detail;
      _isLoading = false;
    });
  }

  Future<void> _loadUserRating() async {
    try {
      final savedRating =
          await _userRatingService.getRating(widget.movieId);

      if (!mounted) return;

      setState(() {
        _userRating = savedRating;
        _isLoadingRating = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _isLoadingRating = false;
      });
      _showMessage('No se pudo cargar tu valoración guardada.');
    }
  }

  Future<void> _saveUserRating(int rating) async {
    setState(() {
      _isSavingRating = true;
    });

    try {
      await _userRatingService.saveRating(widget.movieId, rating);

      if (!mounted) return;

      setState(() {
        _userRating = rating;
      });
      _showMessage('Tu valoración se guardó correctamente.');
    } catch (_) {
      if (!mounted) return;
      _showMessage('No se pudo guardar tu valoración. Inténtalo de nuevo.');
    } finally {
      if (mounted) {
        setState(() {
          _isSavingRating = false;
        });
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final title = _movieDetail?.title ?? 'Detalle';
    final posterPath = _movieDetail?.posterPath ?? '';
    final backdropPath = _movieDetail?.backdropPath ?? '';

    return Scaffold(
      backgroundColor: const Color(0xff161823),
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _movieDetail == null
              ? const Center(
                  child: Text(
                    'No se pudo cargar el detalle de la película.',
                    style: TextStyle(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeaderImage(
                        backdropPath: backdropPath,
                        posterPath: posterPath,
                        title: title,
                      ),
                      const SizedBox(height: 16),
                      TitleDescriptionWidget(
                        title: 'Sinopsis',
                        description: _movieDetail!.overview.isEmpty
                            ? 'No hay una sinopsis disponible.'
                            : _movieDetail!.overview,
                      ),
                      const SizedBox(height: 12),
                      TitleDescriptionWidget(
                        title: 'Calificación de TMDB',
                        description:
                            '${_movieDetail!.voteAverage.toStringAsFixed(1)} / 10',
                      ),
                      const SizedBox(height: 12),
                      MovieRatingWidget(
                        rating: _userRating,
                        isLoading: _isLoadingRating,
                        isSaving: _isSavingRating,
                        onRatingChanged: _saveUserRating,
                      ),
                      const SizedBox(height: 12),
                      TitleDescriptionWidget(
                        title: 'Fecha de estreno',
                        description: _movieDetail!.releaseDate.isEmpty
                            ? 'No disponible'
                            : _movieDetail!.releaseDate,
                      ),
                    ],
                  ),
                ),
    );
  }
}

class _HeaderImage extends StatelessWidget {
  final String backdropPath;
  final String posterPath;
  final String title;

  const _HeaderImage({
    required this.backdropPath,
    required this.posterPath,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (backdropPath.isNotEmpty)
            Image.network(
              'https://image.tmdb.org/t/p/w780$backdropPath',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _imageFallback(),
            )
          else if (posterPath.isNotEmpty)
            Image.network(
              'https://image.tmdb.org/t/p/w500$posterPath',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _imageFallback(),
            )
          else
            _imageFallback(),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.center,
                  colors: [
                    Colors.black.withOpacity(0.6),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 16,
            bottom: 12,
            right: 16,
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _imageFallback() {
    return Container(
      color: const Color(0xff1E1F2E),
      alignment: Alignment.center,
      child: const Icon(Icons.movie, color: Colors.grey, size: 48),
    );
  }
}
