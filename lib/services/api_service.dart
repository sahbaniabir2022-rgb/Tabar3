
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/centre.dart';

class ApiService {
  static const String apiUrl =
      'https://raw.githubusercontent.com/sahbaniabir2022-rgb/Tabar3/main/lib/centres.json';

  Future<List<Centre>> getCentres() async {
    final response = await http.get(
      Uri.parse(apiUrl),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data.map((item) {
        return Centre.fromJson(
          Map<String, dynamic>.from(item),
        );
      }).toList();
    } else {
      throw Exception(
        'Erreur lors du chargement des centres',
      );
    }
  }
}
