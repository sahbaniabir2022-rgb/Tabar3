
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_state.dart';
import '../widgets/centre_card.dart';
import 'detail_centre_screen.dart';

class FavorisScreen extends StatelessWidget {
  const FavorisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoris = context.watch<AppState>().favoris;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes centres favoris'),
      ),
      body: favoris.isEmpty
          ? const Center(
              child: Text('Aucun centre favori pour le moment'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: favoris.length,
              itemBuilder: (context, index) {
                final centre = favoris[index];

                return CentreCard(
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
                );
              },
            ),
    );
  }
}
