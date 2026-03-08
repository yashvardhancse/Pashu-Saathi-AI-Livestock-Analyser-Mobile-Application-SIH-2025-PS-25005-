import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

/// Service class to handle camera operations
/// Manages camera initialization, permissions, and photo capture
class CameraService extends ChangeNotifier {
  CameraController? _controller;
  List<CameraDescription> _cameras = [];
  bool _isInitialized = false;
  bool _isLoading = false;
  String? _error;

  // Getters
  CameraController? get controller => _controller;
  bool get isInitialized => _isInitialized;
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<CameraDescription> get cameras => _cameras;

  /// Initialize the camera service
  /// Requests permissions and sets up the camera controller
  Future<bool> initialize() async {
    try {
      _setLoading(true);
      _setError(null);

      // Request camera permission
      final permissionStatus = await Permission.camera.request();
      if (permissionStatus != PermissionStatus.granted) {
        _setError('Camera permission denied');
        return false;
      }

      // Get available cameras
      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        _setError('No cameras available');
        return false;
      }

      // Initialize camera controller with the first available camera (usually back camera)
      _controller = CameraController(
        _cameras.first,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _controller!.initialize();
      _isInitialized = true;
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to initialize camera: ${e.toString()}');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Capture a photo and return the file path
  /// Returns null if capture fails
  Future<String?> capturePhoto() async {
    if (!_isInitialized || _controller == null) {
      _setError('Camera not initialized');
      return null;
    }

    try {
      _setLoading(true);
      _setError(null);

      final XFile photo = await _controller!.takePicture();
      return photo.path;
    } catch (e) {
      _setError('Failed to capture photo: ${e.toString()}');
      return null;
    } finally {
      _setLoading(false);
    }
  }

  /// Switch between front and back cameras
  Future<void> switchCamera() async {
    if (_cameras.length < 2) return;

    try {
      _setLoading(true);
      
      // Find the other camera
      final currentCamera = _controller?.description;
      final newCamera = _cameras.firstWhere(
        (camera) => camera != currentCamera,
        orElse: () => _cameras.first,
      );

      // Dispose current controller
      await _controller?.dispose();

      // Initialize new controller
      _controller = CameraController(
        newCamera,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _controller!.initialize();
      notifyListeners();
    } catch (e) {
      _setError('Failed to switch camera: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  /// Check if camera permission is granted
  Future<bool> checkPermission() async {
    final status = await Permission.camera.status;
    return status == PermissionStatus.granted;
  }

  /// Request camera permission
  Future<bool> requestPermission() async {
    final status = await Permission.camera.request();
    return status == PermissionStatus.granted;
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

  /// Dispose of the camera controller
  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
}
