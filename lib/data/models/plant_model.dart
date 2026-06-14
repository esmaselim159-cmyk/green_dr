class PlantModel {
  /// Optional primary key (used in SQLite or local DB)
  final int? id;

  /// Basic plant metadata
  final String name;
  final String species;

  /// Core descriptive fields used in UI and Wikipedia/API results
  final String description;

  /// Plant health / AI classification outputs
  final String disease;
  final String treatment;

  /// Preventive care information (default provided for safety)
  final String prevention;

  /// Local or remote image reference path/URL
  final String imagePath;

  /// Environmental conditions for plant growth
  final String temperature;
  final String light;
  final String watering;

  /// Risk flag (e.g., toxic plant detection)
  final bool isDangerous;

  /// AI confidence score (0.0 - 1.0 range typically)
  final double confidence;

  PlantModel({
    this.id,
    required this.name,
    required this.species,
    required this.description,
    required this.disease,
    required this.treatment,

    /// Default value ensures backward compatibility with older data
    this.prevention = 'No prevention information available.',

    required this.imagePath,
    required this.temperature,
    required this.light,
    required this.watering,

    /// Safe default values for optional AI-related fields
    this.isDangerous = false,
    this.confidence = 0.0,
  });

  /// Converts object → Map for database storage (serialization layer)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'species': species,
      'description': description,
      'disease': disease,
      'treatment': treatment,
      'prevention': prevention,
      'imagePath': imagePath,
      'temperature': temperature,
      'light': light,
      'watering': watering,

      /// SQLite does not support boolean → stored as integer
      'isDangerous': isDangerous ? 1 : 0,

      'confidence': confidence,
    };
  }

  /// Factory constructor: Map → Object (deserialization layer)
  factory PlantModel.fromMap(Map<String, dynamic> map) {
    return PlantModel(
      id: map['id'],
      name: map['name'] ?? '',
      species: map['species'] ?? '',
      description: map['description'] ?? '',
      disease: map['disease'] ?? '',
      treatment: map['treatment'] ?? '',
      prevention:
      map['prevention'] ?? 'No prevention information available.',
      imagePath: map['imagePath'] ?? '',
      temperature: map['temperature'] ?? '',
      light: map['light'] ?? '',
      watering: map['watering'] ?? '',

      /// Robust parsing for mixed-type database values
      isDangerous:
      map['isDangerous'] == 1 || map['isDangerous'] == true,

      /// Safe numeric conversion with null protection
      confidence: (map['confidence'] as num?)?.toDouble() ?? 0.0,
    );
  }
}