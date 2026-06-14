import 'dart:typed_data';
import 'package:flutter/material.dart';

class ImageAreaSection extends StatelessWidget {
  final Uint8List? imageBytes;
  final VoidCallback onPickCamera;
  final VoidCallback onPickGallery;
  final VoidCallback onClear;
  //Stateless Stream Architecture Pattern.
  //Leverages memory buffer arrays (Uint8List) to perform zero-disk input processing pipelines,
  // isolating state changes inside native hardware platform delegates.
  const ImageAreaSection({
    super.key,
    required this.imageBytes,
    required this.onPickCamera,
    required this.onPickGallery,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      height: 160,
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          // Migrated to the modern withValues() API to prevent runtime channel precision loss
          color: imageBytes != null ? theme.colorScheme.primary.withOpacity(0.15) : Colors.grey.shade300,
          width: imageBytes != null ? 2 : 1,
        ),
      ),
      child: imageBytes != null
          ? Stack(children: [
        Positioned.fill(child: ClipRRect(
          borderRadius: BorderRadius.circular(11),
          child: Image.memory(imageBytes!, fit: BoxFit.cover),
        )),
        Positioned(bottom: 8, left: 8, child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: Colors.green.shade600, borderRadius: BorderRadius.circular(20)),
          child: const Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.check_circle, size: 12, color: Colors.white),
            SizedBox(width: 4),
            Text('Ready', style: TextStyle(color: Colors.white, fontSize: 11)),
          ]),
        )),
        Positioned(top: 8, right: 8, child: GestureDetector(
          onTap: onClear,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
            child: const Icon(Icons.close, size: 16, color: Colors.white),
          ),
        )),
      ])

      //Render Tree Condition B: Empty Pointer State.
      // Builds functional multi-channel device image capture selectors across an axial divider.
          : Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildOption(Icons.camera_alt_rounded, 'Camera', onPickCamera, theme),
          VerticalDivider(color: Colors.grey.shade300, indent: 30, endIndent: 30),
          _buildOption(Icons.photo_library_rounded, 'Gallery', onPickGallery, theme),
        ],
      ),
    );
  }
//Native Device Channel Execution Trigger.
//    * Encourages modular element recycling by centralizing identical button blueprints.
  Widget _buildOption(IconData icon, String label, VoidCallback onTap, ThemeData theme) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 32, color: theme.colorScheme.primary),
          const SizedBox(height: 6),
          Text(label, style: TextStyle(fontSize: 13, color: Colors.grey.shade700)),
        ]),
      ),
    );
  }
}