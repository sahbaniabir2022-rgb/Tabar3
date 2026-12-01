
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_state.dart';
import 'favoris_screen.dart';
import 'historique_screen.dart';
import 'apropos_screen.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  static const Color rouge = Color(0xFFD62828);

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F8),
      appBar: AppBar(
        title: const Text(
          'Mon Profil',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 25),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFFFE5E5), Colors.white],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: rouge, width: 2),
                    ),
                    child: const CircleAvatar(
                      radius: 48,
                      backgroundImage: AssetImage(
                        'assets/images/profil.png',
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Utilisateur Tabar3',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'Bienvenue dans votre espace',
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  _menuItem(
                    icon: Icons.favorite,
                    title: 'Mes favoris',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const FavorisScreen(),
                        ),
                      );
                    },
                  ),

                  _menuItem(
                    icon: Icons.history,
                    title: 'Mon historique',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HistoriqueScreen(),
                        ),
                      );
                    },
                  ),

                  _menuItem(
                    icon: Icons.bar_chart,
                    title: 'Mes statistiques',
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Mes statistiques'),
                          content: Text(
                            'Centres favoris : ${state.favoris.length}\n'
                            'Rendez-vous : ${state.rendezVous.length}',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Fermer'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  _menuItem(
                    icon: Icons.info,
                    title: 'À propos de Tabar3',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AproposScreen(),
                        ),
                      );
                    },
                  ),

                  _menuItem(
                    icon: Icons.volunteer_activism,
                    title: 'Participer à Tabar3',
                    onTap: () {
                      _message(context, 'Merci pour votre intérêt !');
                    },
                  ),

                  _menuItem(
                    icon: Icons.mail_outline,
                    title: 'Nous contacter',
                    onTap: () {
                      _message(context, 'Contact : tabar3@example.com');
                    },
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _message(
                          context,
                          'La déconnexion sera disponible avec le système de compte.',
                        );
                      },
                      icon: const Icon(Icons.logout),
                      label: const Text('Se déconnecter'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: rouge,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: Icon(icon, color: rouge),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }

  void _message(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
