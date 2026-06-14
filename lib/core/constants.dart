import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryGreen = Color(0xFF2D6A4F);
  static const Color secondaryGreen = Color(0xFF40916C);
  static const Color backgroundLight = Color(0xFFF8F9FA);
  static const Color textGrey = Color(0xFF6C757D);
}

class AppConstants {
  // Authentication token used to sign requests sent to the Plant.id engine
  static const String plantIdApiKey = "VIyjNpedHHQ1ONlDPMf5vZ9Uxttm3Kkytdx8VxgPQfpwCWcYz9";

  // Base endpoint URI hosting global network service queries
  static const String plantIdBaseUrl = "https://plant.id/api/v3";

  // Direct target endpoint responsible for managing automated machine-learning health diagnostics
  static const String plantIdHealthUrl = "https://plant.id/api/v3/health_assessment";
}