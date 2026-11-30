import 'package:flutter/material.dart';
import '../models/centre.dart';
import '../services/api_service.dart';

class ApiScreen extends StatefulWidget {
  const ApiScreen({super.key});

  @override
  State<ApiScreen> createState() => _ApiScreenState();
}

class _ApiScreenState extends State<ApiScreen> {
  final ApiService apiService = ApiService();

  late Future<List<Centre>> centresFuture;

  @override
  void initState() {
    super.initState();
    centresFuture = apiService.getCentres();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Centres de transfusion'),
      ),
      body: FutureBuilder<List<Centre>>(
        future: centresFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.error_outline,
                    color: Colors.red,
                    size: 45,
                  ),
                  const SizedBox(height: 10),
                  const Text('Erreur de chargement des centres'),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        centresFuture = apiService.getCentres();
                      });
                    },
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            );
          }

          final centres = snapshot.data ?? [];

          if (centres.isEmpty) {
            return const Center(
              child: Text('Aucun centre disponible'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: centres.length,
            itemBuilder: (context, index) {
              final centre = centres[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.local_hospital),
                  ),
                  title: Text(centre.nom),
                  subtitle: Text(
                    '${centre.gouvernorat}\n'
                    '${centre.adresse}\n'
                    'Tél : ${centre.telephone}',
                  ),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
    );
  }
}