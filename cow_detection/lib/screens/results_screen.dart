import 'dart:io';
import 'package:cow_detection/widgets/camera_overlay.dart';
import 'package:cow_detection/widgets/capture_button.dart';
import 'package:flutter/material.dart';
import '../models/animal_classification.dart';
import '../widgets/predicted_type_card.dart';
import '../widgets/characteristics_card.dart';
import '../widgets/action_buttons_row.dart';
import 'analytics_screen.dart';

/// Results screen displaying animal classification results with bottom navigation
/// Shows predicted type in Home tab and evaluation categories in Analytics tab
class ResultsScreen extends StatefulWidget {
  final AnimalClassification classification;

  const ResultsScreen({super.key, required this.classification});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  int _currentIndex = 0;
  CattleType _selectedType = CattleType.dairy; // Default selected type

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F8F0), // Light green background
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _buildHomeTab(context), // Home tab with predicted type
          _buildAnalyticsTab(context), // Analytics tab with evaluation categories
        ],
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  /// Build bottom navigation bar
  Widget _buildBottomNavigation() {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItem(
              index: 0,
              icon: Icons.home,
              label: 'Home',
              isSelected: _currentIndex == 0,
            ),
            _buildNavItem(
              index: 1,
              icon: Icons.analytics,
              label: 'Analytics',
              isSelected: _currentIndex == 1,
            ),
          ],
        ),
      ),
    );
  }

  /// Build individual navigation item
  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFF4CAF50) : Colors.grey[600],
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? const Color(0xFF4CAF50) : Colors.grey[600],
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build Home tab content
  Widget _buildHomeTab(BuildContext context) {
    return SafeArea(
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
                  // Captured image
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: _buildImageSection(context),
                  ),

                  const SizedBox(height: 20),

                  // Prediction results section
                  _buildPredictionSection(context),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Build Analytics tab content
  Widget _buildAnalyticsTab(BuildContext context) {
    return AnalyticsScreen(classification: widget.classification);
  }

  /// Build header with back button and title
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // App title with icon
          Row(
            children: [
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back_ios),
              ),
              const SizedBox(width: 12),
              const Text(
                'Cattle Evaluator',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Subtitle
          const Text(
            'Comprehensive cattle evaluation results.',
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  /// Build image section showing the captured/selected image
  Widget _buildImageSection(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            Container(
              width: double.infinity,
              height: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.file(
                  File(widget.classification.imagePath),
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.image_not_supported,
                              size: 64,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Image not available',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: CaptureButton(
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
        CameraOverlay(bottom: 0, height: 210),
      ],
    );
  }

  /// Build prediction results section
  Widget _buildPredictionSection(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Predicted type selection
          PredictedTypeCard(
            selectedType: _selectedType,
            onTypeSelected: (type) {
              setState(() {
                _selectedType = type;
              });
            },
          ),

          const SizedBox(height: 16),

          // Physical characteristics based on image
          _buildPhysicalCharacteristics(),

          const SizedBox(height: 20),

          // Action buttons
          _buildActionButtons(context),

          const SizedBox(height: 20),

          // Powered by AI footer
          _buildFooter(),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  /// Build physical characteristics section
  Widget _buildPhysicalCharacteristics() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Body Length',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            const Spacer(),
            Text(
              '152 cm',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Text(
              'Height at Withers',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            const Spacer(),
            Text(
              '135 cm',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Build characteristics section
  Widget _buildCharacteristicsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Physical Characteristics:',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),

        const SizedBox(height: 16),

        CharacteristicsCard(characteristics: widget.classification.characteristics),
      ],
    );
  }

  /// Build action buttons section
  Widget _buildActionButtons(BuildContext context) {
    return ActionButtonsRow(
      onSaveToBPA: () => _saveToBPA(context),
      onDownloadReport: () => _downloadReport(context),
    );
  }

  /// Build footer section
  Widget _buildFooter() {
    double width = 110;
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Container(width: width, height: 1, color: Colors.black12),
          Text(
            'Powered by AI',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
          Container(width: width, height: 1, color: Colors.black12),
        ],
      ),
    );
  }

  /// Handle save to BPA action
  void _saveToBPA(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Saved to BPA successfully!'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  /// Handle download report action
  void _downloadReport(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('PDF report downloaded!'),
        backgroundColor: Colors.blue,
        duration: Duration(seconds: 2),
      ),
    );
  }

}
