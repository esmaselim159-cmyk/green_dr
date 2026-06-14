import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:green_dr/data/models/plant_model.dart';

class WikipediaService {
  final Dio _dio = Dio();

  // Fetches plant-related data from Wikipedia API based on search query
  Future<List<PlantModel>> searchPlantsFromWikipedia(String query) async {
    if (query.isEmpty) return [];

    try {
      final String url = "https://en.wikipedia.org/w/api.php";

      // Refines query to improve relevance of botanical results
      final String refinedQuery = "$query plant";

      final response = await _dio.get(url, queryParameters: {
        "action": "query",
        "format": "json",
        "prop": "pageimages|extracts",
        "generator": "search",
        "gsrsearch": refinedQuery,
        "piprop": "thumbnail",
        "pithumbsize": 400,
        "exintro": 1,
        "explaintext": 1,
        "exlimit": "max",
      });

      if (response.statusCode == 200 && response.data != null) {
        final data = response.data;

        if (data['query'] != null && data['query']['pages'] != null) {
          final Map<String, dynamic> pagesMap = data['query']['pages'];
          List<PlantModel> wikipediaResults = [];

          pagesMap.forEach((key, value) {
            final String title = value['title'] ?? 'Unknown Plant';
            final String extract = value['extract'] ?? '';

            // Filters out irrelevant Wikipedia disambiguation pages
            if (title.toLowerCase().contains("disambiguation") ||
                extract.toLowerCase().contains("may refer to")) {
              return;
            }

            // Uses thumbnail image if available, otherwise fallback image
            String imageUrl =
                'https://images.unsplash.com/photo-1463936575829-25148e1db1b8?q=80&w=500';

            if (value['thumbnail'] != null &&
                value['thumbnail']['source'] != null) {
              imageUrl = value['thumbnail']['source'];
            }

            wikipediaResults.add(
              PlantModel(
                name: title,
                species: 'Wikipedia Botanical Result',
                description: extract.isEmpty
                    ? 'No description available'
                    : extract,
                disease: 'Unknown (Wikipedia Data)',
                treatment: 'Not applicable',
                prevention: 'Not available',
                imagePath: imageUrl,
                temperature: 'N/A',
                light: 'Varies',
                watering: 'Refer to source',
                isDangerous: false,
                confidence: 0.0,
              ),
            );
          });

          return wikipediaResults;
        }
      }

      return [];
    } catch (e) {
      debugPrint("Error fetching data from Wikipedia: $e");
      return [];
    }
  }
}