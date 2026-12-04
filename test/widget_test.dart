import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practica12/ui/widgets/movie_rating_widget.dart';

void main() {
  testWidgets('muestra cinco estrellas para valorar una película',
      (WidgetTester tester) async {
    var selectedRating = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MovieRatingWidget(
            rating: 0,
            onRatingChanged: (rating) {
              selectedRating = rating;
            },
          ),
        ),
      ),
    );

    expect(find.byType(IconButton), findsNWidgets(5));
    expect(
      find.text('Todavía no has valorado esta película'),
      findsOneWidget,
    );

    await tester.tap(
      find.byKey(const ValueKey('movie-rating-star-4')),
    );

    expect(selectedRating, 4);
  });

  testWidgets('representa la valoración actual con estrellas llenas',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MovieRatingWidget(
            rating: 3,
            onRatingChanged: (_) {},
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.star), findsNWidgets(3));
    expect(find.byIcon(Icons.star_border), findsNWidgets(2));
    expect(find.text('Tu puntuación: 3 de 5 estrellas'), findsOneWidget);
  });
}
