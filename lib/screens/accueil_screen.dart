
import 'package:flutter/material.dart';

import '../data/donnees_fictives.dart';
import '../models/centre.dart';
import '../widgets/centre_card.dart';

import 'detail_centre_screen.dart';
import 'historique_screen.dart';
import 'favoris_screen.dart';
import 'api_screen.dart';
import 'profil_screen.dart';

class AccueilScreen extends StatefulWidget {
  const AccueilScreen({super.key});

  @override
  State<AccueilScreen> createState() => _AccueilScreenState();
}

class _AccueilScreenState extends State<AccueilScreen> {
  final TextEditingController rechercheController =
      TextEditingController();

  String recherche = '';
  String gouvernorat = 'Tous';

  static const rouge = Color(0xFFB71C1C);
  static const fond = Color(0xFFFFF8F8);

  List<Centre> get centresFiltres {
    return centres.where((centre) {
      final nomCorrespond =
          centre.nom.toLowerCase().contains(recherche.toLowerCase()) ||
          centre.adresse.toLowerCase().contains(recherche.toLowerCase());

      final gouvernoratCorrespond =
          gouvernorat == 'Tous' ||
          centre.gouvernorat == gouvernorat;

      return nomCorrespond && gouvernoratCorrespond;
    }).toList();
  }

  @override
  void dispose() {
    rechercheController.dispose();
    super.dispose();
  }

  void ouvrirPage(Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    final centresAffiches = centresFiltres;

    return Scaffold(
      backgroundColor: fond,

      appBar: AppBar(
        backgroundColor: fond,
        elevation: 0,
        titleSpacing: 20,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: rouge,
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.favorite,
                color: Colors.white,
                size: 23,
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tabar3',
                  style: TextStyle(
                    color: rouge,
                    fontWeight: FontWeight.bold,
                    fontSize: 21,
                  ),
                ),
                Text(
                  'Ensemble, sauvons des vies',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => ouvrirPage(const ApiScreen()),
            icon: const Icon(Icons.cloud_outlined, color: rouge),
            tooltip: 'API',
          ),
          IconButton(
            onPressed: () => ouvrirPage(const FavorisScreen()),
            icon: const Icon(Icons.favorite_border, color: rouge),
            tooltip: 'Favoris',
          ),
          IconButton(
            onPressed: () => ouvrirPage(const HistoriqueScreen()),
            icon: const Icon(Icons.history, color: rouge),
            tooltip: 'Historique',
          ),
          IconButton(
            onPressed: () => ouvrirPage(const ProfilScreen()),
            icon: const Icon(Icons.person_outline, color: rouge),
            tooltip: 'Profil',
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.only(bottom: 25),
        children: [
          // HERO SECTION
          Container(
            margin: const EdgeInsets.fromLTRB(18, 12, 18, 22),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFB71C1C),
                  Color(0xFFE53935),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: rouge.withValues(alpha: 0.20),
                  blurRadius: 15,
                  offset: const Offset(0, 7),
                ),
              ],
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CHAQUE DON COMPTE',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Un geste simple,\nun grand impact.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          height: 1.3,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Découvrez les centres de don près de vous.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 85,
                  height: 105,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.volunteer_activism,
                    color: Colors.white,
                    size: 55,
                  ),
                ),
              ],
            ),
          ),

          // TITRE
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Trouver un centre',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF292929),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // RECHERCHE
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: TextField(
              controller: rechercheController,
              onChanged: (value) {
                setState(() {
                  recherche = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Rechercher un centre...',
                prefixIcon: const Icon(
                  Icons.search,
                  color: rouge,
                ),
                suffixIcon: recherche.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          rechercheController.clear();
                          setState(() => recherche = '');
                        },
                        icon: const Icon(Icons.close),
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // GOUVERNORAT
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: DropdownButtonFormField<String>(
              initialValue: gouvernorat,
              decoration: InputDecoration(
                prefixIcon: const Icon(
                  Icons.location_on_outlined,
                  color: rouge,
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Tous',
                  child: Text('Tous les gouvernorats'),
                ),
                DropdownMenuItem(
                  value: 'Bizerte',
                  child: Text('Bizerte'),
                ),
                DropdownMenuItem(
                  value: 'Tunis',
                  child: Text('Tunis'),
                ),
                DropdownMenuItem(
                  value: 'Sousse',
                  child: Text('Sousse'),
                ),
                DropdownMenuItem(
                  value: 'Nabeul',
                  child: Text('Nabeul'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  gouvernorat = value ?? 'Tous';
                });
              },
            ),
          ),

          const SizedBox(height: 25),

          // LISTE DES CENTRES
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Centres de don de sang',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${centresAffiches.length} centres',
                  style: const TextStyle(
                    color: rouge,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          if (centresAffiches.isEmpty)
            const Padding(
              padding: EdgeInsets.all(35),
              child: Column(
                children: [
                  Icon(
                    Icons.search_off,
                    size: 50,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 10),
                  Text('Aucun centre trouvé'),
                ],
              ),
            )
          else
            ...centresAffiches.map(
              (centre) => CentreCard(
                centre: centre,
                onTap: () {
                  ouvrirPage(
                    DetailCentreScreen(centre: centre),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
