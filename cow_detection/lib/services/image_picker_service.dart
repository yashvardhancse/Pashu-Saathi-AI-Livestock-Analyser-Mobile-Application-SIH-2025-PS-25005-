import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

/// Service class to handle image picking from gallery
/// Manages gallery access permissions and image selection
class ImagePickerService extends ChangeNotifier {
  final ImagePicker _picker = ImagePicker();
  bool _isLoading = false;
  String? _error;

  // Getters
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Pick an image from the gallery
  /// Returns the file path if successful, null otherwise
  Future<String?> pickImageFromGallery() async {
    try {
      _setLoading(true);
      _setError(null);

      // Request storage permission for Android
      if (Platform.isAndroid) {
        bool hasPermission = false;
        
        // Check for Android 13+ permissions first
        final photosPermission = await Permission.photos.request();
        if (photosPermission == PermissionStatus.granted) {
          hasPermission = true;
        } else {
          // Fallback to storage permission for older Android versions
          final storagePermission = await Permission.storage.request();
          if (storagePermission == PermissionStatus.granted) {
            hasPermission = true;
          }
        }
        
        if (!hasPermission) {
          _setError('Gallery access permission denied. Please enable it in settings.');
          return null;
        }
      }

      // Pick image from gallery
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image == null) {
        _setError('No image selected from gallery');
        return null;
      }

      // Verify the file exists
      final file = File(image.path);
      if (!await file.exists()) {
        _setError('Selected image file not found');
        return null;
      }

      return image.path;
    } catch (e) {
      _setError('Failed to pick image: ${e.toString()}');
      if (kDebugMode) {
        print('ImagePickerService error: $e');
      }
      return null;
    } finally {
      _setLoading(false);
    }
  }

  /// Pick multiple images from gallery
  /// Returns list of file paths
  Future<List<String>> pickMultipleImages() async {
    try {
      _setLoading(true);
      _setError(null);

      // Request storage permission for Android
      if (Platform.isAndroid) {
        final permissionStatus = await Permission.storage.request();
        if (permissionStatus != PermissionStatus.granted) {
          // Try with photos permission for Android 13+
          final photosPermission = await Permission.photos.request();
          if (photosPermission != PermissionStatus.granted) {
            _setError('Storage permission denied');
            return [];
          }
        }
      }

      // Pick multiple images
      final List<XFile> images = await _picker.pickMultiImage(
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (images.isEmpty) {
        _setError('No images selected');
        return [];
      }

      return images.map((image) => image.path).toList();
    } catch (e) {
      _setError('Failed to pick images: ${e.toString()}');
      return [];
    } finally {
      _setLoading(false);
    }
  }

  /// Check if storage permission is granted
  Future<bool> checkStoragePermission() async {
    if (Platform.isAndroid) {
      final storageStatus = await Permission.storage.status;
      final photosStatus = await Permission.photos.status;
      return storageStatus == PermissionStatus.granted || 
             photosStatus == PermissionStatus.granted;
    }
    return true; // iOS handles permissions automatically
  }

  /// Request storage permission
  Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      final storageStatus = await Permission.storage.request();
      if (storageStatus != PermissionStatus.granted) {
        final photosStatus = await Permission.photos.request();
        return photosStatus == PermissionStatus.granted;
      }
      return storageStatus == PermissionStatus.granted;
    }
    return true; // iOS handles permissions automatically
  }

  /// Set loading state and notify listeners
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  /// Set error message and notify listeners
  void _setError(String? error) {
    _error = error;
    notifyListeners();
  }
}
