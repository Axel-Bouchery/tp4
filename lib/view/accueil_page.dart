import 'package:flutter/material.dart';
import '../controllers/livre_controller.dart';
import '../models/livre.dart';
import 'detail_livre_page.dart';

class AccueilPage extends StatefulWidget {
  final LivreController? controller;

  const AccueilPage({super.key, this.controller});

  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
  late final LivreController _controller;
  int _ongletIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? LivreController();
  }

  Future<void> _ouvrirDetail(Livre livre) async {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    final resultat = await Navigator.push<({bool estFavori, bool estLu})>(
      context,
      MaterialPageRoute(
        builder: (context) => DetailLivrePage(livre: livre),
      ),
    );

    if (!mounted || resultat == null) {
      return;
    }

    final favoriChange =
        _controller.mettreAJourFavori(livre.id, resultat.estFavori);
    final luChange = _controller.mettreAJourLu(livre.id, resultat.estLu);
    if (!favoriChange && !luChange) {
      return;
    }

    setState(() {});

    final String message;
    if (favoriChange) {
      message = resultat.estFavori
          ? '${livre.titre} ajouté aux favoris'
          : '${livre.titre} retiré des favoris';
    } else {
      message = resultat.estLu
          ? '${livre.titre} marqué comme lu'
          : '${livre.titre} marqué comme non lu';
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Widget _construireListe(List<Livre> elements, String messageVide) {
    if (elements.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            messageVide,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: elements.length,
      itemBuilder: (context, index) {
        final livre = elements[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            leading: Hero(
              tag: 'livre-${livre.id}',
              child: Container(
                width: 48,
                height: 64,
                decoration: BoxDecoration(
                  color: livre.couleur,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.menu_book,
                  color: Colors.white,
                ),
              ),
            ),
            title: Text(livre.titre),
            subtitle: Text('${livre.auteur} - ${livre.annee}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (livre.estLu)
                  const Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 20,
                    ),
                  ),
                Icon(
                  livre.estFavori ? Icons.favorite : Icons.favorite_border,
                  color: livre.estFavori
                      ? Theme.of(context).colorScheme.primary
                      : null,
                ),
              ],
            ),
            onTap: () => _ouvrirDetail(livre),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final surFavoris = _ongletIndex == 1;
    final elements = surFavoris ? _controller.favoris : _controller.livres;

    return Scaffold(
      appBar: AppBar(
        title: Text(surFavoris ? 'Mes favoris' : 'Ma bibliothèque'),
      ),
      body: SafeArea(
        child: _construireListe(
          elements,
          surFavoris
              ? 'Aucun livre en favori pour le moment.'
              : 'Aucun livre disponible.',
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _ongletIndex,
        onDestinationSelected: (index) {
          setState(() {
            _ongletIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.book_outlined),
            selectedIcon: Icon(Icons.book),
            label: 'Livres',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favoris',
          ),
        ],
      ),
    );
  }
}
