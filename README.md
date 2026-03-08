<div align="center">

# 🐄 Pashu Saathi
### *Your Animal Companion — Smart Cattle Evaluation App*

<br/>

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Android](https://img.shields.io/badge/Android-Studio-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://developer.android.com/studio)
[![SIH 2025](https://img.shields.io/badge/SIH_2025-PS_25005-FF6B35?style=for-the-badge&logo=data:image/svg+xml;base64,&logoColor=white)](https://sih.gov.in/sih2025PS)
[![Prototype](https://img.shields.io/badge/Status-Flutter_Prototype-yellow?style=for-the-badge)](.)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)

<br/>

> **⚠️ IMPORTANT NOTICE:** This is a **Flutter UI Prototype only**. The ML/backend pipeline (real-time cattle detection, AI body measurement, and BPA scoring) is **not yet integrated**. All AI predictions shown in the app are **mock/simulated data** for demonstration purposes.

<br/>

**Built for Smart India Hackathon 2025 — Problem Statement [PS 25005](https://sih.gov.in/sih2025PS)**

<br/>

[🎬 Watch Demo on YouTube](https://youtube.com/shorts/v8qtGiCwrBw?si=rKzKHitdXKHiSWMK) &nbsp;•&nbsp;
[📄 View Presentation PDF](https://drive.google.com/file/d/1pNWU5FKIt5ANGSelq2lACXDi9_5g5eq1/view?usp=drive_link) &nbsp;•&nbsp;
[🏆 SIH PS 25005](https://sih.gov.in/sih2025PS)

</div>

---

## 📱 App Screenshots

<div align="center">

| Home — Capture & Analyze | Analytics — Dairy Strength | Analytics — Udder Traits |
|:---:|:---:|:---:|
| ![Home Screen](SCREENSHOTS/home_capture.jpg) | ![Dairy Strength](SCREENSHOTS/analytics_dairy.jpg) | ![Udder Analytics](SCREENSHOTS/analytics_udder.jpg) |

| Analytics — General Score | Profile — Farmer Info | Profile — Eval Statistics |
|:---:|:---:|:---:|
| ![General Score](SCREENSHOTS/analytics_general.jpg) | ![Farmer Profile](SCREENSHOTS/profile_info.jpg) | ![Eval Stats](SCREENSHOTS/profile_stats.jpg) |

</div>

> 📸 **Screenshots are located in the [`SCREENSHOTS/`](SCREENSHOTS/) folder** of this repository.

---

## 🌟 About the Project

**Pashu Saathi** (पशु साथी — *Animal Companion*) is a mobile application designed to empower Indian farmers with AI-assisted cattle evaluation. The app allows farmers to:

- 📷 **Capture photos** of their cattle via camera or gallery
- 🤖 **Get AI-predicted cattle type** (Dairy / Beef / Work / Dual Purpose)
- 📏 **View body measurements** — Body Length, Height at Withers
- 📊 **Evaluate cattle traits** across multiple categories (Dairy Strength, Rump, Feet & Legs, Udder, General)
- 🏆 **Score individual traits** for Breed & Performance Appraisal (BPA)
- 📋 **Track evaluation history** and farm analytics
- 👤 **Manage farmer profile** with farm information

This prototype was built as part of **Smart India Hackathon 2025**, targeting **Problem Statement PS 25005** focused on digital livestock management for Indian agriculture.

---

## 🗂️ Repository Structure

```
📦 Pashu Saathi Flutter App SIH 25005 Hackathon Prototype
 ┣ 📂 cow_detection/          ← ✅ Main Flutter Application Source Code
 ┃ ┣ 📂 lib/
 ┃ ┃ ┣ 📄 main.dart           ← App entry point
 ┃ ┃ ┣ 📂 models/             ← Data models (AnimalClassification etc.)
 ┃ ┃ ┣ 📂 screens/            ← All UI screens
 ┃ ┃ ┃ ┣ 📄 main_screen.dart          ← Bottom nav wrapper
 ┃ ┃ ┃ ┣ 📄 camera_screen.dart        ← Camera capture UI
 ┃ ┃ ┃ ┣ 📄 results_screen.dart       ← AI result display
 ┃ ┃ ┃ ┣ 📄 analytics_screen.dart     ← Cattle evaluation analytics
 ┃ ┃ ┃ ┗ 📄 detailed_evaluation_screen.dart ← Detailed BPA scoring
 ┃ ┃ ┣ 📂 services/           ← Business logic (camera, image picker)
 ┃ ┃ ┣ 📂 widgets/            ← Reusable UI components
 ┃ ┃ ┗ 📂 utils/              ← Helper utilities
 ┃ ┣ 📂 android/              ← Android platform config
 ┃ ┣ 📂 ios/                  ← iOS platform config
 ┃ ┣ 📂 assets/               ← Images and icons
 ┃ ┗ 📄 pubspec.yaml          ← Flutter dependencies
 ┣ 📂 Detection/              ← Pre-built Android APK contents (extracted)
 ┣ 📂 SCREENSHOTS/            ← App screenshots for README
 ┗ 📄 README.md               ← This file
```

---

## ✨ Features

<table>
<tr>
<td width="50%">

### 📷 Camera & Image
- Live camera preview with overlay guide
- Gallery image picker support
- Custom capture button UI
- Camera permission handling

### 🤖 AI Cattle Classification *(Mock)*
- Predicted cattle type: Dairy / Beef / Work / Dual Purpose
- Estimated Body Length (cm)
- Estimated Height at Withers (cm)
- Save results to BPA record
- Download evaluation report

</td>
<td width="50%">

### 📊 Cattle Evaluation Analytics
- **Dairy Strength**: Stature, Heart Girth, Body Length, Body Depth, Angularity
- **Rump**: Rump Angle, Rump Width
- **Feet & Legs**: Rear Legs Side View, Foot Angle, Rear Legs Rear View
- **Udder**: Fore/Rear Udder, Central Ligament, Teat Placement & Length
- **General**: Body Condition Score

### 👤 Farmer Profile
- Farmer identity & Farm ID
- Farm location, size, cattle count & type
- Total evaluation statistics
- Monthly evaluation tracker

</td>
</tr>
</table>

---

## 🛠️ Prerequisites

> **You must be familiar with Android Studio before proceeding. Android Studio should be installed and configured on your system.**

Make sure the following are installed and set up on your machine:

### 1. 🎯 Flutter SDK
| Requirement | Version |
|---|---|
| Flutter SDK | `3.x` or later |
| Dart SDK | `^3.7.2` |

**Install Flutter:** https://docs.flutter.dev/get-started/install

After installing, verify by running:
```bash
flutter doctor
```
All checkmarks ✅ should ideally be green (especially Android toolchain).

---

### 2. 🤖 Android Studio
Android Studio is **required** for:
- Android SDK & build tools
- Android Emulator
- Flutter & Dart plugins

**Download:** https://developer.android.com/studio

Once installed:
1. Open Android Studio → **SDK Manager**
2. Install **Android SDK** (API Level 21+, recommended: API 33 or 34)
3. Install **Android SDK Build-Tools**
4. Install **Android SDK Command-line Tools**

---

### 3. 📱 Android Emulator Setup
1. In Android Studio → **Device Manager**
2. Click **Create Device**
3. Choose a phone profile (e.g., Pixel 6)
4. Select a system image: **API 33 (Android 13)** or higher
5. Finish and **Start** the emulator

> Alternatively, connect a physical Android device via USB with **USB Debugging** enabled.

---

### 4. 🔌 Flutter Plugins in Android Studio
Install these plugins in Android Studio:
- **Flutter** plugin
- **Dart** plugin

*Go to: File → Settings → Plugins → Search & Install*

---

### 5. ☕ Java / JDK
Ensure **JDK 17** (or 11+) is available. Android Studio ships with a bundled JDK, so this is usually auto-handled.

---

## 🚀 Getting Started

### Step 1 — Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/pashu-saathi.git
cd "pashu-saathi/cow_detection"
```

> Replace `YOUR_USERNAME` with your actual GitHub username after uploading.

---

### Step 2 — Navigate to the Flutter Project

The Flutter source code lives inside the `cow_detection/` folder:

```bash
cd cow_detection
```

---

### Step 3 — Install Dependencies

```bash
flutter pub get
```

This downloads all required packages listed in `pubspec.yaml`.

---

### Step 4 — Check Connected Devices

Make sure your emulator is running or your physical device is connected:

```bash
flutter devices
```

You should see your Android emulator or device listed.

---

### Step 5 — Run the App

```bash
flutter run
```

> For a specific device (if multiple are connected):
> ```bash
> flutter run -d emulator-5554
> ```
> Replace `emulator-5554` with your device ID from `flutter devices`.

---

### Step 6 — Build APK *(Optional)*

To generate a release APK:

```bash
flutter build apk --release
```

The APK will be at:
```
cow_detection/build/app/outputs/flutter-apk/app-release.apk
```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:             # UI framework
  cupertino_icons:     # iOS-style icons
  camera:              # Camera access
  image_picker:        # Gallery image selection
  permission_handler:  # Runtime permissions (camera, storage)
  provider:            # State management
  font_awesome_flutter:# Extended icon set
  path_provider:       # File path utilities
  path:                # Path string manipulation
```

---

## 🔐 Permissions Required

| Permission | Platform | Purpose |
|---|---|---|
| `CAMERA` | Android / iOS | Capture cattle images |
| `READ_MEDIA_IMAGES` | Android 13+ | Gallery access |
| `READ_EXTERNAL_STORAGE` | Android < 13 | Gallery access |
| `WRITE_EXTERNAL_STORAGE` | Android | Save reports |

Permissions are requested at runtime when the user first accesses camera or gallery.

---

## ⚠️ Prototype Disclaimer

```
╔══════════════════════════════════════════════════════════════╗
║                   ⚠️  PROTOTYPE NOTICE                      ║
╠══════════════════════════════════════════════════════════════╣
║  This is a FLUTTER UI PROTOTYPE built for SIH 2025.         ║
║                                                              ║
║  ❌ NO real ML model is integrated                          ║
║  ❌ NO backend API is connected                             ║
║  ❌ NO real cattle detection runs                           ║
║  ✅ All AI scores are MOCK/SIMULATED data                   ║
║  ✅ UI/UX fully demonstrates intended functionality         ║
║                                                              ║
║  The full system (with YOLOv8 detection + pose estimation   ║
║  + BPA scoring AI) is planned for production integration.   ║
╚══════════════════════════════════════════════════════════════╝
```

---

## 🏆 Smart India Hackathon 2025

| Field | Details |
|---|---|
| 🏅 Hackathon | Smart India Hackathon 2025 |
| 📋 Problem Statement | [PS 25005](https://sih.gov.in/sih2025PS) |
| 🎯 Theme | Agriculture & Rural Development |
| 🏢 Organization | Ministry of Agriculture / Livestock Dept. |

---

## 🎬 Demo & Resources

<div align="center">

| Resource | Link |
|---|---|
| 📺 YouTube Demo | [Watch Flutter Prototype](https://youtube.com/shorts/v8qtGiCwrBw?si=rKzKHitdXKHiSWMK) |
| 📄 Presentation PDF | [View on Google Drive](https://drive.google.com/file/d/1pNWU5FKIt5ANGSelq2lACXDi9_5g5eq1/view?usp=drive_link) |
| 🏆 SIH Problem Statement | [PS 25005 on sih.gov.in](https://sih.gov.in/sih2025PS) |

</div>

---

## 🧯 Troubleshooting

<details>
<summary><strong>❌ flutter doctor shows errors</strong></summary>

Run `flutter doctor --verbose` to see detailed issues.
- For **Android toolchain** issues: ensure Android SDK is installed via Android Studio SDK Manager
- Accept Android licenses: `flutter doctor --android-licenses`

</details>

<details>
<summary><strong>❌ Gradle build fails</strong></summary>

Try:
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run
```

</details>

<details>
<summary><strong>❌ Camera not working on emulator</strong></summary>

Emulators have limited camera support. Use a **physical Android device** for camera features, or ensure your emulator has **camera options enabled** (set to "Virtual Scene" in AVD settings).

</details>

<details>
<summary><strong>❌ Permission denied errors on Android 13+</strong></summary>

Ensure your emulator/device is on Android 6.0+ and the app is granted camera + storage permissions in **Settings → Apps → Pashu Saathi → Permissions**.

</details>

<details>
<summary><strong>❌ pub get fails / dependency conflict</strong></summary>

```bash
flutter clean
flutter pub cache repair
flutter pub get
```

</details>

---

## 📁 Pre-built APK

The `Detection/` folder contains the **extracted contents of a pre-built debug APK**. This is provided for reference only. To install directly on an Android device, build the APK using:

```bash
flutter build apk
```

---

## 🤝 Contributing

This is a hackathon prototype. Contributions, suggestions, and feedback are welcome!

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Commit changes: `git commit -m "Add your feature"`
4. Push: `git push origin feature/your-feature`
5. Open a Pull Request

---

## 📜 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

<div align="center">

**Made with ❤️ for Indian Farmers**

*Pashu Saathi — Smart India Hackathon 2025 | PS 25005*

[![SIH](https://img.shields.io/badge/Smart_India_Hackathon-2025-FF6B35?style=flat-square)](https://sih.gov.in/sih2025PS)
[![Flutter](https://img.shields.io/badge/Built_with-Flutter-02569B?style=flat-square&logo=flutter)](https://flutter.dev)

</div>
