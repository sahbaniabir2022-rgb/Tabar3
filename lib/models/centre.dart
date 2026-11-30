class Centre {
  final String nom;
  final String gouvernorat;
  final String adresse;
  final String telephone;
  final String horaires;
  final List<String> groupesRecherches;

  Centre({
    required this.nom,
    required this.gouvernorat,
    required this.adresse,
    required this.telephone,
    this.horaires = 'Non renseigné',
    this.groupesRecherches = const [],
  });

  factory Centre.fromJson(Map<String, dynamic> json) {
    return Centre(
      nom: json['nom'] ?? 'Nom inconnu',
      gouvernorat: json['gouvernorat'] ?? 'Non renseigné',
      adresse: json['adresse'] ?? 'Adresse non renseignée',
      telephone: json['telephone'] ?? 'Non renseigné',
      horaires: json['horaires'] ?? 'Non renseigné',
      groupesRecherches:
          List<String>.from(json['groupesRecherches'] ?? []),
    );
  }
}