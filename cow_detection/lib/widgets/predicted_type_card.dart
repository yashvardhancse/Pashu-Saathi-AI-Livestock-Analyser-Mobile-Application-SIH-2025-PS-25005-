import 'package:flutter/material.dart';

/// Enum for cattle types
enum CattleType {
  dairy('Dairy'),
  beef('Beef'),
  work('Work'),
  dualPurpose('Dual\nPurpose');

  const CattleType(this.displayName);
  final String displayName;
}

/// Widget displaying predicted cattle type selection
/// Matches the design shown in the provided image
class PredictedTypeCard extends StatefulWidget {
  final CattleType selectedType;
  final Function(CattleType) onTypeSelected;

  const PredictedTypeCard({
    super.key,
    required this.selectedType,
    required this.onTypeSelected,
  });

  @override
  State<PredictedTypeCard> createState() => _PredictedTypeCardState();
}

class _PredictedTypeCardState extends State<PredictedTypeCard> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Predicted Type:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Powered by AI',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        // Cattle types selection
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: CattleType.values.map((type) {
            return _buildTypeOption(type);
          }).toList(),
        ),
      ],
    );
  }

  /// Build individual cattle type option
  Widget _buildTypeOption(CattleType type) {
    final isSelected = widget.selectedType == type;
    
    return GestureDetector(
      onTap: () => widget.onTypeSelected(type),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF4CAF50) : Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? const Color(0xFF4CAF50) : Colors.grey[300]!,
                width: 2,
              ),
            ),
            child: Center(
              child: _getTypeIcon(type, isSelected),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            type.displayName,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isSelected ? const Color(0xFF4CAF50) : Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  /// Get icon for cattle type
  Widget _getTypeIcon(CattleType type, bool isSelected) {
    switch (type) {
      case CattleType.dairy:
        return Image.asset(
          'assets/icons/cowIcon.png',
          width: 35,
          height: 35,
          // color: isSelected ? Colors.white : Colors.grey[600],
        );
      case CattleType.beef:
        return Image.asset(
          'assets/icons/beefIcon.png',
          width: 35,
          height: 35,
          // color: isSelected ? Colors.white : Colors.grey[600],
        );
      case CattleType.work:
        return Icon(
          Icons.agriculture, // Work/farming icon
          color: isSelected ? Colors.white : Colors.grey[600],
          size: 28,
        );
      case CattleType.dualPurpose:
        return Image.asset(
          'assets/icons/cowIcon.png',
          width: 35,
          height: 35,
          // color: isSelected ? Colors.white : Colors.grey[600],
        );
    }
  }
}
