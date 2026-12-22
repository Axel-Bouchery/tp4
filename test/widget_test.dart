import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tp_4/controllers/livre_controller.dart';
import 'package:tp_4/main.dart';
import 'package:tp_4/models/livre.dart';
import 'package:tp_4/repository/livre_repository.dart';

class _FakeLivreRepository extends LivreRepository {
  final List<Livre> _data;

  _FakeLivreRepository(this._data);

  @override
  List<Livre> chargerLivres() => _data;
}

void main() {
  group('LivreController - Tests unitaires', () {
    test('charge au moins 5 livres par défaut et aucun favori initial', () {
      final controller = LivreController();

      expect(controller.livres.length, greaterThanOrEqualTo(5));
      expect(controller.favoris, isEmpty);
    });

    test('ajoute et retire un livre des favoris correctement', () {
      final controller = LivreController();
      final premierId = controller.livres.first.id;

      final ajout = controller.mettreAJourFavori(premierId, true);
      expect(ajout, isTrue);
      expect(controller.favoris.length, 1);
      expect(controller.favoris.first.id, premierId);

      final memeStatut = controller.mettreAJourFavori(premierId, true);
      expect(memeStatut, isFalse);

      final retrait = controller.mettreAJourFavori(premierId, false);
      expect(retrait, isTrue);
      expect(controller.favoris, isEmpty);
    });

    test('marque un livre comme lu et non lu', () {
      final controller = LivreController();
      final premierId = controller.livres.first.id;

      expect(controller.mettreAJourLu(premierId, true), isTrue);
      expect(controller.livres.first.estLu, isTrue);
      expect(controller.mettreAJourLu(premierId, true), isFalse);
      expect(controller.mettreAJourLu(premierId, false), isTrue);
      expect(controller.livres.first.estLu, isFalse);
      expect(controller.mettreAJourLu(9999, true), isFalse);
    });

    test('renvoie false pour un identifiant inexistant', () {
      final controller = LivreController();

      expect(controller.mettreAJourFavori(9999, true), isFalse);
      expect(controller.favoris, isEmpty);
    });

    test('gère un dépôt vide sans erreur', () {
      final controller = LivreController(repository: _FakeLivreRepository([]));

      expect(controller.livres, isEmpty);
      expect(controller.favoris, isEmpty);
      expect(controller.mettreAJourFavori(1, true), isFalse);
    });
  });

  group('TP 4 - Tests de widgets et navigation', () {
    testWidgets('affiche la liste, ouvre le détail, gère Hero et favoris',
        (WidgetTester tester) async {
      await tester.pumpWidget(const BibliothequeApp());

      expect(find.text('Ma bibliothèque'), findsOneWidget);
      expect(find.text('Le Petit Prince'), findsOneWidget);
      expect(find.text('1984'), findsOneWidget);
      expect(find.byType(Hero), findsWidgets);

      // Ouvre le détail du premier livre
      await tester.tap(find.text('Le Petit Prince'));
      await tester.pumpAndSettle();

      // Vérifie les informations complètes sur l'écran de détail
      expect(find.text('Antoine de Saint-Exupéry'), findsOneWidget);
      expect(find.text('Conte'), findsOneWidget);
      expect(find.text('1943'), findsOneWidget);
      expect(find.text('104 pages (Gallimard, Folio n° 3200)'), findsOneWidget);
      expect(find.text('Ajouter aux favoris'), findsOneWidget);

      // Ajoute aux favoris -> ferme l'écran et renvoie true
      final boutonAjouter = find.text('Ajouter aux favoris');
      await tester.ensureVisible(boutonAjouter);
      await tester.pumpAndSettle();
      await tester.tap(boutonAjouter);
      await tester.pumpAndSettle();

      expect(find.text('Ma bibliothèque'), findsOneWidget);
      expect(find.text('Le Petit Prince ajouté aux favoris'), findsOneWidget);
      expect(find.byIcon(Icons.favorite), findsAtLeastNWidgets(1));

      // Passe sur l'onglet Favoris (bonus NavigationBar)
      await tester.tap(find.text('Favoris'));
      await tester.pumpAndSettle();

      expect(find.text('Mes favoris'), findsOneWidget);
      expect(find.text('Le Petit Prince'), findsOneWidget);
      expect(find.text('1984'), findsNothing);

      // Ouvre le détail depuis Favoris et retire des favoris
      await tester.tap(find.text('Le Petit Prince'));
      await tester.pumpAndSettle();

      final boutonRetirer = find.text('Retirer des favoris');
      expect(boutonRetirer, findsOneWidget);
      await tester.ensureVisible(boutonRetirer);
      await tester.pumpAndSettle();
      await tester.tap(boutonRetirer);
      await tester.pumpAndSettle();

      expect(find.text('Le Petit Prince retiré des favoris'), findsOneWidget);
      expect(
        find.text('Aucun livre en favori pour le moment.'),
        findsOneWidget,
      );
    });
  });
}
