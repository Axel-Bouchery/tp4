import 'package:flutter/material.dart';

class Livre {
  final int id;
  final String titre;
  final String auteur;
  final int annee;
  final int pages;
  final String edition;
  final String genre;
  final String resume;
  final Color couleur;
  bool estFavori;
  bool estLu;

  Livre({
    required this.id,
    required this.titre,
    required this.auteur,
    required this.annee,
    required this.pages,
    required this.edition,
    required this.genre,
    required this.resume,
    required this.couleur,
    this.estFavori = false,
    this.estLu = false,
  });
}
