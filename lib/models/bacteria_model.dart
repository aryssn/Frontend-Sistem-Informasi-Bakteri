class Bacteria {
  final int id;
  final String name;
  final String scientificName;
  final String description;
  final String bacteriaType;
  final String shape;
  final String habitat;
  final String? benefit;
  final String? disease;
  final String? prevention;
  final String? imageUrl;
  final String? funFact;
  final DateTime createdAt;
  final DateTime updatedAt;

  Bacteria({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.description,
    required this.bacteriaType,
    required this.shape,
    required this.habitat,
    this.benefit,
    this.disease,
    this.prevention,
    this.imageUrl,
    this.funFact,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Bacteria.fromJson(Map<String, dynamic> json) {
    return Bacteria(
      id: json['id'],
      name: json['name'],
      scientificName: json['scientific_name'],
      description: json['description'],
      bacteriaType: json['bacteria_type'],
      shape: json['shape'],
      habitat: json['habitat'],
      benefit: json['benefit'],
      disease: json['disease'],
      prevention: json['prevention'],
      imageUrl: json['image_url'],
      funFact: json['fun_fact'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  String get typeDisplayName {
    return bacteriaType == 'baik' ? 'Bakteri Baik' : 'Bakteri Jahat';
  }

  String get shapeDisplayName {
    switch (shape) {
      case 'bulat':
        return 'Bulat (Coccus)';
      case 'batang':
        return 'Batang (Bacillus)';
      case 'spiral':
        return 'Spiral (Spirillum)';
      default:
        return shape;
    }
  }

  String get emojiForType {
    return bacteriaType == 'baik' ? '😊' : '😈';
  }

  String get emojiForShape {
    switch (shape) {
      case 'bulat':
        return '⭕';
      case 'batang':
        return '〰️';
      case 'spiral':
        return '🌀';
      default:
        return '🔬';
    }
  }
}