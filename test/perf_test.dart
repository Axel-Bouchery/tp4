import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tp_4/controllers/livre_controller.dart';
import 'package:tp_4/models/livre.dart';
import 'package:tp_4/repository/livre_repository.dart';

class _LargeLivreRepository extends LivreRepository {
  final int count;

  _LargeLivreRepository(this.count);

  @override
  List<Livre> chargerLivres() {
    return List.generate(
      count,
      (i) => Livre(
        id: i + 1,
        titre: 'Livre $i',
        auteur: 'Auteur $i',
        annee: 1900 + (i % 120),
        pages: 100 + (i % 500),
        edition: 'Édition test',
        genre: 'Roman',
        resume: 'Résumé de test pour le livre numéro $i.',
        couleur: Colors.teal,
        estFavori: i.isEven,
      ),
    );
  }
}

void main() {
  test('Benchmark LivreController sur 1000 livres (100 itérations)', () {
    final controller = LivreController(
      repository: _LargeLivreRepository(1000),
    );

    const iterations = 100;
    final tempsFiltreUs = <int>[];
    final tempsMajUs = <int>[];

    for (var i = 0; i < iterations; i++) {
      final swFiltre = Stopwatch()..start();
      final favs = controller.favoris;
      swFiltre.stop();
      tempsFiltreUs.add(swFiltre.elapsedMicroseconds);
      expect(favs.length, greaterThanOrEqualTo(499));

      final cibleId = (i % 1000) + 1;
      final swMaj = Stopwatch()..start();
      controller.mettreAJourFavori(cibleId, i.isOdd);
      swMaj.stop();
      tempsMajUs.add(swMaj.elapsedMicroseconds);
    }

    double moyenneMs(List<int> valeurs) =>
        valeurs.reduce((a, b) => a + b) / valeurs.length / 1000.0;
    double minMs(List<int> valeurs) =>
        valeurs.reduce((a, b) => a < b ? a : b) / 1000.0;
    double maxMs(List<int> valeurs) =>
        valeurs.reduce((a, b) => a > b ? a : b) / 1000.0;

    // ignore: avoid_print
    print(
      'PERF favoris: min=${minMs(tempsFiltreUs).toStringAsFixed(4)}ms '
      'avg=${moyenneMs(tempsFiltreUs).toStringAsFixed(4)}ms '
      'max=${maxMs(tempsFiltreUs).toStringAsFixed(4)}ms',
    );
    // ignore: avoid_print
    print(
      'PERF mettreAJourFavori: min=${minMs(tempsMajUs).toStringAsFixed(4)}ms '
      'avg=${moyenneMs(tempsMajUs).toStringAsFixed(4)}ms '
      'max=${maxMs(tempsMajUs).toStringAsFixed(4)}ms',
    );

    expect(moyenneMs(tempsFiltreUs), lessThan(5.0));
    expect(moyenneMs(tempsMajUs), lessThan(5.0));
  });
}
