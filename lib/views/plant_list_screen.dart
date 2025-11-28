import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/plant_viewmodel.dart';
import '../viewmodels/theme_viewmodel.dart';
import 'plant_detail_screen.dart';

class PlantListScreen extends StatefulWidget {
  const PlantListScreen({super.key});

  @override
  State<PlantListScreen> createState() => _PlantListScreenState();
}

class _PlantListScreenState extends State<PlantListScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch plants when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PlantViewModel>(context, listen: false).fetchPlants();
    });
  }

  @override
  Widget build(BuildContext context) {
    final plantViewModel = Provider.of<PlantViewModel>(context);
    final themeViewModel = Provider.of<ThemeViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Guía de Plantas'),
        actions: [
          Switch(
            value: themeViewModel.isDarkMode,
            onChanged: (value) {
              themeViewModel.toggleTheme();
            },
            activeColor: Colors.greenAccent,
          ),
        ],
      ),
      body: plantViewModel.isLoading
          ? const Center(child: CircularProgressIndicator())
          : plantViewModel.errorMessage.isNotEmpty
              ? Center(child: Text(plantViewModel.errorMessage))
              : ListView.builder(
                  itemCount: plantViewModel.plants.length,
                  itemBuilder: (context, index) {
                    final plant = plantViewModel.plants[index];
                    return Card(
                      margin: const EdgeInsets.all(8.0),
                      child: ListTile(
                        leading: Image.network(
                          plant.imagen,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.error),
                        ),
                        title: Text(plant.nombre),
                        subtitle: Text(plant.nombreCientifico),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  PlantDetailScreen(plant: plant),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
    );
  }
}
