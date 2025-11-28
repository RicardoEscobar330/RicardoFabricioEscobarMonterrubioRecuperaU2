import 'package:flutter/material.dart';
import '../models/plant.dart';
import '../services/plant_service.dart';

class PlantViewModel extends ChangeNotifier {
  final PlantService _plantService = PlantService();
  List<Plant> _plants = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<Plant> get plants => _plants;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<void> fetchPlants() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _plants = await _plantService.loadPlants();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
