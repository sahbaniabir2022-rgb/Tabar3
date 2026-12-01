
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_state.dart';
import '../widgets/centre_card.dart';
import 'detail_centre_screen.dart';

class FavorisScreen extends StatelessWidget {
  const FavorisScreen({super.key});

  static const rouge = Color(0xFFB71C1C);

  @override
  Widget build(BuildContext context) {
    final favoris = context.watch<AppState>().favoris;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F8),

      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF8F8),
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Mes favoris',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 21,
              ),
            ),
            Text(
              'Vos centres préférés',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 11,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 18),
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFFFE5E5),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${favoris.length}',
              style: const TextStyle(
                color: rouge,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

      body: favoris.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 110,
                      height: 110,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFE5E5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.favorite_border,
                        color: rouge,
                        size: 55,
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Aucun favori pour le moment',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 9),
                    const Text(
                      'Ajoutez vos centres préférés pour les retrouver facilement ici.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),
                    OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.search),
                      label: const Text('Découvrir les centres'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: rouge,
                        side: const BorderSide(color: rouge),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.only(
                top: 12,
                bottom: 25,
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  child: Text(
                    '${favoris.length} centre(s) enregistré(s)',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                ),

                ...favoris.map(
                  (centre) => CentreCard(
                    centre: centre,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailCentreScreen(
                            centre: centre,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
