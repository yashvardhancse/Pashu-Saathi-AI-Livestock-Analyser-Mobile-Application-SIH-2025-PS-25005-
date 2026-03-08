/// Model class representing animal classification results
/// Contains prediction data and animal characteristics
class AnimalClassification {
  final String imagePath;
  final AnimalType predictedType;
  final double confidence;
  final AnimalCharacteristics characteristics;
  final CattleEvaluation cattleEvaluation; // New detailed evaluation
  final DateTime timestamp;

  AnimalClassification({
    required this.imagePath,
    required this.predictedType,
    required this.confidence,
    required this.characteristics,
    required this.cattleEvaluation,
    required this.timestamp,
  });

  /// Create a copy of this classification with updated values
  AnimalClassification copyWith({
    String? imagePath,
    AnimalType? predictedType,
    double? confidence,
    AnimalCharacteristics? characteristics,
    CattleEvaluation? cattleEvaluation,
    DateTime? timestamp,
  }) {
    return AnimalClassification(
      imagePath: imagePath ?? this.imagePath,
      predictedType: predictedType ?? this.predictedType,
      confidence: confidence ?? this.confidence,
      characteristics: characteristics ?? this.characteristics,
      cattleEvaluation: cattleEvaluation ?? this.cattleEvaluation,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  /// Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'imagePath': imagePath,
      'predictedType': predictedType.toString(),
      'confidence': confidence,
      'characteristics': characteristics.toJson(),
      'cattleEvaluation': cattleEvaluation.toJson(),
      'timestamp': timestamp.toIso8601String(),
    };
  }

  /// Create from JSON
  factory AnimalClassification.fromJson(Map<String, dynamic> json) {
    return AnimalClassification(
      imagePath: json['imagePath'],
      predictedType: AnimalType.values.firstWhere(
        (type) => type.toString() == json['predictedType'],
      ),
      confidence: json['confidence'].toDouble(),
      characteristics: AnimalCharacteristics.fromJson(json['characteristics']),
      cattleEvaluation: CattleEvaluation.fromJson(json['cattleEvaluation']),
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}

/// Enum representing different animal types for classification
enum AnimalType {
  dairy,
  beef,
  work,
  dualPurpose;

  /// Get display name for the animal type
  String get displayName {
    switch (this) {
      case AnimalType.dairy:
        return 'Dairy';
      case AnimalType.beef:
        return 'Beef';
      case AnimalType.work:
        return 'Work';
      case AnimalType.dualPurpose:
        return 'Dual Purpose';
    }
  }

  /// Get icon name for the animal type
  String get iconName {
    switch (this) {
      case AnimalType.dairy:
        return 'dairy_icon';
      case AnimalType.beef:
        return 'beef_icon';
      case AnimalType.work:
        return 'work_icon';
      case AnimalType.dualPurpose:
        return 'dual_purpose_icon';
    }
  }

  /// Get color associated with the animal type
  String get colorHex {
    switch (this) {
      case AnimalType.dairy:
        return '#4CAF50'; // Green
      case AnimalType.beef:
        return '#FF5722'; // Red-orange
      case AnimalType.work:
        return '#2196F3'; // Blue
      case AnimalType.dualPurpose:
        return '#9C27B0'; // Purple
    }
  }
}

/// Enum representing different evaluation categories for cattle assessment
enum EvaluationCategory {
  dairyStrength,
  rump,
  feetAndLegs,
  udder,
  general;

  /// Get display name for the evaluation category
  String get displayName {
    switch (this) {
      case EvaluationCategory.dairyStrength:
        return 'Dairy Strength';
      case EvaluationCategory.rump:
        return 'Rump';
      case EvaluationCategory.feetAndLegs:
        return 'Feet & Legs';
      case EvaluationCategory.udder:
        return 'Udder';
      case EvaluationCategory.general:
        return 'General';
    }
  }

  /// Get color associated with the evaluation category
  String get colorHex {
    switch (this) {
      case EvaluationCategory.dairyStrength:
        return '#4CAF50'; // Green
      case EvaluationCategory.rump:
        return '#FF9800'; // Orange
      case EvaluationCategory.feetAndLegs:
        return '#2196F3'; // Blue
      case EvaluationCategory.udder:
        return '#E91E63'; // Pink
      case EvaluationCategory.general:
        return '#9C27B0'; // Purple
    }
  }
}

/// Model class for animal physical characteristics
class AnimalCharacteristics {
  final double bodyLength; // in cm
  final double heightAtWithers; // in cm
  final double? weight; // in kg (optional)
  final String? breed; // optional breed information

  AnimalCharacteristics({
    required this.bodyLength,
    required this.heightAtWithers,
    this.weight,
    this.breed,
  });

  /// Create a copy with updated values
  AnimalCharacteristics copyWith({
    double? bodyLength,
    double? heightAtWithers,
    double? weight,
    String? breed,
  }) {
    return AnimalCharacteristics(
      bodyLength: bodyLength ?? this.bodyLength,
      heightAtWithers: heightAtWithers ?? this.heightAtWithers,
      weight: weight ?? this.weight,
      breed: breed ?? this.breed,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'bodyLength': bodyLength,
      'heightAtWithers': heightAtWithers,
      'weight': weight,
      'breed': breed,
    };
  }

  /// Create from JSON
  factory AnimalCharacteristics.fromJson(Map<String, dynamic> json) {
    return AnimalCharacteristics(
      bodyLength: json['bodyLength'].toDouble(),
      heightAtWithers: json['heightAtWithers'].toDouble(),
      weight: json['weight']?.toDouble(),
      breed: json['breed'],
    );
  }
}

/// Model class for detailed cattle evaluation traits
class CattleEvaluation {
  final DairyStrengthTraits dairyStrength;
  final RumpTraits rump;
  final FeetAndLegsTraits feetAndLegs;
  final UdderTraits udder;
  final GeneralTraits general;

  CattleEvaluation({
    required this.dairyStrength,
    required this.rump,
    required this.feetAndLegs,
    required this.udder,
    required this.general,
  });

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'dairyStrength': dairyStrength.toJson(),
      'rump': rump.toJson(),
      'feetAndLegs': feetAndLegs.toJson(),
      'udder': udder.toJson(),
      'general': general.toJson(),
    };
  }

  /// Create from JSON
  factory CattleEvaluation.fromJson(Map<String, dynamic> json) {
    return CattleEvaluation(
      dairyStrength: DairyStrengthTraits.fromJson(json['dairyStrength']),
      rump: RumpTraits.fromJson(json['rump']),
      feetAndLegs: FeetAndLegsTraits.fromJson(json['feetAndLegs']),
      udder: UdderTraits.fromJson(json['udder']),
      general: GeneralTraits.fromJson(json['general']),
    );
  }
}

/// Dairy Strength evaluation traits
class DairyStrengthTraits {
  final double stature; // Estatura
  final double heartGirth; // Perímetro torácico
  final double bodyLength; // Longitud del cuerpo
  final double bodyDepth; // Profundidad corporal
  final double angularity; // Angulosidad

  DairyStrengthTraits({
    required this.stature,
    required this.heartGirth,
    required this.bodyLength,
    required this.bodyDepth,
    required this.angularity,
  });

  Map<String, dynamic> toJson() {
    return {
      'stature': stature,
      'heartGirth': heartGirth,
      'bodyLength': bodyLength,
      'bodyDepth': bodyDepth,
      'angularity': angularity,
    };
  }

  factory DairyStrengthTraits.fromJson(Map<String, dynamic> json) {
    return DairyStrengthTraits(
      stature: json['stature'].toDouble(),
      heartGirth: json['heartGirth'].toDouble(),
      bodyLength: json['bodyLength'].toDouble(),
      bodyDepth: json['bodyDepth'].toDouble(),
      angularity: json['angularity'].toDouble(),
    );
  }
}

/// Rump evaluation traits
class RumpTraits {
  final double rumpAngle; // Ángulo de la grupa
  final double rumpWidth; // Anchura de la grupa

  RumpTraits({
    required this.rumpAngle,
    required this.rumpWidth,
  });

  Map<String, dynamic> toJson() {
    return {
      'rumpAngle': rumpAngle,
      'rumpWidth': rumpWidth,
    };
  }

  factory RumpTraits.fromJson(Map<String, dynamic> json) {
    return RumpTraits(
      rumpAngle: json['rumpAngle'].toDouble(),
      rumpWidth: json['rumpWidth'].toDouble(),
    );
  }
}

/// Feet and Legs evaluation traits
class FeetAndLegsTraits {
  final double rearLegsSet; // Conformación patas traseras
  final double rearLegsRearView; // Vista trasera de patas
  final double footAngle; // Ángulo de la pezuña

  FeetAndLegsTraits({
    required this.rearLegsSet,
    required this.rearLegsRearView,
    required this.footAngle,
  });

  Map<String, dynamic> toJson() {
    return {
      'rearLegsSet': rearLegsSet,
      'rearLegsRearView': rearLegsRearView,
      'footAngle': footAngle,
    };
  }

  factory FeetAndLegsTraits.fromJson(Map<String, dynamic> json) {
    return FeetAndLegsTraits(
      rearLegsSet: json['rearLegsSet'].toDouble(),
      rearLegsRearView: json['rearLegsRearView'].toDouble(),
      footAngle: json['footAngle'].toDouble(),
    );
  }
}

/// Udder evaluation traits
class UdderTraits {
  final double foreUdderAttachment; // Inserción de ubre delantera
  final double rearUdderHeight; // Altura de ubre trasera
  final double centralLigament; // Ligamento central
  final double udderDepth; // Profundidad de ubre
  final double frontTeatPlacement; // Colocación de pezones delanteros
  final double teatLength; // Longitud de pezones
  final double rearTeatPlacement; // Colocación de pezones traseros
  final double rearUdderWidth; // Anchura de ubre trasera
  final double teatThickness; // Grosor de pezones

  UdderTraits({
    required this.foreUdderAttachment,
    required this.rearUdderHeight,
    required this.centralLigament,
    required this.udderDepth,
    required this.frontTeatPlacement,
    required this.teatLength,
    required this.rearTeatPlacement,
    required this.rearUdderWidth,
    required this.teatThickness,
  });

  Map<String, dynamic> toJson() {
    return {
      'foreUdderAttachment': foreUdderAttachment,
      'rearUdderHeight': rearUdderHeight,
      'centralLigament': centralLigament,
      'udderDepth': udderDepth,
      'frontTeatPlacement': frontTeatPlacement,
      'teatLength': teatLength,
      'rearTeatPlacement': rearTeatPlacement,
      'rearUdderWidth': rearUdderWidth,
      'teatThickness': teatThickness,
    };
  }

  factory UdderTraits.fromJson(Map<String, dynamic> json) {
    return UdderTraits(
      foreUdderAttachment: json['foreUdderAttachment'].toDouble(),
      rearUdderHeight: json['rearUdderHeight'].toDouble(),
      centralLigament: json['centralLigament'].toDouble(),
      udderDepth: json['udderDepth'].toDouble(),
      frontTeatPlacement: json['frontTeatPlacement'].toDouble(),
      teatLength: json['teatLength'].toDouble(),
      rearTeatPlacement: json['rearTeatPlacement'].toDouble(),
      rearUdderWidth: json['rearUdderWidth'].toDouble(),
      teatThickness: json['teatThickness'].toDouble(),
    );
  }
}

/// General evaluation traits
class GeneralTraits {
  final double bodyConditionScore; // Condición corporal

  GeneralTraits({
    required this.bodyConditionScore,
  });

  Map<String, dynamic> toJson() {
    return {
      'bodyConditionScore': bodyConditionScore,
    };
  }

  factory GeneralTraits.fromJson(Map<String, dynamic> json) {
    return GeneralTraits(
      bodyConditionScore: json['bodyConditionScore'].toDouble(),
    );
  }
}

/// Mock classification service for demonstration
/// In a real app, this would connect to an AI/ML service
class MockClassificationService {
  /// Simulate animal classification
  /// Returns mock results based on the image
  static Future<AnimalClassification> classifyAnimal(String imagePath) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Mock classification results
    final random = DateTime.now().millisecondsSinceEpoch % 4;
    final animalType = AnimalType.values[random];
    
    return AnimalClassification(
      imagePath: imagePath,
      predictedType: animalType,
      confidence: 0.85 + (random * 0.03), // Mock confidence between 85-97%
      characteristics: AnimalCharacteristics(
        bodyLength: 145.0 + (random * 10), // Mock body length
        heightAtWithers: 125.0 + (random * 15), // Mock height
        weight: 450.0 + (random * 50), // Mock weight
        breed: _getMockBreed(animalType),
      ),
      cattleEvaluation: _getMockCattleEvaluation(random),
      timestamp: DateTime.now(),
    );
  }

  /// Get mock breed name based on animal type
  static String _getMockBreed(AnimalType type) {
    switch (type) {
      case AnimalType.dairy:
        return 'Holstein Friesian';
      case AnimalType.beef:
        return 'Angus';
      case AnimalType.work:
        return 'Brahman';
      case AnimalType.dualPurpose:
        return 'Simmental';
    }
  }

  /// Generate mock cattle evaluation data
  static CattleEvaluation _getMockCattleEvaluation(int random) {
    // Generate mock scores between 1-9 (typical cattle evaluation scale)
    double baseScore = 5.0;
    
    return CattleEvaluation(
      dairyStrength: DairyStrengthTraits(
        stature: baseScore + (random % 3) - 1.0, // 4-7 range
        heartGirth: baseScore + (random % 4) - 2.0, // 3-7 range
        bodyLength: baseScore + (random % 3) - 1.0,
        bodyDepth: baseScore + (random % 4) - 2.0,
        angularity: baseScore + (random % 3) - 1.0,
      ),
      rump: RumpTraits(
        rumpAngle: baseScore + (random % 3) - 1.0,
        rumpWidth: baseScore + (random % 4) - 2.0,
      ),
      feetAndLegs: FeetAndLegsTraits(
        rearLegsSet: baseScore + (random % 3) - 1.0,
        rearLegsRearView: baseScore + (random % 4) - 2.0,
        footAngle: baseScore + (random % 3) - 1.0,
      ),
      udder: UdderTraits(
        foreUdderAttachment: baseScore + (random % 3) - 1.0,
        rearUdderHeight: baseScore + (random % 4) - 2.0,
        centralLigament: baseScore + (random % 3) - 1.0,
        udderDepth: baseScore + (random % 4) - 2.0,
        frontTeatPlacement: baseScore + (random % 3) - 1.0,
        teatLength: baseScore + (random % 4) - 2.0,
        rearTeatPlacement: baseScore + (random % 3) - 1.0,
        rearUdderWidth: baseScore + (random % 4) - 2.0,
        teatThickness: baseScore + (random % 3) - 1.0,
      ),
      general: GeneralTraits(
        bodyConditionScore: baseScore + (random % 3) - 1.0,
      ),
    );
  }
}
