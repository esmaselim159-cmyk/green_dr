import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/plant_api_service.dart';

class PlantProvider with ChangeNotifier {
  final PlantApiService _apiService = PlantApiService();

  bool _isLoading = false;
  Map<String, dynamic>? _diagnosisResult;
  String? _errorMessage;
  List<String> _selectedSymptoms = [];

  bool get isLoading => _isLoading;
  Map<String, dynamic>? get diagnosisResult => _diagnosisResult;
  String? get errorMessage => _errorMessage;
  List<String> get selectedSymptoms => _selectedSymptoms;

  // Plant health status from API response
  bool get isHealthy {
    try {
      final binary = _diagnosisResult?['result']?['is_healthy']?['binary'];
      return binary ?? false;
    } catch (_) {
      return false;
    }
  }

  // Converts probability to percentage
  double get healthProbability {
    try {
      final prob = _diagnosisResult?['result']?['is_healthy']?['probability'];
      if (prob == null) return 0.0;
      return (prob as num).toDouble() * 100;
    } catch (_) {
      return 0.0;
    }
  }

  // Returns best matching disease based on symptoms comparison
  Map<String, dynamic>? get topDisease {
    try {
      final suggestions =
      _diagnosisResult?['result']?['disease']?['suggestions'];

      if (suggestions == null || (suggestions as List).isEmpty) return null;

      if (_selectedSymptoms.isEmpty) return suggestions[0];

      final symptomsLower =
      _selectedSymptoms.map((s) => s.toLowerCase()).toList();

      Map<String, dynamic>? bestMatch;
      int bestScore = -1;

      for (final suggestion in suggestions) {
        final s = suggestion as Map<String, dynamic>;
        final name = (s['name'] ?? '').toString().toLowerCase();
        final details = s['details'] as Map<String, dynamic>?;
        final desc = (details?['description'] ?? '').toString().toLowerCase();

        int score = 0;

        for (final symptom in symptomsLower) {
          if (name.contains(symptom) || desc.contains(symptom)) {
            score++;
          }
        }

        if (score > bestScore) {
          bestScore = score;
          bestMatch = s;
        }
      }

      return bestMatch ?? suggestions[0];
    } catch (_) {
      return null;
    }
  }

  // Sends image + symptoms to API and updates state
  Future<bool> checkPlantHealth(
      XFile image,
      List<String> selectedSymptoms,
      ) async {
    _selectedSymptoms = selectedSymptoms;
    _isLoading = true;
    _errorMessage = null;
    _diagnosisResult = null;
    notifyListeners();

    try {
      final File imageFile = File(image.path);

      final result = await _apiService.diagnosePlant(
        imageFile: imageFile,
        symptoms: selectedSymptoms,
      );

      debugPrint("🔍 FULL RESULT: $result");

      if (result != null && result['result'] != null) {
        _diagnosisResult = result;
        _errorMessage = null;
        _isLoading = false;
        notifyListeners();
        return true;
      }

      if (result == null) {
        _errorMessage =
        "Failed to reach server. Check your internet connection.";
      } else {
        _errorMessage =
        "Invalid response received from server. Try again later.";
      }
    } catch (e) {
      debugPrint("❌ checkPlantHealth error: $e");
      _errorMessage = "Unexpected error occurred.";
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  // Resets provider state
  void reset() {
    _isLoading = false;
    _diagnosisResult = null;
    _errorMessage = null;
    _selectedSymptoms = [];
    notifyListeners();
  }
}