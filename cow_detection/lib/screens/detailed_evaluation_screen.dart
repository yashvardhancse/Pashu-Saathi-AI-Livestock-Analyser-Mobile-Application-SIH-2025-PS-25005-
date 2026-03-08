import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../models/animal_classification.dart';

/// Screen showing detailed evaluation traits for a specific category
class DetailedEvaluationScreen extends StatelessWidget {
  final AnimalClassification classification;
  final EvaluationCategory category;

  const DetailedEvaluationScreen({
    super.key,
    required this.classification,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F8F0), // Light green background
      body: SafeArea(
        child: Column(
          children: [
            // Header with back button
            _buildHeader(context),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Small image preview
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: _buildImagePreview(),
                    ),

                    const SizedBox(height: 20),

                    // Detailed evaluation section
                    _buildDetailedEvaluationSection(),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build header with back button and category title
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back button and title
          Row(
            children: [
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back_ios),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  '${category.displayName} Evaluation',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Subtitle
          const Text(
            'Detailed cattle assessment results',
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  /// Build small image preview
  Widget _buildImagePreview() {
    return Container(
      width: double.infinity,
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.file(
          File(classification.imagePath),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[300],
              child: const Center(
                child: Icon(
                  Icons.image_not_supported,
                  size: 32,
                  color: Colors.grey,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// Build detailed evaluation section based on category
  Widget _buildDetailedEvaluationSection() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category header
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: _getCategoryColor(category).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: _getCategoryIcon(category),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                category.displayName,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: _getCategoryColor(category),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Trait details based on category
          _buildTraitDetails(),
        ],
      ),
    );
  }

  /// Build trait details based on the selected category
  Widget _buildTraitDetails() {
    switch (category) {
      case EvaluationCategory.dairyStrength:
        return _buildDairyStrengthTraits();
      case EvaluationCategory.rump:
        return _buildRumpTraits();
      case EvaluationCategory.feetAndLegs:
        return _buildFeetAndLegsTraits();
      case EvaluationCategory.udder:
        return _buildUdderTraits();
      case EvaluationCategory.general:
        return _buildGeneralTraits();
    }
  }

  /// Build Dairy Strength traits display
  Widget _buildDairyStrengthTraits() {
    final traits = classification.cattleEvaluation.dairyStrength;
    return Column(
      children: [
        _buildTraitRow('Stature', traits.stature, 'Overall height and frame size'),
        _buildTraitRow('Heart Girth', traits.heartGirth, 'Chest circumference measurement'),
        _buildTraitRow('Body Length', traits.bodyLength, 'Distance from shoulder to pin bone'),
        _buildTraitRow('Body Depth', traits.bodyDepth, 'Depth of ribbing and body capacity'),
        _buildTraitRow('Angularity', traits.angularity, 'Sharpness and dairy character'),
      ],
    );
  }

  /// Build Rump traits display
  Widget _buildRumpTraits() {
    final traits = classification.cattleEvaluation.rump;
    return Column(
      children: [
        _buildTraitRow('Rump Angle', traits.rumpAngle, 'Slope from hip to pin bone'),
        _buildTraitRow('Rump Width', traits.rumpWidth, 'Width between hip bones'),
      ],
    );
  }

  /// Build Feet and Legs traits display
  Widget _buildFeetAndLegsTraits() {
    final traits = classification.cattleEvaluation.feetAndLegs;
    return Column(
      children: [
        _buildTraitRow('Rear Legs Set', traits.rearLegsSet, 'Rear leg placement and angle'),
        _buildTraitRow('Rear Legs Rear View', traits.rearLegsRearView, 'Straightness when viewed from behind'),
        _buildTraitRow('Foot Angle', traits.footAngle, 'Angle and steepness of hooves'),
      ],
    );
  }

  /// Build Udder traits display
  Widget _buildUdderTraits() {
    final traits = classification.cattleEvaluation.udder;
    return Column(
      children: [
        _buildTraitRow('Fore Udder Attachment', traits.foreUdderAttachment, 'Front udder attachment strength'),
        _buildTraitRow('Rear Udder Height', traits.rearUdderHeight, 'Height of rear udder attachment'),
        _buildTraitRow('Central Ligament', traits.centralLigament, 'Udder support and cleft definition'),
        _buildTraitRow('Udder Depth', traits.udderDepth, 'Distance from udder floor to hock'),
        _buildTraitRow('Front Teat Placement', traits.frontTeatPlacement, 'Position of front teats'),
        _buildTraitRow('Teat Length', traits.teatLength, 'Length of teats'),
        _buildTraitRow('Rear Teat Placement', traits.rearTeatPlacement, 'Position of rear teats'),
        _buildTraitRow('Rear Udder Width', traits.rearUdderWidth, 'Width of rear udder'),
        _buildTraitRow('Teat Thickness', traits.teatThickness, 'Diameter of teats'),
      ],
    );
  }

  /// Build General traits display
  Widget _buildGeneralTraits() {
    final traits = classification.cattleEvaluation.general;
    return Column(
      children: [
        _buildTraitRow('Body Condition Score', traits.bodyConditionScore, 'Overall body condition and fat coverage'),
      ],
    );
  }

  /// Build individual trait row with score and description
  Widget _buildTraitRow(String traitName, double score, String description) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Trait name and score
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  traitName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _getScoreColor(score),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  score.toStringAsFixed(1),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Description
          Text(
            description,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              height: 1.3,
            ),
          ),
          const SizedBox(height: 8),
          // Score bar
          _buildScoreBar(score),
        ],
      ),
    );
  }

  /// Build visual score bar (1-9 scale)
  Widget _buildScoreBar(double score) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('1', style: TextStyle(fontSize: 12, color: Colors.grey[500])),
            Text('5', style: TextStyle(fontSize: 12, color: Colors.grey[500])),
            Text('9', style: TextStyle(fontSize: 12, color: Colors.grey[500])),
          ],
        ),
        const SizedBox(height: 4),
        Container(
          height: 6,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(3),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: (score / 9.0).clamp(0.0, 1.0),
            child: Container(
              decoration: BoxDecoration(
                color: _getScoreColor(score),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Get color based on score (1-9 scale)
  Color _getScoreColor(double score) {
    if (score >= 7.0) {
      return const Color(0xFF4CAF50); // Green for high scores
    } else if (score >= 5.0) {
      return const Color(0xFFFF9800); // Orange for medium scores
    } else {
      return const Color(0xFFFF5722); // Red for low scores
    }
  }

  /// Get icon for evaluation category - cattle-specific icons
  Widget _getCategoryIcon(EvaluationCategory category) {
    final color = _getCategoryColor(category);

    switch (category) {
      case EvaluationCategory.dairyStrength:
        return FaIcon(FontAwesomeIcons.dumbbell, color: color, size: 20);
      case EvaluationCategory.rump:
        return FaIcon(FontAwesomeIcons.cow, color: color, size: 20);
      case EvaluationCategory.feetAndLegs:
        return FaIcon(FontAwesomeIcons.shoePrints, color: color, size: 20);
      case EvaluationCategory.udder:
        return FaIcon(FontAwesomeIcons.droplet, color: color, size: 20);
      case EvaluationCategory.general:
        return FaIcon(FontAwesomeIcons.clipboardCheck, color: color, size: 20);
    }
  }

  /// Get color for evaluation category
  Color _getCategoryColor(EvaluationCategory category) {
    switch (category) {
      case EvaluationCategory.dairyStrength:
        return const Color(0xFF4CAF50); // Green
      case EvaluationCategory.rump:
        return const Color(0xFFFF9800); // Orange
      case EvaluationCategory.feetAndLegs:
        return const Color(0xFF2196F3); // Blue
      case EvaluationCategory.udder:
        return const Color(0xFFE91E63); // Pink
      case EvaluationCategory.general:
        return const Color(0xFF9C27B0); // Purple
    }
  }
}
