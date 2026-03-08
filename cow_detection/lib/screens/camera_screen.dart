import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:camera/camera.dart';
import '../services/camera_service.dart';
import '../services/image_picker_service.dart';
import '../models/animal_classification.dart';
import 'results_screen.dart';
import '../widgets/camera_overlay.dart';
import '../widgets/capture_button.dart';

/// Main camera screen that replicates the Pashu Saathi design
/// Provides camera preview, capture functionality, and gallery access
class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    // Initialize camera after the first frame is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeCamera();
    });
  }

  /// Initialize camera when screen loads
  Future<void> _initializeCamera() async {
    final cameraService = context.read<CameraService>();
    await cameraService.initialize();
  }

  /// Handle photo capture from camera
  Future<void> _capturePhoto() async {
    if (_isProcessing) return;

    setState(() {
      _isProcessing = true;
    });

    try {
      final cameraService = context.read<CameraService>();
      final imagePath = await cameraService.capturePhoto();
      if (imagePath != null) {
        await _processImage(imagePath);
      } else {
        _showErrorSnackBar('Failed to capture photo');
      }
    } catch (e) {
      _showErrorSnackBar('Error capturing photo: ${e.toString()}');
    } finally {
      setState(() {
        _isProcessing = false;
      });
    }
  }

  /// Handle image selection from gallery
  Future<void> _pickFromGallery() async {
    if (_isProcessing) return;

    setState(() {
      _isProcessing = true;
    });

    try {
      final imagePickerService = context.read<ImagePickerService>();
      final imagePath = await imagePickerService.pickImageFromGallery();
      if (imagePath != null) {
        await _processImage(imagePath);
      } else {
        // Show the specific error from the service
        final error = imagePickerService.error ?? 'No image selected';
        _showErrorSnackBar(error);
      }
    } catch (e) {
      _showErrorSnackBar('Error selecting image: ${e.toString()}');
    } finally {
      setState(() {
        _isProcessing = false;
      });
    }
  }

  /// Process the selected/captured image
  Future<void> _processImage(String imagePath) async {
    try {
      // Show loading dialog
      _showLoadingDialog();

      // Simulate AI classification
      final classification = await MockClassificationService.classifyAnimal(imagePath);

      // Hide loading dialog
      if (mounted) {
        Navigator.of(context).pop();
        
        // Navigate to results screen
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ResultsScreen(classification: classification),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        Navigator.of(context).pop(); // Hide loading dialog
        _showErrorSnackBar('Classification failed: ${e.toString()}');
      }
    }
  }

  /// Show loading dialog during image processing
  void _showLoadingDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
            ),
            SizedBox(height: 16),
            Text(
              'Analyzing image...',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 8),
            Text(
              'Please wait while we classify the animal',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  /// Show error message to user
  void _showErrorSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F8F0), // Light green background
      body: SafeArea(
        child: Consumer<CameraService>(
          builder: (context, cameraService, child) {
            return Column(
              children: [
                // Header section
                _buildHeader(),
                
                // Camera preview section
                Expanded(
                  child: _buildCameraSection(cameraService),
                ),
                
                // Action buttons section
                _buildActionButtons(),
                
                // Bottom padding
                const SizedBox(height: 20),
              ],
            );
          },
        ),
      ),
    );
  }

  /// Build the header section with app title and subtitle
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          // App title with icon
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.camera_alt,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Pashu Saathi',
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
            'Snap a photo to classify animal type.',
            style: TextStyle(
              fontSize: 16,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  /// Build the camera preview section
  Widget _buildCameraSection(CameraService cameraService) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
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
        child: AspectRatio(
          aspectRatio: 3 / 4,
          child: _buildCameraPreview(cameraService),
        ),
      ),
    );
  }

  /// Build camera preview or placeholder
  Widget _buildCameraPreview(CameraService cameraService) {
    if (cameraService.isLoading) {
      return Container(
        color: Colors.black12,
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
              ),
              SizedBox(height: 16),
              Text(
                'Initializing camera...',
                style: TextStyle(color: Colors.black54),
              ),
            ],
          ),
        ),
      );
    }

    if (cameraService.error != null) {
      return Container(
        color: Colors.grey[200],
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red,
              ),
              const SizedBox(height: 16),
              Text(
                cameraService.error!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _initializeCamera,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (!cameraService.isInitialized || cameraService.controller == null) {
      return Container(
        color: Colors.grey[200],
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.camera_alt,
                size: 64,
                color: Colors.grey,
              ),
              SizedBox(height: 16),
              Text(
                'Camera not available',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Stack(
      children: [
        // Camera preview - fill the entire container
        SizedBox.expand(
          child: FittedBox(
            fit: BoxFit.cover,
            child: SizedBox(
              width: cameraService.controller!.value.previewSize!.height,
              height: cameraService.controller!.value.previewSize!.width,
              child: CameraPreview(cameraService.controller!),
            ),
          ),
        ),
        
        // Camera overlay with corner brackets
        const CameraOverlay(),
        
        // Camera switch button (if multiple cameras available)
        if (cameraService.cameras.length > 1)
          Positioned(
            top: 16,
            right: 16,
            child: IconButton(
              onPressed: cameraService.switchCamera,
              icon: const Icon(
                Icons.flip_camera_ios,
                color: Colors.white,
                size: 28,
              ),
              style: IconButton.styleFrom(
                backgroundColor: Colors.black.withOpacity(0.5),
              ),
            ),
          ),
      ],
    );
  }

  /// Build action buttons section
  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Row(
        children: [
          // Gallery button
          Expanded(
            child: OutlinedButton.icon(
              onPressed: _isProcessing ? null : _pickFromGallery,
              icon: const Icon(Icons.photo_library),
              label: const Text('Gallery'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: Colors.green, width: 2),
                foregroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
          ),
          
          const SizedBox(width: 16),
          
          // Capture button
          Expanded(
            flex: 2,
            child: CaptureButton(
              onPressed: _isProcessing ? null : _capturePhoto,
              isProcessing: _isProcessing,
            ),
          ),
        ],
      ),
    );
  }
}
