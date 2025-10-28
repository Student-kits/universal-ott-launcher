# Universal OTT Launcher

A Flutter app that provides quick access to popular OTT (Over-The-Top) streaming platforms in India.

## Features

- **Quick Access**: Launch popular streaming platforms with a single tap
- **Popular Platforms**: Includes Disney+ Hotstar, Netflix, Prime Video, Zee5, SonyLIV, and JioCinema
- **Modern UI**: Clean, dark-themed interface with Material 3 design
- **Grid Layout**: Easy-to-navigate grid layout with platform logos
- **External Launch**: Opens platforms in their respective apps or web browsers

## Supported Platforms

- 🎭 **Disney+ Hotstar** - Premium content, sports, and originals
- 🎬 **Netflix** - International movies, series, and originals
- 📺 **Prime Video** - Amazon's streaming service with exclusive content
- 🎪 **Zee5** - Indian entertainment and regional content
- 📱 **SonyLIV** - Sony's streaming platform with sports and entertainment
- 🎥 **JioCinema** - Jio's free streaming service

## Getting Started

### Prerequisites

- Flutter SDK (>=3.10.0)
- Dart SDK (>=3.0.0)
- Android Studio / VS Code
- Android device or emulator

### Installation

1. **Clone the repository**:
   ```bash
   git clone https://github.com/Student-kits/universal-ott-launcher.git
   cd universal-ott-launcher
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run the app**:
   ```bash
   flutter run
   ```

### Building for Release

```bash
# Build APK
flutter build apk --release

# Build App Bundle (recommended for Play Store)
flutter build appbundle --release
```

## Dependencies

- **flutter**: The Flutter framework
- **url_launcher**: For launching external URLs and apps
- **cupertino_icons**: iOS-style icons

## Project Structure

```
lib/
└── main.dart          # Main application file with UI and logic
pubspec.yaml           # Project dependencies and configuration
README.md             # Project documentation
```

## How It Works

1. The app displays a grid of OTT platform cards
2. Each card shows the platform logo and name
3. Tapping a card launches the platform's URL using `url_launcher`
4. The URL opens in the platform's app if installed, otherwise in the browser

## Customization

To add more platforms, edit the `ottPlatforms` list in `lib/main.dart`:

```dart
final List<Map<String, String>> ottPlatforms = [
  {
    "name": "Platform Name",
    "url": "https://platform-url.com",
    "logo": "https://logo-url.com/logo.svg"
  },
  // Add more platforms here
];
```

## Screenshots

*Screenshots will be added soon*

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is open source and available under the [MIT License](LICENSE).

## Support

If you find this project helpful, please consider giving it a ⭐ on GitHub!

## Disclaimer

This app is not affiliated with any of the streaming platforms mentioned. All logos and trademarks belong to their respective owners. This is an independent launcher app for convenience.