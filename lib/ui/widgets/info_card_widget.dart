import 'package:flutter/material.dart';
class InfoSection extends StatelessWidget {
  // Immutable properties acting as data contracts injected via the constructor
  final String title;
  final String content;
  final IconData icon;

  const InfoSection({super.key, required this.title, required this.content, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         //Section Header Row.
         // Aligns the structural descriptive icon horizontally alongside the section title.

        Row(
          children: [
            Icon(icon, size: 20, color: Colors.green.shade800),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),

    // Content Presenter Card.
    // Wraps the main textual body inside an isolated visual card container
    // with standard architectural padding constraints.
        Card(
          margin: const EdgeInsets.only(top: 8, bottom: 16),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(content, style: const TextStyle(color: Colors.grey)),
          ),
        ),
      ],
    );
  }
}