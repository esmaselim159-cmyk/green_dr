import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:green_dr/ui/widgets/home_items/symptoms_selector.dart';
import 'package:green_dr/ui/widgets/home_items/eco_dashboard_section.dart';
import 'package:provider/provider.dart';
import 'package:green_dr/logic/provider/plant_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  File? _pickedFile;
  final List<String> _selectedSymptoms = [];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = const Color(0xFF2D6A4F);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.eco_rounded, color: primaryColor),
            const SizedBox(width: 8),
            Text(
              '',
              style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor, letterSpacing: 1.2),
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeBanner(primaryColor),
            const SizedBox(height: 25),
            _buildDiagnosisCard(primaryColor),
            const SizedBox(height: 15),
            const EcoDashboardSection(),
          ],
        ),
      ),
    );
  }

  /*
   * Renders promotional card layout hosting background imagery
   * overlaid with a linear dark transparency gradient mesh.
   */
  Widget _buildWelcomeBanner(Color primaryColor) {
    return Container(
      width: double.infinity,
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: const DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1463936575829-25148e1db1b8?q=80&w=600'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: Alignment.bottomRight,
            colors: [primaryColor.withValues(alpha: 0.8), Colors.transparent],
          ),
        ),
        padding: const EdgeInsets.all(20),
        alignment: Alignment.bottomLeft,
        child: const Text(
          "Let's care for your plants today!",
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  /*
   * Mounts system interactions that bind chosen image file references,
   * multi-selection symptom arrays, and background diagnostic pipelines.
   */
  Widget _buildDiagnosisCard(Color primaryColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primaryColor.withValues(alpha: 0.5), primaryColor.withValues(alpha: 0.02)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: primaryColor.withValues(alpha: 0.15)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: primaryColor.withValues(alpha: 0.1),
                child: Icon(Icons.health_and_safety_rounded, color: primaryColor),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Instant Plant Diagnosis', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text('AI-powered health analysis', style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              )
            ],
          ),
          const SizedBox(height: 20),

          if (_pickedFile != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.file(
                _pickedFile!,
                width: double.infinity,
                height: 150,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 15),
          ],

          Row(
            children: [
              Expanded(child: _buildMediaButton(Icons.camera_alt_rounded, "Camera", primaryColor)),
              const SizedBox(width: 15),
              Expanded(child: _buildMediaButton(Icons.image_rounded, "Gallery", primaryColor)),
            ],
          ),
          const SizedBox(height: 20),

          SymptomsSelector(selectedSymptoms: _selectedSymptoms),

          const SizedBox(height: 20),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: _pickedFile != null ? const Color(0xFF2D6A4F) : Colors.grey.shade300,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),

            onPressed: _pickedFile != null
                ? () {
              final provider = Provider.of<PlantProvider>(context, listen: false);

              // Navigate to results viewport before triggering asynchronous remote analysis
              Navigator.pushNamed(context, '/result');

              provider.checkPlantHealth(
                XFile(_pickedFile!.path),
                _selectedSymptoms,
              );
            }
                : null,
            icon: const Icon(Icons.cloud_upload_rounded, size: 20),
            label: Text(
              _pickedFile != null ? 'Analyze Plant Health' : 'Upload Image First',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  /*
   * Provisions tap boundaries managing device camera shells or file explorers
   * to push picked system file paths back into local state.
   */
  Widget _buildMediaButton(IconData icon, String label, Color primaryColor) {
    return Container(
      height: 85,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: primaryColor.withValues(alpha: 0.1)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 6, offset: const Offset(0, 3))],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () async {
            final picker = ImagePicker();
            final source = label == "Camera" ? ImageSource.camera : ImageSource.gallery;
            final picked = await picker.pickImage(source: source);
            if (picked != null) {
              setState(() {
                _pickedFile = File(picked.path);
              });
            }
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: primaryColor, size: 28),
              const SizedBox(height: 6),
              Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor, fontSize: 13)),
            ],
          ),
        ),
      ),
    );
  }
}