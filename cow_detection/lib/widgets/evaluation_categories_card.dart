import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../models/animal_classification.dart';

/// Widget displaying evaluation categories for cattle assessment
/// Shows 5 categories in a single horizontal scrollable line
class EvaluationCategoriesCard extends StatefulWidget {
  final AnimalClassification classification;

  const EvaluationCategoriesCard({
    super.key, 
    required this.classification,
  });

  @override
  State<EvaluationCategoriesCard> createState() => _EvaluationCategoriesCardState();
}

class _EvaluationCategoriesCardState extends State<EvaluationCategoriesCard> {
  EvaluationCategory? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Horizontal scrollable categories
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: EvaluationCategory.values.length,
            itemBuilder: (context, index) {
              final category = EvaluationCategory.values[index];
              final isSelected = selectedCategory == category;
              return Padding(
                padding: EdgeInsets.only(
                  left: index == 0 ? 0 : 8,
                  right: index == EvaluationCategory.values.length - 1 ? 0 : 8,
                ),
                child: _buildCategoryIcon(category, isSelected),
              );
            },
          ),
        ),


        const SizedBox(height: 16),

        // Expandable detailed information
        if (selectedCategory != null) ...[
          _buildDetailedInformation(selectedCategory!),
        ],
      ],
    );
  }

  /// Build individual evaluation category icon with tap functionality
  Widget _buildCategoryIcon(EvaluationCategory category, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          // Toggle selection - if same category is tapped, deselect it
          selectedCategory = selectedCategory == category ? null : category;
        });
      },
      child: Container(
        width: 80,
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          color: isSelected ? _getCategoryColor(category) : Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? _getCategoryColor(category) : Colors.grey[300]!,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(
              _getCategoryIconData(category),
              color: isSelected ? Colors.white : Colors.grey[600],
              size: 20,
            ),
            const SizedBox(height: 4),
            Text(
              category.displayName,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : Colors.grey[700],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  /// Get icon data for evaluation category - cattle-specific icons
  IconData _getCategoryIconData(EvaluationCategory category) {
    switch (category) {
      case EvaluationCategory.dairyStrength:
        // Represents body strength and dairy frame
        return FontAwesomeIcons.dumbbell;
      case EvaluationCategory.rump:
        // Represents the rump/hip area of cattle
        return FontAwesomeIcons.cow;
      case EvaluationCategory.feetAndLegs:
        // Represents legs and mobility
        return FontAwesomeIcons.shoePrints;
      case EvaluationCategory.udder:
        // Represents milk production and udder
        return FontAwesomeIcons.droplet;
      case EvaluationCategory.general:
        // Represents overall body condition
        return FontAwesomeIcons.clipboardCheck;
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

  /// Build detailed information section for selected category
  Widget _buildDetailedInformation(EvaluationCategory category) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category header
          Row(
            children: [
              FaIcon(
                _getCategoryIconData(category),
                color: _getCategoryColor(category),
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                category.displayName,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: _getCategoryColor(category),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Trait details based on category
          _buildTraitDetails(category),
        ],
      ),
    );
  }

  /// Build trait details based on the selected category
  Widget _buildTraitDetails(EvaluationCategory category) {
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
    final traits = widget.classification.cattleEvaluation.dairyStrength;
    return Column(
      children: [
        _buildTraitRow('Stature', traits.stature),
        _buildTraitRow('Heart Girth', traits.heartGirth),
        _buildTraitRow('Body Length', traits.bodyLength),
        _buildTraitRow('Body Depth', traits.bodyDepth),
        _buildTraitRow('Angularity', traits.angularity),
      ],
    );
  }

  /// Build Rump traits display
  Widget _buildRumpTraits() {
    final traits = widget.classification.cattleEvaluation.rump;
    return Column(
      children: [
        _buildTraitRow('Rump Angle', traits.rumpAngle),
        _buildTraitRow('Rump Width', traits.rumpWidth),
      ],
    );
  }

  /// Build Feet and Legs traits display
  Widget _buildFeetAndLegsTraits() {
    final traits = widget.classification.cattleEvaluation.feetAndLegs;
    return Column(
      children: [
        _buildTraitRow('Rear Legs Set', traits.rearLegsSet),
        _buildTraitRow('Rear Legs Rear View', traits.rearLegsRearView),
        _buildTraitRow('Foot Angle', traits.footAngle),
      ],
    );
  }

  /// Build Udder traits display
  Widget _buildUdderTraits() {
    final traits = widget.classification.cattleEvaluation.udder;
    return Column(
      children: [
        _buildTraitRow('Fore Udder Attachment', traits.foreUdderAttachment),
        _buildTraitRow('Rear Udder Height', traits.rearUdderHeight),
        _buildTraitRow('Central Ligament', traits.centralLigament),
        _buildTraitRow('Udder Depth', traits.udderDepth),
        _buildTraitRow('Front Teat Placement', traits.frontTeatPlacement),
        _buildTraitRow('Teat Length', traits.teatLength),
        _buildTraitRow('Rear Teat Placement', traits.rearTeatPlacement),
        _buildTraitRow('Rear Udder Width', traits.rearUdderWidth),
        _buildTraitRow('Teat Thickness', traits.teatThickness),
      ],
    );
  }

  /// Build General traits display
  Widget _buildGeneralTraits() {
    final traits = widget.classification.cattleEvaluation.general;
    return Column(
      children: [
        _buildTraitRow('Body Condition Score', traits.bodyConditionScore),
      ],
    );
  }

  /// Build individual trait row with score
  Widget _buildTraitRow(String traitName, double score) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              traitName,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: _getScoreColor(score),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              score.toStringAsFixed(1),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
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
}
