# Pashu Saathi - Cow Detection App

A Flutter application that replicates the Pashu Saathi design for animal classification using camera and gallery functionality.

## Features

- **Camera Integration**: Real-time camera preview with custom overlay
- **Gallery Access**: Select images from device gallery
- **Animal Classification**: AI-powered animal type classification (Mock implementation)
- **Results Display**: Beautiful results screen showing predictions and characteristics
- **Modern UI**: Clean, professional design matching the original Pashu Saathi app
- **Bottom Navigation**: Multi-tab interface with Home, History, Analytics, and Settings

## Architecture

The app follows a clean architecture pattern with proper separation of concerns:

```
lib/
├── main.dart                 # App entry point with providers setup
├── models/                   # Data models
│   └── animal_classification.dart
├── screens/                  # UI screens
│   ├── main_screen.dart     # Main wrapper with bottom navigation
│   ├── camera_screen.dart   # Camera interface
│   └── results_screen.dart  # Classification results
├── services/                 # Business logic services
│   ├── camera_service.dart  # Camera operations
│   └── image_picker_service.dart # Gallery operations
├── widgets/                  # Reusable UI components
│   ├── camera_overlay.dart  # Camera corner brackets
│   ├── capture_button.dart  # Custom capture button
│   ├── prediction_card.dart # Results display card
│   ├── characteristics_card.dart # Animal characteristics
│   ├── action_buttons_row.dart # Action buttons
│   └── bottom_navigation.dart # Custom bottom nav
└── utils/                    # Utility functions
```

## Dependencies

- **camera**: Camera functionality
- **image_picker**: Gallery image selection
- **permission_handler**: Camera and storage permissions
- **provider**: State management
- **path_provider**: File path operations

## Permissions

### Android
- Camera permission
- Storage read/write permissions
- Camera hardware features

### iOS
- Camera usage description
- Photo library usage description

## Getting Started

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```

2. **Run the app:**
   ```bash
   flutter run
   ```

3. **For iOS:** Make sure you have proper signing certificates configured

4. **For Android:** The app targets Android API level 21+ (Android 5.0)

## Usage

1. **Home Screen**: Main camera interface with live preview
2. **Capture Photo**: Tap "Capture & Analyze" to take a photo
3. **Gallery Selection**: Tap "Gallery" to select from existing photos
4. **View Results**: See classification results with confidence levels
5. **Animal Characteristics**: View estimated measurements and breed info
6. **Save/Export**: Save to BPA or download PDF reports (mock functionality)

## Features Implemented

✅ Camera preview with custom overlay  
✅ Photo capture functionality  
✅ Gallery image selection  
✅ Permission handling  
✅ Mock AI classification  
✅ Results screen with predictions  
✅ Animal characteristics display  
✅ Bottom navigation  
✅ Modern UI design  
✅ Error handling  
✅ Loading states  

## Mock AI Classification

The app includes a mock classification service that simulates AI-powered animal type detection. In a production environment, this would be replaced with actual ML model integration.

## Code Quality

- **Well-commented code** in English
- **Proper error handling** throughout the app
- **Responsive design** for different screen sizes
- **Clean architecture** with separation of concerns
- **Provider pattern** for state management
- **Material Design 3** components

## Testing

Run tests with:
```bash
flutter test
```

## Building for Release

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## Contributing

1. Follow the existing code structure
2. Add comments for complex logic
3. Test on both Android and iOS
4. Ensure proper error handling

## License

This project is created for educational purposes, replicating the Pashu Saathi app design.
