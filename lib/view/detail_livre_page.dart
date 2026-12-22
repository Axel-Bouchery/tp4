import 'package:flutter/material.dart';
import '../models/livre.dart';

class DetailLivrePage extends StatelessWidget {
  final Livre livre;

  const DetailLivrePage({super.key, required this.livre});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(livre.titre),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Vignette Hero identique à celle de la liste (même tag)
              Center(
                child: Hero(
                  tag: 'livre-${livre.id}',
                  child: Container(
                    width: 140,
                    height: 190,
                    decoration: BoxDecoration(
                      color: livre.couleur,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.menu_book,
                      size: 72,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(livre.titre, style: textTheme.headlineMedium),
              const SizedBox(height: 4),
              Text(
                livre.auteur,
                style: textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(label: Text(livre.genre)),
                  Chip(label: Text('${livre.annee}')),
                  Chip(label: Text('${livre.pages} pages (${livre.edition})')),
                ],
              ),
              const SizedBox(height: 24),
              Text('Résumé', style: textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(livre.resume, style: textTheme.bodyLarge),
              const SizedBox(height: 32),
              // Actions qui ferment l'écran et renvoient le nouvel état
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.pop(context, (
                      estFavori: !livre.estFavori,
                      estLu: livre.estLu,
                    ));
                  },
                  icon: Icon(
                    livre.estFavori ? Icons.favorite_border : Icons.favorite,
                  ),
                  label: Text(
                    livre.estFavori
                        ? 'Retirer des favoris'
                        : 'Ajouter aux favoris',
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context, (
                      estFavori: livre.estFavori,
                      estLu: !livre.estLu,
                    ));
                  },
                  icon: Icon(
                    livre.estLu
                        ? Icons.remove_done
                        : Icons.check_circle_outline,
                  ),
                  label: Text(
                    livre.estLu
                        ? 'Marquer comme non lu'
                        : 'Marquer comme lu',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
