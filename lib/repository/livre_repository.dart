import 'package:flutter/material.dart';
import '../models/livre.dart';

class LivreRepository {
  List<Livre> chargerLivres() {
    return [
      Livre(
        id: 1,
        titre: 'Le Petit Prince',
        auteur: 'Antoine de Saint-Exupéry',
        annee: 1943,
        pages: 104,
        edition: 'Gallimard, Folio n° 3200',
        genre: 'Conte',
        resume:
            "Un aviateur en panne dans le désert rencontre un jeune prince venu d'une autre planète. À travers son voyage, il découvre l'amitié, la responsabilité et l'essentiel.",
        couleur: Colors.amber,
      ),
      Livre(
        id: 2,
        titre: '1984',
        auteur: 'George Orwell',
        annee: 1949,
        pages: 400,
        edition: 'Gallimard, Folio',
        genre: 'Science-fiction',
        resume:
            'Dans une société totalitaire où chaque geste est surveillé, Winston Smith tente de préserver sa liberté de pensée et de comprendre la vérité.',
        couleur: Colors.blueGrey,
      ),
      Livre(
        id: 3,
        titre: 'Dune',
        auteur: 'Frank Herbert',
        annee: 1965,
        pages: 928,
        edition: 'Pocket',
        genre: 'Science-fiction',
        resume:
            'Sur la planète désertique Arrakis, source de la précieuse épice, le jeune Paul Atréides doit survivre aux complots politiques et aux dangers du désert.',
        couleur: Colors.deepOrange,
      ),
      Livre(
        id: 4,
        titre: "L'Étranger",
        auteur: 'Albert Camus',
        annee: 1942,
        pages: 192,
        edition: 'Gallimard, Folio n° 2',
        genre: 'Roman',
        resume:
            "Meursault mène une vie détachée à Alger jusqu'au jour où un drame sur une plage le confronte à la justice et à l'absurde.",
        couleur: Colors.teal,
      ),
      Livre(
        id: 5,
        titre: 'Le Seigneur des Anneaux',
        auteur: 'J. R. R. Tolkien',
        annee: 1954,
        pages: 1368,
        edition: 'Christian Bourgois, intégrale',
        genre: 'Fantasy',
        resume:
            "Frodon Sacquet entreprend un périlleux voyage à travers la Terre du Milieu afin de détruire l'Anneau Unique avant qu'il ne tombe entre de mauvaises mains.",
        couleur: Colors.green,
      ),
      Livre(
        id: 6,
        titre: 'Les Misérables',
        auteur: 'Victor Hugo',
        annee: 1862,
        pages: 1664,
        edition: 'Pocket, intégrale',
        genre: 'Classique',
        resume:
            "Ancien forçat en quête de rédemption, Jean Valjean traverse la France du XIXe siècle et lutte contre la misère et l'injustice.",
        couleur: Colors.indigo,
      ),
    ];
  }
}
