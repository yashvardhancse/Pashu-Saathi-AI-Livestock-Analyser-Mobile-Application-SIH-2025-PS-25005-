import 'package:flutter/material.dart';
import '../models/animal_classification.dart';

/// Widget displaying animal physical characteristics
/// Shows body length, height at withers, and other measurements
class CharacteristicsCard extends StatelessWidget {
  final AnimalCharacteristics characteristics;

  const CharacteristicsCard({
    super.key,
    required this.characteristics,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Body measurements row
          Row(
            children: [
              Expanded(
                child: _buildMeasurementItem(
                  'Body Length',
                  '${characteristics.bodyLength.toInt()} cm',
                  Icons.straighten,
                  const Color(0xFF2196F3),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildMeasurementItem(
                  'Height at Withers',
                  '${characteristics.heightAtWithers.toInt()} cm',
                  Icons.height,
                  const Color(0xFF4CAF50),
                ),
              ),
            ],
          ),
          
          // Additional characteristics if available
          if (characteristics.weight != null || characteristics.breed != null) ...[
            const SizedBox(height: 16),
            const Divider(color: Colors.grey, thickness: 0.5),
            const SizedBox(height: 16),
            
            // Weight and breed row
            Row(
              children: [
                if (characteristics.weight != null)
                  Expanded(
                    child: _buildMeasurementItem(
                      'Estimated Weight',
                      '${characteristics.weight!.toInt()} kg',
                      Icons.monitor_weight,
                      const Color(0xFFFF9800),
                    ),
                  ),
                if (characteristics.weight != null && characteristics.breed != null)
                  const SizedBox(width: 16),
                if (characteristics.breed != null)
                  Expanded(
                    child: _buildMeasurementItem(
                      'Breed',
                      characteristics.breed!,
                      Icons.pets,
                      const Color(0xFF9C27B0),
                    ),
                  ),
              ],
            ),
          ],
          
          const SizedBox(height: 16),
          
          // Additional info note
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.blue[200]!, width: 1),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: Colors.blue[700],
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Measurements are AI-estimated based on image analysis',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blue[700],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Build individual measurement item
  Widget _buildMeasurementItem(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: color,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: color.withOpacity(0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
