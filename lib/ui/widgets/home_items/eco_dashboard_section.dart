import 'package:flutter/material.dart';

class EcoDashboardSection extends StatelessWidget {
  const EcoDashboardSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Text(
            'Today\'s Overview',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1B4332),
            ),
          ),
        ),

        /*
         * UI Layout Cross-Axis Alignment Enforcement.
         * IntrinsicHeight calculates the speculative maximum heights of children inside the row
         * to prevent asymmetric sizing across asynchronous rendering steps.
         */
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _buildEcoCard(
                    title: 'Weather & Location',
                    value: 'Istanbul, 24°C',
                    subtitle: 'Mild & optimal growth weather',
                    icon: Icons.thermostat_rounded,
                    iconColor: const Color(0xFFD32F2F),
                    cardColor: const Color(0xFFE8F5E9),
                    onTap: () {
                      debugPrint('Weather card tapped');
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildEcoCard(
                    title: 'Sunlight Exposure',
                    value: 'Bright Light',
                    subtitle: 'Shade sensitive plants today',
                    icon: Icons.wb_sunny_rounded,
                    iconColor: const Color(0xFFF5B041),
                    cardColor: const Color(0xFFFFFDE7),
                    onTap: () {
                      debugPrint('Sunlight card tapped');
                    },
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 10),

        /*
         * Row Structural Cross-Stretch Allocation.
         * Forces the asymmetrical textual content of the neighboring grids to expand equally,
         * resolving multi-line card truncation problems.
         */
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _buildEcoCard(
                    title: 'Watering Reminder',
                    value: 'Check Soil Moisture',
                    subtitle: 'High humidity reduces water need',
                    icon: Icons.water_drop_rounded,
                    iconColor: const Color(0xFF1976D2),
                    cardColor: const Color(0xFFE3F2FD),
                    onTap: () {
                      debugPrint('Watering card tapped');
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildEcoCard(
                    title: 'Diagnosis Status',
                    value: 'Ready to Scan',
                    subtitle: 'Take a snapshot to check health',
                    icon: Icons.camera_alt_rounded,
                    iconColor: const Color(0xFF2E7D32),
                    cardColor: const Color(0xFFF5F5F5),
                    onTap: () {
                      debugPrint('Diagnosis card tapped');
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /*
   * Functional Component Encapsulation.
   * Modularizes dashboard widgets leveraging declarative visual properties.
   */
  Widget _buildEcoCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required Color cardColor,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black12.withValues(alpha: 0.04)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.01),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        /*
         * Native Ink Well Material Feedback Layer.
         * Implements structural ripple ink drops matching the bounds of clipping containers.
         */
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          splashColor: iconColor.withValues(alpha: 0.1),
          highlightColor: iconColor.withValues(alpha: 0.05),
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.black54,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 4),
                        // Normalized Rigid Structural Sizing Constraints for Vectors
                        SizedBox(
                          width: 28,
                          height: 28,
                          child: Icon(
                            icon,
                            color: iconColor,
                            size: 28,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2C3E50),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.black45,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}