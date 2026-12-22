import '../models/livre.dart';
import '../repository/livre_repository.dart';

class LivreController {
  final LivreRepository _repository;
  late final List<Livre> _livres;

  LivreController({LivreRepository? repository})
      : _repository = repository ?? LivreRepository() {
    _livres = _repository.chargerLivres();
  }

  List<Livre> get livres => List.unmodifiable(_livres);

  List<Livre> get favoris =>
      _livres.where((livre) => livre.estFavori).toList(growable: false);

  bool mettreAJourFavori(int id, bool estFavori) {
    for (final livre in _livres) {
      if (livre.id == id) {
        if (livre.estFavori == estFavori) {
          return false;
        }
        livre.estFavori = estFavori;
        return true;
      }
    }
    return false;
  }

  bool mettreAJourLu(int id, bool estLu) {
    for (final livre in _livres) {
      if (livre.id == id) {
        if (livre.estLu == estLu) {
          return false;
        }
        livre.estLu = estLu;
        return true;
      }
    }
    return false;
  }
}
