import 'package:flutter/material.dart';

class SymptomsSelector extends StatefulWidget {
  final List<String> selectedSymptoms;
  const SymptomsSelector({super.key, required this.selectedSymptoms});

  @override
  State<SymptomsSelector> createState() => _SymptomsSelectorState();
}

class _SymptomsSelectorState extends State<SymptomsSelector> {
  /*
   * Associative Data Mapping.
   * Maps human-readable UI text keys to backend/API compliant database string values.
   */
  final Map<String, String> _symptomsMap = {
    'Yellow Leaves': 'yellow_leaves',
    'Wilted': 'wilted',
    'Falling Leaves': 'falling_leaves',
    'Leaf Holes': 'holes',
    'Brown Spots': 'brown_spots',
    'Root Rot': 'root_rot',
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Icon(Icons.warning_amber_rounded, size: 14, color: Colors.orange.shade400),
        const SizedBox(width: 4),
        const Text('Observed Symptoms (Optional):', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey)),
      ]),
      const SizedBox(height: 8),
      /*
       * Adaptive Flow Layout.
       * Utilizes a Wrap widget to automatically handle multi-row breaking configurations
       * preventing horizontal boundary overflows.
       */
      Wrap(
        spacing: 6, runSpacing: 4,
        /*
         * Functional Array Mapping.
         * Iterates dynamically through collection keys to build reactive choice chips.
         */
        children: _symptomsMap.keys.map((symptom) {
          final val = _symptomsMap[symptom]!;
          // Boolean flag checking reference existence within the state pointer array
          final selected = widget.selectedSymptoms.contains(val);

          return FilterChip(
            label: Text(symptom, style: const TextStyle(fontSize: 11)),
            selected: selected,
            // Migrated to the modern withValues() API to prevent runtime precision loss
            selectedColor: theme.colorScheme.primary.withValues(alpha: 0.4),
            checkmarkColor: theme.colorScheme.primary,
            /*
             * Stateful Collection Mutation Callback.
             * Modifies the shared data reference directly inside the local lifecycle framework.
             */
            onSelected: (v) => setState(() {
              v ? widget.selectedSymptoms.add(val) : widget.selectedSymptoms.remove(val);
            }),
          );
        }).toList(),
      ),
    ]);
  }
}