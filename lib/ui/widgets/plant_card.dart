import 'package:flutter/material.dart';
import '../../data/models/plant_model.dart';

class PlantCard extends StatelessWidget {
  final PlantModel plant;
  final bool isSelected;
  final bool isSelectionMode;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final VoidCallback? onCheckboxChanged;
  final Function(String) onMenuSelected;

  /*
   * Immutable Custom Component Constructor.
   * Promotes loose coupling by delegating state mutations back to the parent state tree.
   */
  const PlantCard({
    super.key,
    required this.plant,
    required this.isSelected,
    required this.isSelectionMode,
    required this.onTap,
    required this.onLongPress,
    this.onCheckboxChanged,
    required this.onMenuSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    /*
     * Gesture Detection Layer.
     * Maps user hardware tap and hold feedback triggers directly to runtime triggers.
     */
    return GestureDetector(
      onLongPress: onLongPress,
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
        decoration: BoxDecoration(
          // Dynamic Style Rebuilding: Adapts visuals dynamically based on selection state
          color: isSelected
              ? theme.colorScheme.primary.withOpacity(0.1)
              : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? theme.colorScheme.primary
                : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.08),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              /*
               * Conditional UI Injection.
               * Evaluates batch processing flags to construct checkboxes only on explicit user request.
               */
              if (isSelectionMode) ...[
                Checkbox(
                  value: isSelected,
                  onChanged: (_) => onCheckboxChanged?.call(),
                  activeColor: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
              ],

              /*
               * Image Loader Layer with Network Resilience.
               * Loads images asynchronously over HTTP and falls back smoothly upon failure.
               */
              /*
               * Image Loader Layer with Network Resilience.
               * Loads images asynchronously over HTTP and falls back smoothly upon failure.
               */
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  plant.imagePath,
                  width: 85,
                  height: 85,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback Widget Strategy preventing breaking UI blocks
                    return Container(
                      width: 85,
                      height: 85,
                      // FIXED: Added missing comma and migrated to the modern withValues() API to prevent color precision loss
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      child: Icon(
                        Icons.yard_outlined,
                        color: theme.colorScheme.primary,
                        size: 30,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 16),

              /*
               * Information Layout Section.
               * Restricts unbound textual rendering using safety parameters (maxLines, overflow).
               */
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      plant.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      plant.species,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      plant.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),

              /*
               * Declarative Popup Context Menu.
               * Standardizes operations targeting single items and returns action signatures as string events.
               */
              PopupMenuButton<String>(
                icon: Icon(
                  Icons.more_vert,
                  color: theme.colorScheme.primary,
                ),
                onSelected: onMenuSelected,
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(Icons.edit, color: Color(0xFF2D6A4F)),
                        SizedBox(width: 10),
                        Text('Edit'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'share',
                    child: Row(
                      children: [
                        Icon(Icons.share, color: Color(0xFF2D6A4F)),
                        SizedBox(width: 10),
                        Text('Share'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'water',
                    child: Row(
                      children: [
                        Icon(Icons.water_drop, color: Color(0xFF2D6A4F)),
                        SizedBox(width: 10),
                        Text('Reset Watering'),
                      ],
                    ),
                  ),
                  const PopupMenuDivider(),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(Icons.delete, color: Colors.red),
                        SizedBox(width: 10),
                        Text('Delete', style: TextStyle(color: Colors.red)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}