
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/centre.dart';
import '../providers/app_state.dart';
import 'rendez_vous_screen.dart';

class DetailCentreScreen extends StatelessWidget {
  final Centre centre;

  const DetailCentreScreen({
    super.key,
    required this.centre,
  });

  static const rouge = Color(0xFFB71C1C);

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final estFavori = appState.estFavori(centre);

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF8F8),
        elevation: 0,
        title: const Text(
          'Détails du centre',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              context.read<AppState>().toggleFavori(centre);
            },
            icon: Icon(
              estFavori ? Icons.favorite : Icons.favorite_border,
              color: rouge,
            ),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          // IMAGE PRINCIPALE
          Container(
            height: 190,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFB71C1C), Color(0xFFE53935)],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(
              Icons.local_hospital_rounded,
              size: 85,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 22),

          // NOM
          Text(
            centre.nom,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF292929),
            ),
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              const Icon(Icons.location_on, color: rouge, size: 18),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  '${centre.adresse}, ${centre.gouvernorat}',
                  style: const TextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          // INFORMATIONS
          const Text(
            'Informations du centre',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          _infoCard(
            icon: Icons.phone_outlined,
            titre: 'Téléphone',
            valeur: centre.telephone,
          ),

          _infoCard(
            icon: Icons.access_time,
            titre: 'Horaires',
            valeur: centre.horaires,
          ),

          _infoCard(
            icon: Icons.location_city,
            titre: 'Gouvernorat',
            valeur: centre.gouvernorat,
          ),

          const SizedBox(height: 22),

          // GROUPES SANGUINS
          const Text(
            'Groupes sanguins recherchés',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Wrap(
              spacing: 9,
              runSpacing: 9,
              children: centre.groupesRecherches.map((groupe) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE5E5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    groupe,
                    style: const TextStyle(
                      color: rouge,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 25),

          // FAVORIS
          OutlinedButton.icon(
            onPressed: () {
              context.read<AppState>().toggleFavori(centre);
            },
            icon: Icon(
              estFavori ? Icons.favorite : Icons.favorite_border,
            ),
            label: Text(
              estFavori
                  ? 'Retirer des favoris'
                  : 'Ajouter aux favoris',
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: rouge,
              side: const BorderSide(color: rouge),
              padding: const EdgeInsets.all(15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // RENDEZ-VOUS
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RendezVousScreen(centre: centre),
                ),
              );
            },
            icon: const Icon(Icons.calendar_month),
            label: const Text('Prendre un rendez-vous'),
            style: ElevatedButton.styleFrom(
              backgroundColor: rouge,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.all(16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String titre,
    required String valeur,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: const Color(0xFFFFE5E5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: rouge),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titre,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  valeur,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
