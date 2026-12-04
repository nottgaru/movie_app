import 'package:flutter/material.dart';

/// Selector de valoración personal de una película.
class MovieRatingWidget extends StatelessWidget {
  const MovieRatingWidget({
    super.key,
    required this.rating,
    required this.onRatingChanged,
    this.isLoading = false,
    this.isSaving = false,
  });

  /// Valor actual: 0 significa que todavía no se ha valorado.
  final int rating;
  final ValueChanged<int> onRatingChanged;
  final bool isLoading;
  final bool isSaving;

  @override
  Widget build(BuildContext context) {
    final isDisabled = isLoading || isSaving;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff1E1F2E),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Mi valoración',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              final starNumber = index + 1;
              final isSelected = starNumber <= rating;

              return IconButton(
                key: ValueKey('movie-rating-star-$starNumber'),
                tooltip: 'Valorar con $starNumber '
                    '${starNumber == 1 ? 'estrella' : 'estrellas'}',
                onPressed:
                    isDisabled ? null : () => onRatingChanged(starNumber),
                icon: Icon(
                  isSelected ? Icons.star : Icons.star_border,
                  color: const Color(0xffffc107),
                  size: 32,
                ),
              );
            }),
          ),
          Center(
            child: isLoading
                ? const Text(
                    'Cargando tu valoración...',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  )
                : isSaving
                    ? const Text(
                        'Guardando valoración...',
                        style:
                            TextStyle(color: Colors.white70, fontSize: 13),
                      )
                    : Text(
                        rating == 0
                            ? 'Todavía no has valorado esta película'
                            : 'Tu puntuación: $rating de 5 estrellas',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                        textAlign: TextAlign.center,
                      ),
          ),
          const SizedBox(height: 4),
          const Center(
            child: Text(
              'Esta valoración es personal y se guarda en tu dispositivo.',
              style: TextStyle(color: Colors.white54, fontSize: 11),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
