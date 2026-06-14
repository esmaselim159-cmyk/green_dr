import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../../data/models/plant_model.dart';

class PlantDialogs {

  /*
   * Displays a Modal Dialog to capture inputs for creating a new plant record.
   * Utilizes dynamic callback function 'onSave' to pass sanitized data back to the parent widget.
   */
  static void showAddPlantDialog({
    required BuildContext context,
    required Function(String name, String species, String description) onSave,
  }) {
    // Local controller instances handling form text states
    final nameController = TextEditingController();
    final speciesController = TextEditingController();
    final descriptionController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Add New Plant',
          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2D6A4F)),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Plant Name',
                  hintText: 'e.g. Calathea',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: speciesController,
                decoration: const InputDecoration(
                  labelText: 'Species / Botanical Name',
                  hintText: 'e.g. Calathea triostar',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descriptionController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Add notes...',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Memory cleanup: disposes text states immediately upon cancellation
              nameController.clear();
              speciesController.clear();
              descriptionController.clear();
            },
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2D6A4F),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              // Basic Form Validation: Ensures the mandatory plant name is provided
              if (nameController.text.trim().isNotEmpty) {
                onSave(
                  nameController.text.trim(),
                  speciesController.text.trim(),
                  descriptionController.text.trim(),
                );
                Navigator.pop(context);
              }
            },
            child: const Text('Save Plant', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  /*
   * Displays a Modal Dialog pre-filled with existing plant data for modification.
   * Maps current object properties to individual text field controllers.
   */
  static void showEditPlantDialog({
    required BuildContext context,
    required PlantModel plant,
    required Function(String name, String species, String description) onSave,
  }) {
    final nameController = TextEditingController(text: plant.name);
    final speciesController = TextEditingController(text: plant.species);
    final descriptionController = TextEditingController(text: plant.description);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Edit Plant',
          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2D6A4F)),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Plant Name'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: speciesController,
                decoration: const InputDecoration(labelText: 'Species'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descriptionController,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2D6A4F),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              if (nameController.text.trim().isNotEmpty) {
                onSave(
                  nameController.text.trim(),
                  speciesController.text.trim(),
                  descriptionController.text.trim(),
                );
                Navigator.pop(context);
              }
            },
            child: const Text('Save', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  /*
   * Destructive Action Confirmation Dialog.
   * Acts as a safety barrier preventing accidental deletion of a singular database record.
   */
  static void showDeleteConfirmationDialog({
    required BuildContext context,
    required String plantName,
    required VoidCallback onConfirm,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Plant'),
        content: Text('Are you sure you want to delete $plantName?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              onConfirm();
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  /*
   * Batch Operations Confirmation Dialog.
   * Warns the user about bulk data deletion from the local database context.
   */
  static void showDeleteMultipleDialog({
    required BuildContext context,
    required int count,
    required VoidCallback onConfirm,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Plants'),
        content: Text('Are you sure you want to delete $count plant(s)?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              onConfirm();
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  /*
   * State Reset Action Dialog.
   * Confirms scheduling updates to reset local intervals or indicators for routine care tasks.
   */
  static void showWateringResetDialog({
    required BuildContext context,
    required String plantName,
    required VoidCallback onConfirm,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Watering Schedule'),
        content: Text('Mark $plantName as watered today?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2D6A4F),
            ),
            onPressed: () {
              onConfirm();
              Navigator.pop(context);
            },
            child: const Text('Yes, Watered', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  /*
   * Interoperability Feature (Platform Integration).
   * Constructs a formatted text blueprint and shares it using the device's native sharing sheet.
   */
  static void sharePlant(PlantModel plant) {
    final shareText = '''
🌿 ${plant.name}
🔬 Species: ${plant.species}
📝 ${plant.description}
💧 Watering: ${plant.watering}
☀️ Light: ${plant.light}
🌡️ Temperature: ${plant.temperature}
    ''';

    Share.share(shareText, subject: '${plant.name} - My Plant');
  }
}