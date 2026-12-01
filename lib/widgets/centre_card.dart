
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/centre.dart';
import '../providers/app_state.dart';

class CentreCard extends StatelessWidget {
  final Centre centre;
  final VoidCallback onTap;

  const CentreCard({
    super.key,
    required this.centre,
    required this.onTap,
  });

  static const rouge = Color(0xFFB71C1C);

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final estFavori = appState.estFavori(centre);

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.045),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image / Icon centre
                  Container(
                    width: 75,
                    height: 75,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEEEE),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.local_hospital_rounded,
                      color: rouge,
                      size: 38,
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Nom et adresse
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          centre.nom,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF292929),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              size: 15,
                              color: rouge,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                '${centre.gouvernorat} - ${centre.adresse}',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Favoris
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: () {
                      context.read<AppState>().toggleFavori(centre);
                    },
                    icon: Icon(
                      estFavori
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: estFavori ? rouge : Colors.grey,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),
              const Divider(height: 1),
              const SizedBox(height: 12),

              // Telephone
              Row(
                children: [
                  const Icon(
                    Icons.phone_outlined,
                    size: 17,
                    color: rouge,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      centre.telephone,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 9),

              // Horaires
              Row(
                children: [
                  const Icon(
                    Icons.access_time_rounded,
                    size: 17,
                    color: rouge,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      centre.horaires,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),

              if (centre.groupesRecherches.isNotEmpty) ...[
                const SizedBox(height: 13),
                const Text(
                  'Groupes sanguins recherchés',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF444444),
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: centre.groupesRecherches.map((groupe) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFEAEA),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        groupe,
                        style: const TextStyle(
                          color: rouge,
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],

              const SizedBox(height: 14),

              // Bouton details
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 11),
                decoration: BoxDecoration(
                  color: rouge,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Voir les détails',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
                      size: 17,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
