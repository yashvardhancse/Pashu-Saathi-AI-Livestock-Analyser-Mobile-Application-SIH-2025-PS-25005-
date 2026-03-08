import 'package:flutter/material.dart';

/// Widget containing action buttons for saving and downloading reports
/// Matches the design from the Pashu Saathi app screenshot
class ActionButtonsRow extends StatelessWidget {
  final VoidCallback onSaveToBPA;
  final VoidCallback onDownloadReport;

  const ActionButtonsRow({
    super.key,
    required this.onSaveToBPA,
    required this.onDownloadReport,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Save to BPA button
        Expanded(
          child: _buildActionButton(
            onPressed: onSaveToBPA,
            label: 'Save to BPA',
            icon: Icons.save_alt,
            backgroundColor: Colors.white,
            foregroundColor: Colors.black87,
            borderColor: Colors.grey[300]!,
          ),
        ),
        
        const SizedBox(width: 12),
        
        // Download PDF Report button
        Expanded(
          child: _buildActionButton(
            onPressed: onDownloadReport,
            label: 'Download PDF Report',
            icon: Icons.download,
            backgroundColor: Colors.white,
            foregroundColor: Colors.black87,
            borderColor: Colors.grey[300]!,
          ),
        ),
      ],
    );
  }

  /// Build individual action button
  Widget _buildActionButton({
    required VoidCallback onPressed,
    required String label,
    required IconData icon,
    required Color backgroundColor,
    required Color foregroundColor,
    required Color borderColor,
  }) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: borderColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(25),
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: foregroundColor,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    label,
                    style: TextStyle(
                      color: foregroundColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
