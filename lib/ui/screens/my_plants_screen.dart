import 'package:flutter/material.dart';
import '../../data/models/plant_model.dart';
import '../widgets/plant_card.dart';
import '../widgets/plant_dialogs.dart';
import 'details_screen.dart';

class MyPlantsScreen extends StatefulWidget {
  const MyPlantsScreen({super.key});

  @override
  State<MyPlantsScreen> createState() => _MyPlantsScreenState();
}

class _MyPlantsScreenState extends State<MyPlantsScreen> {
  // 🌿 النباتات الافتراضية الثمانية
  final List<PlantModel> _myPlants = [
    PlantModel(
      name: 'Mellow',
      species: 'Monstera deliciosa',
      description: 'The Monstera - Swiss Cheese Plant is famous for its natural leaf holes. It thrives in vibrant indoor spaces.',
      disease: 'Healthy',
      treatment: 'None',
      prevention: 'Regular dusting of leaves',
      imagePath: 'https://images.unsplash.com/photo-1614594975525-e45190c55d0b?q=80&w=500',
      temperature: '18-25°C',
      light: 'Bright',
      watering: 'Every 7 days',
    ),
    PlantModel(
      name: 'Aloe Vera',
      species: 'Aloe barbadensis',
      description: 'Requires direct sunlight and moderate watering. Highly valued for its soothing medicinal gel.',
      disease: 'Leaf Rot',
      treatment: 'Reduce watering frequency and move to a well-ventilated area.',
      prevention: 'Ensure good drainage',
      imagePath: 'https://images.unsplash.com/photo-1596547609652-9cf5d8d76921?q=80&w=500',
      temperature: '20-30°C',
      light: 'Direct Sun',
      watering: 'Every 14 days',
    ),
    PlantModel(
      name: 'Snake Plant',
      species: 'Sansevieria trifasciata',
      description: 'An extremely durable plant that purifies indoor air. Perfect for low-light corners and bedrooms.',
      disease: 'Healthy',
      treatment: 'None',
      prevention: 'Avoid overwatering',
      imagePath: 'https://i.pinimg.com/736x/b8/8f/e8/b88fe89b67149a660e20b94f2d9b485f.jpg',
      temperature: '15-27°C',
      light: 'Low Light',
      watering: 'Every 21 days',
    ),
    PlantModel(
      name: 'ZZ Plant',
      species: 'Zamioculcas zamiifolia',
      description: 'Features glossy, deep green leaves. It is incredibly drought-tolerant and accepts neglected care easily.',
      disease: 'Healthy',
      treatment: 'None',
      prevention: 'Water sparingly',
      imagePath: 'https://i.pinimg.com/736x/a7/b2/d6/a7b2d60d26252e2c6c2f64b2c320cba9.jpg',
      temperature: '18-24°C',
      light: 'Low to Partial',
      watering: 'Every 15 days',
    ),
    PlantModel(
      name: 'Peace Lily',
      species: 'Spathiphyllum',
      description: 'Produces elegant white blooms. It droops expressively when thirsty, making it easy to know when to water.',
      disease: 'Brown Leaf Tips',
      treatment: 'Increase humidity around the plant and use filtered water to avoid chemical burn.',
      prevention: 'Maintain humidity',
      imagePath: 'https://i.pinimg.com/736x/8d/1f/f0/8d1ff044713baf6db6ef18045a8e6383.jpg',
      temperature: '16-22°C',
      light: 'Medium Shade',
      watering: 'Every 5 days',
    ),
    PlantModel(
      name: 'Fiddle Leaf Fig',
      species: 'Ficus lyrata',
      description: 'A popular statement plant with large, dramatic violin-shaped leaves. Needs stable environments.',
      disease: 'Healthy',
      treatment: 'None',
      prevention: 'Avoid moving frequently',
      imagePath: 'https://i.pinimg.com/736x/7e/3f/38/7e3f38d51b31a901bbf5a1a03c562283.jpg',
      temperature: '18-25°C',
      light: 'Bright Indirect',
      watering: 'Every 8 days',
    ),
    PlantModel(
      name: 'Pothos',
      species: 'Epipremnum aureum',
      description: 'A trailing vine also known as Devils Ivy. Fast-growing and very easy to propagate in clean water.',
      disease: 'Yellowing Leaves',
      treatment: 'This indicates overwatering. Let the top soil dry completely before the next cycle.',
      prevention: 'Check soil moisture',
      imagePath: 'https://i.pinimg.com/736x/10/89/ee/1089ee2705aaa6758a5938847c267939.jpg',
      temperature: '15-29°C',
      light: 'Any Light Condition',
      watering: 'Every 7 days',
    ),
    PlantModel(
      name: 'Spider Plant',
      species: 'Chlorophytum comosum',
      description: 'Produces tiny spiderettes that hang down gracefully from the main basket. Safe for households with pets.',
      disease: 'Healthy',
      treatment: 'None',
      prevention: 'Keep away from direct sun',
      imagePath: 'https://i.pinimg.com/736x/55/25/a5/5525a5b936aebbe2a053743bc637139c.jpg',
      temperature: '13-20°C',
      light: 'Medium Bright',
      watering: 'Every 6 days',
    ),
  ];

  // 📸 صور إضافية للنباتات الجديدة
  final List<String> _randomAddImages = [
    'https://i.pinimg.com/736x/2f/e0/16/2fe016ebe34c29e0bf21bf1199edec39.jpg',
    'https://images.unsplash.com/photo-1502082553048-f009c37129b9?q=80&w=500',
    'https://i.pinimg.com/736x/88/6f/c1/886fc1469eef9f762d6b812666b2478e.jpg',
    'https://i.pinimg.com/736x/0b/01/4b/0b014b759854af852753bcbe239b93f9.jpg',
    'https://i.pinimg.com/736x/50/4d/33/504d33b4fd4d2657e4ca259be76cd6d4.jpg',
    'https://i.pinimg.com/736x/38/e8/7c/38e87c86fcd709a12294c866e8be47fb.jpg',
  ];

  bool _isSelectionMode = false;
  final Set<int> _selectedPlants = {};

  /*
   * Multi-Selection State Coordinator.
   * Alternates structural interaction models across the current viewpoint tree,
   * resetting indexed item buffers upon state expiration.
   */
  void _toggleSelectionMode() {
    setState(() {
      _isSelectionMode = !_isSelectionMode;
      if (!_isSelectionMode) {
        _selectedPlants.clear();
      }
    });
  }

  /*
   * Contextual Index Assignment Gate.
   * Tracks target layout identity slots inside an integer registry map, automatically
   * disabling active selection flags when the registry is emptied.
   */
  void _togglePlantSelection(int index) {
    setState(() {
      if (_selectedPlants.contains(index)) {
        _selectedPlants.remove(index);
      } else {
        _selectedPlants.add(index);
      }
      if (_selectedPlants.isEmpty && _isSelectionMode) {
        _isSelectionMode = false;
      }
    });
  }

  /*
   * Continuous Index Matrix Allocator.
   * Evaluates complete sequence dimensions across the primary plant runtime array,
   * flushing or fully saturating structural collection references.
   */
  void _selectAll() {
    setState(() {
      if (_selectedPlants.length == _myPlants.length) {
        _selectedPlants.clear();
        _isSelectionMode = false;
      } else {
        _selectedPlants.clear();
        for (int i = 0; i < _myPlants.length; i++) {
          _selectedPlants.add(i);
        }
      }
    });
  }

  /*
   * Dynamic Model Factory Dispatcher.
   * Appends newly declared model instances into structural arrays, pulling fallback asset
   * paths via cyclical math modulus parameters.
   */
  void _addPlant(String name, String species, String description) {
    final int imageIndex = _myPlants.length % _randomAddImages.length;
    setState(() {
      _myPlants.add(
        PlantModel(
          name: name,
          species: species.isEmpty ? 'Ornamental Plant' : species,
          description: description.isEmpty ? 'Added by user to garden.' : description,
          disease: 'Healthy',
          treatment: 'None',
          prevention: 'Regular care',
          imagePath: _randomAddImages[imageIndex],
          temperature: '22°C',
          light: 'Indirect Sun',
          watering: 'Every 8 days',
        ),
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name added successfully! 🌱'),
        backgroundColor: const Color(0xFF2D6A4F),
      ),
    );
  }

  /*
   * In-Place Data Model Transmuter.
   * Generates a completely new instance mapping updated property modifications down
   * target array indexes to preserve entity snapshot consistency.
   */
  void _editPlant(int index, String name, String species, String description) {
    setState(() {
      _myPlants[index] = PlantModel(
        id: _myPlants[index].id,
        name: name,
        species: species.isEmpty ? _myPlants[index].species : species,
        description: description.isEmpty ? _myPlants[index].description : description,
        disease: _myPlants[index].disease,
        treatment: _myPlants[index].treatment,
        prevention: _myPlants[index].prevention,
        imagePath: _myPlants[index].imagePath,
        temperature: _myPlants[index].temperature,
        light: _myPlants[index].light,
        watering: _myPlants[index].watering,
        isDangerous: _myPlants[index].isDangerous,
        confidence: _myPlants[index].confidence,
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Plant updated successfully! ✨'),
        backgroundColor: Color(0xFF2D6A4F),
      ),
    );
  }

  /*
   * Singular Collection Evacuation Gate.
   * Drops targeted model instances immediately from active framework arrays
   * matching specific zero-based positioning values.
   */
  void _deletePlant(int index) {
    final plantName = _myPlants[index].name;
    setState(() {
      _myPlants.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$plantName deleted'),
        backgroundColor: Colors.red,
      ),
    );
  }

  /*
   * Batch Removal Matrix Pipeline.
   * Orders selection targets descendingly before executing consecutive array splits,
   * effectively preventing offset drift crashes across live loops.
   */
  void _deleteSelected() {
    setState(() {
      final sortedIndices = _selectedPlants.toList()..sort((a, b) => b.compareTo(a));
      for (final index in sortedIndices) {
        _myPlants.removeAt(index);
      }
      _selectedPlants.clear();
      _isSelectionMode = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Plants deleted successfully! 🗑️'),
        backgroundColor: Colors.red,
      ),
    );
  }

  /*
   * Context Menu Routing Broker.
   * Matches string operation tokens against explicit navigation overlays or mutation methods
   * affecting individual model indexes.
   */
  void _handleMenuSelection(String value, int index) {
    switch (value) {
      case 'edit':
        PlantDialogs.showEditPlantDialog(
          context: context,
          plant: _myPlants[index],
          onSave: (name, species, description) => _editPlant(index, name, species, description),
        );
        break;
      case 'share':
        PlantDialogs.sharePlant(_myPlants[index]);
        break;
      case 'water':
        PlantDialogs.showWateringResetDialog(
          context: context,
          plantName: _myPlants[index].name,
          onConfirm: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${_myPlants[index].name} watering schedule reset! 💧'),
                backgroundColor: const Color(0xFF2D6A4F),
              ),
            );
          },
        );
        break;
      case 'delete':
        PlantDialogs.showDeleteConfirmationDialog(
          context: context,
          plantName: _myPlants[index].name,
          onConfirm: () => _deletePlant(index),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isSelectionMode
              ? '${_selectedPlants.length} Selected'
              : '',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        foregroundColor: const Color(0xFF2D6A4F),
        actions: [
          if (_isSelectionMode) ...[
            IconButton(
              icon: Icon(
                _selectedPlants.length == _myPlants.length
                    ? Icons.deselect
                    : Icons.select_all,
              ),
              onPressed: _selectAll,
              tooltip: _selectedPlants.length == _myPlants.length
                  ? 'Deselect All'
                  : 'Select All',
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: _selectedPlants.isEmpty ? null : () {
                PlantDialogs.showDeleteMultipleDialog(
                  context: context,
                  count: _selectedPlants.length,
                  onConfirm: _deleteSelected,
                );
              },
              tooltip: 'Delete Selected',
            ),
          ],
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isSelectionMode
            ? null
            : () => PlantDialogs.showAddPlantDialog(
          context: context,
          onSave: _addPlant,
        ),
        backgroundColor: const Color(0xFF2D6A4F),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add Plant', style: TextStyle(color: Colors.white)),
      ),
      body: _myPlants.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.yard_outlined,
              size: 100,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 20),
            Text(
              'No plants added yet',
              style: TextStyle(
                fontSize: 20,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Tap the button below to add your first plant!',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade500,
              ),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _myPlants.length,
        itemBuilder: (context, index) {
          /*
           * Swipe-To-Dismiss Animation Wrapper.
           * Coordinates sliding spatial displacement transformations across independent entries,
           * restricting manual swiping vectors during multi-selection states.
           */
          return Dismissible(
            key: Key('${_myPlants[index].name}_$index'),
            direction: _isSelectionMode
                ? DismissDirection.none
                : DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              decoration: BoxDecoration(
                color: Colors.red[300],
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(Icons.delete, color: Colors.white, size: 30),
            ),
            onDismissed: (direction) {
              _deletePlant(index);
            },
            child: PlantCard(
              plant: _myPlants[index],
              isSelected: _selectedPlants.contains(index),
              isSelectionMode: _isSelectionMode,
              onTap: () {
                if (_isSelectionMode) {
                  _togglePlantSelection(index);
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailsScreen(plant: _myPlants[index]),
                    ),
                  );
                }
              },
              onLongPress: _toggleSelectionMode,
              onCheckboxChanged: () => _togglePlantSelection(index),
              onMenuSelected: (value) => _handleMenuSelection(value, index),
            ),
          );
        },
      ),
    );
  }
}