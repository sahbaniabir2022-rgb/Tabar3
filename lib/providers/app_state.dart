
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/centre.dart';
import '../models/rendez_vous.dart';

class AppState extends ChangeNotifier {
  List<Centre> _favoris = [];
  List<RendezVous> _rendezVous = [];

  List<Centre> get favoris => _favoris;

  List<RendezVous> get rendezVous => _rendezVous;

  bool estFavori(Centre centre) {
    return _favoris.any(
      (item) =>
          item.nom == centre.nom &&
          item.adresse == centre.adresse,
    );
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();

    final favorisSauvegardes =
        prefs.getStringList('favoris') ?? [];

    final rendezVousSauvegardes =
        prefs.getStringList('rendez_vous') ?? [];

    _favoris = favorisSauvegardes.map((element) {
      final data = jsonDecode(element);

      return Centre(
        nom: data['nom'],
        gouvernorat: data['gouvernorat'],
        adresse: data['adresse'],
        telephone: data['telephone'],
        horaires: data['horaires'],
        groupesRecherches:
            List<String>.from(data['groupesRecherches']),
      );
    }).toList();

    _rendezVous = rendezVousSauvegardes.map((element) {
      final data = jsonDecode(element);

      return RendezVous(
        nomComplet: data['nomComplet'],
        groupeSanguin: data['groupeSanguin'],
        centre: data['centre'],
        date: DateTime.parse(data['date']),
        creneau: data['creneau'],
        typeDon: data['typeDon'],
      );
    }).toList();

    notifyListeners();
  }

  Future<void> toggleFavori(Centre centre) async {
    if (estFavori(centre)) {
      _favoris.removeWhere(
        (item) =>
            item.nom == centre.nom &&
            item.adresse == centre.adresse,
      );
    } else {
      _favoris.add(centre);
    }

    final prefs = await SharedPreferences.getInstance();

    final donnees = _favoris.map((centre) {
      return jsonEncode({
        'nom': centre.nom,
        'gouvernorat': centre.gouvernorat,
        'adresse': centre.adresse,
        'telephone': centre.telephone,
        'horaires': centre.horaires,
        'groupesRecherches': centre.groupesRecherches,
      });
    }).toList();

    await prefs.setStringList('favoris', donnees);

    notifyListeners();
  }

  Future<void> ajouterRendezVous(RendezVous rendezVous) async {
    _rendezVous.add(rendezVous);

    final prefs = await SharedPreferences.getInstance();

    final donnees = _rendezVous.map((rdv) {
      return jsonEncode({
        'nomComplet': rdv.nomComplet,
        'groupeSanguin': rdv.groupeSanguin,
        'centre': rdv.centre,
        'date': rdv.date.toIso8601String(),
        'creneau': rdv.creneau,
        'typeDon': rdv.typeDon,
      });
    }).toList();

    await prefs.setStringList('rendez_vous', donnees);

    notifyListeners();
  }
}
