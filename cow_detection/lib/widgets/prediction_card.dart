import 'package:flutter/material.dart';
import '../models/animal_classification.dart';

/// Widget displaying prediction results with animal type icons
/// Matches the design from the Pashu Saathi app screenshot
class PredictionCard extends StatelessWidget {
  final AnimalClassification classification;

  const PredictionCard({super.key, required this.classification});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Animal type icons row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children:
              AnimalType.values.map((type) {
                final isSelected = type == classification.predictedType;
                return _buildAnimalTypeIcon(type, isSelected);
              }).toList(),
        ),

        const SizedBox(height: 20),

        // Confidence indicator
        _buildConfidenceIndicator(),
      ],
    );
  }

  /// Build individual animal type icon
  Widget _buildAnimalTypeIcon(AnimalType type, bool isSelected) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: isSelected ? _getTypeColor(type) : Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
            border:
                isSelected
                    ? Border.all(color: _getTypeColor(type), width: 2)
                    : Border.all(color: Colors.grey[300]!, width: 1),
          ),
          child: Center(child: _getTypeIcon(type, isSelected)),
        ),
        const SizedBox(height: 8),
        Text(
          type.displayName,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? _getTypeColor(type) : Colors.black54,
          ),
        ),
      ],
    );
  }

  /// Build confidence indicator
  Widget _buildConfidenceIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Body Length    152 cm',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black45,
          ),
        ),
        const Text(
          'Height at Withers    135 cm',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black45,
          ),
        ),
      ],
    );
  }

  /// Get icon for animal type
  Widget _getTypeIcon(AnimalType type, bool isSelected) {
    final color = isSelected ? Colors.white : Colors.grey[600];

    switch (type) {
      case AnimalType.dairy:
        return Image.asset(
          'assets/icons/cowIcon.png',
          // color: color,
          width: 35,
          height: 35,
        );
      //Icon(Icons.local_drink, color: color, size: 28);
      case AnimalType.beef:
        return Image.asset(
          'assets/icons/beefIcon.png',
          // color: color,
          width: 40,
          height: 40,
        );//Icon(Icons.restaurant, color: color, size: 28);
      case AnimalType.work:
        return Icon(Icons.agriculture, color: color, size: 28);
      case AnimalType.dualPurpose:
        return Image.asset(
          'assets/icons/cowIcon.png',
          // color: color,
          width: 35,
          height: 35,
        );
    }
  }

  /// Get color for animal type
  Color _getTypeColor(AnimalType type) {
    switch (type) {
      case AnimalType.dairy:
        return const Color(0xFF4CAF50); // Green
      case AnimalType.beef:
        return const Color(0xFFFF5722); // Red-orange
      case AnimalType.work:
        return const Color(0xFF2196F3); // Blue
      case AnimalType.dualPurpose:
        return const Color(0xFF9C27B0); // Purple
    }
  }

  /// Get color based on confidence level
  Color _getConfidenceColor(double confidence) {
    if (confidence >= 0.8) {
      return const Color(0xFF4CAF50); // Green for high confidence
    } else if (confidence >= 0.6) {
      return const Color(0xFFFF9800); // Orange for medium confidence
    } else {
      return const Color(0xFFFF5722); // Red for low confidence
    }
  }
}
