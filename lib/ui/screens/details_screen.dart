import 'package:flutter/material.dart';
import '../../data/models/plant_model.dart';

class DetailsScreen extends StatelessWidget {
  final PlantModel? plant;

  const DetailsScreen({super.key, this.plant});

  @override
  Widget build(BuildContext context) {
    if (plant == null) {
      return const Scaffold(
        body: Center(child: Text("Select a plant to see details")),
      );
    }

    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFF2D6A4F),
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: screenHeight * 0.4,
            child: Stack(
              children: [
                Positioned.fill(
                  child: plant!.imagePath.startsWith('http')
                      ? Image.network(
                    plant!.imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => _buildDefaultImagePlaceholder(),
                  )
                      : Image.asset(
                    plant!.imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => _buildDefaultImagePlaceholder(),
                  ),
                ),
                Positioned(
                  top: 45,
                  left: 16,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.3),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            top: screenHeight * 0.35,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.only(top: 30, left: 20, right: 20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      plant!.name,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B4332),
                      ),
                    ),
                    const SizedBox(height: 15),

                    _buildNameTable(),
                    const SizedBox(height: 25),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildInfoCard('Temp', plant!.temperature, Icons.thermostat_outlined),
                        _buildInfoCard('Water', plant!.watering, Icons.opacity),
                        _buildInfoCard('Light', plant!.light, Icons.wb_sunny_outlined),
                      ],
                    ),
                    const SizedBox(height: 25),

                    if (plant!.disease.isNotEmpty) ...[
                      _buildDetailSection('Detected Disease', plant!.disease, Colors.red[700]!),
                      const SizedBox(height: 15),
                    ],
                    if (plant!.treatment.isNotEmpty) ...[
                      _buildDetailSection('Suggested Treatment', plant!.treatment, const Color(0xFF2D6A4F)),
                      const SizedBox(height: 15),
                    ],

                    const Text(
                      'Description',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1B4332)),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      plant!.description,
                      style: TextStyle(fontSize: 15, color: Colors.grey[700], height: 1.5),
                    ),
                    const SizedBox(height: 35),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /*
   * Individual care metric tile mapping unique environmental variables
   * into fixed dimensional boundaries with layered elevation shading.
   */
  Widget _buildInfoCard(String title, String value, IconData icon) {
    return Container(
      width: 105,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF2D6A4F), size: 28),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF2D6A4F), fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  /*
   * Relational structural list rendering the primary taxonomics fields
   * isolated by minimal custom asset divider rules.
   */
  Widget _buildNameTable() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F9F6),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(width: 120, child: Text('Botanical name:', style: TextStyle(color: Colors.grey, fontSize: 14))),
              Expanded(child: Text(plant!.species, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B4332), fontSize: 14))),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: Divider(color: Colors.black12, height: 1),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(width: 120, child: Text('Common name:', style: TextStyle(color: Colors.grey, fontSize: 14))),
              Expanded(child: Text(plant!.name, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B4332), fontSize: 14))),
            ],
          ),
        ],
      ),
    );
  }

  /*
   * Generic segmented detail box drawing conditional strings
   * into responsive thematic typographical arrays.
   */
  Widget _buildDetailSection(String title, String content, Color titleColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: titleColor)),
        const SizedBox(height: 4),
        Text(content, style: TextStyle(fontSize: 15, color: Colors.grey[800], height: 1.4)),
      ],
    );
  }

  /*
   * Fallback layout placeholder initialized upon runtime network failures
   * or empty static image directory references.
   */
  Widget _buildDefaultImagePlaceholder() {
    return Container(
      color: const Color(0xFFE8F5E9),
      child: const Icon(Icons.eco, size: 80, color: Color(0xFF2D6A4F)),
    );
  }
}