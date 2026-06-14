import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/constants.dart';

class PlantApiService {
  final Dio _dio = Dio();

  // Sends an image to the Plant.id API and returns diagnosis results
  Future<Map<String, dynamic>?> diagnosePlant({
    required File imageFile,
    required List<String> symptoms,
  }) async {
    try {
      // Converts the selected image into Base64 format for API transmission
      final List<int> imageBytes = await imageFile.readAsBytes();
      final String base64Image = base64Encode(imageBytes);

      // Builds the request payload including image and optional symptom data
      final Map<String, dynamic> requestData = {
        "images": ["data:image/jpeg;base64,$base64Image"],
        "health": "only",
        "latitude": 41.0082,
        "longitude": 28.9784,
        if (symptoms.isNotEmpty) "similar_images": true,
      };

      final response = await _dio.post(
        "${AppConstants.plantIdBaseUrl}/identification",
        data: requestData,
        queryParameters: {
          "details": "description,treatment,cause,classification,common_names",
          if (symptoms.isNotEmpty) "symptoms": "true",
        },
        options: Options(
          headers: {
            "Api-Key": AppConstants.plantIdApiKey,
            "Content-Type": "application/json",
          },

          // Accepts all responses below server-error range for custom handling
          validateStatus: (status) => status != null && status < 500,
        ),
      );

      // Diagnostic logging used during API response analysis
      debugPrint("━━━ Plant.id Response ━━━");
      debugPrint("Status: ${response.statusCode}");
      debugPrint("Body  : ${response.data}");

      if (response.data is Map) {
        final topKeys = (response.data as Map).keys.toList();
        debugPrint("🔑 Top-level keys: $topKeys");

        if (response.data['result'] != null) {
          final resultKeys = (response.data['result'] as Map).keys.toList();
          debugPrint("🔑 result keys: $resultKeys");
        }
      }
      debugPrint("━━━━━━━━━━━━━━━━━━━━━━━━");

      // Returns diagnosis data when the request succeeds
      if (response.statusCode == 200 || response.statusCode == 201) {
        if (response.data == null) {
          debugPrint("❌ response.data is null");
          return null;
        }

        return response.data as Map<String, dynamic>;
      } else {
        debugPrint("❌ Error ${response.statusCode}: ${response.data}");
        return null;
      }
    }

    // Handles API and network-related exceptions
    on DioException catch (e) {
      debugPrint("❌ DioException: ${e.message}");
      debugPrint("❌ DioException response: ${e.response?.data}");
      return null;
    }

    // Handles unexpected runtime exceptions
    catch (e) {
      debugPrint("❌ Unexpected error: $e");
      return null;
    }
  }
}