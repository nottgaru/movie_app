import 'package:flutter/material.dart';

import 'package:practica12/models/movie_models.dart';
import 'package:practica12/services/api_services.dart';
import 'package:practica12/ui/utils/constants.dart';
import 'package:practica12/ui/widgets/item_movie_list_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final APIServices _apiServices = APIServices();

  List<MovieModel> _movies = [];
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadMovies();
  }

  Future<void> _loadMovies() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    final movies = await _apiServices.getMovies();

    if (!mounted) return;

    setState(() {
      _movies = movies;
      _isLoading = false;
      _hasError = movies.isEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff161823),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Películas populares',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _hasError
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.wifi_off,
                          color: Colors.white70,
                          size: 42,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'No se pudieron cargar las películas.',
                          style: TextStyle(color: Colors.white),
                          textAlign: TextAlign.center,
                        ),
                        if (apiKey.isEmpty) ...[
                          const SizedBox(height: 8),
                          const Text(
                            'Configura tu clave de TMDB para continuar.',
                            style: TextStyle(color: Colors.white70),
                            textAlign: TextAlign.center,
                          ),
                        ],
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: _loadMovies,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Reintentar'),
                        ),
                      ],
                    ),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadMovies,
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 14,
                    ),
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: _movies.length,
                    itemBuilder: (context, index) {
                      return ItemMovieListWidget(
                        movieModel: _movies[index],
                      );
                    },
                  ),
                ),
    );
  }
}
