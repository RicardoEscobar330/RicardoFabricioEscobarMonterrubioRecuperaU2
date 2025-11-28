import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/plant.dart';

class PlantService {
  Future<List<Plant>> loadPlants() async {
    try {
      final String response = await rootBundle.loadString('assets/plants.json');
      final List<dynamic> data = json.decode(response);
      return data.map((json) => Plant.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Error al cargar las plantas: $e');
    }
  }
}
