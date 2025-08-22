# E-Commerce Flutter App

A modern Flutter e-commerce application with Material Design 3 UI.

## Features

- **Modern UI**: Material Design 3 with custom color scheme
- **Navigation**: Go Router for efficient navigation
- **State Management**: Provider pattern for state management
- **Responsive Design**: Works on both iOS and Android
- **Local Storage**: Hive for local data persistence
- **API Integration**: HTTP client for backend communication

## Screens

- **Splash Screen**: App introduction with loading animation
- **Home Screen**: Product categories, featured products, search
- **Product Detail**: Individual product information
- **Cart**: Shopping cart management
- **Checkout**: Order placement and payment
- **Profile**: User account management
- **Orders**: Order history and tracking
- **Login/Register**: User authentication

## Setup Instructions

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- iOS Simulator or Android Emulator
- Xcode (for iOS development)
- Android Studio (for Android development)

### Installation

1. **Install Dependencies**
   ```bash
   flutter pub get
   ```

2. **Run the App**
   ```bash
   # For iOS Simulator
   flutter run -d "iPhone 15 Pro"
   
   # For Android Emulator
   flutter run -d "android"
   
   # For specific device
   flutter devices
   flutter run -d <device-id>
   ```

3. **Build for Production**
   ```bash
   # iOS
   flutter build ios
   
   # Android
   flutter build apk
   ```

## Project Structure

```
lib/
├── models/          # Data models (User, Product, etc.)
├── providers/       # State management providers
├── screens/         # UI screens
├── services/        # API services
├── utils/           # Constants and utilities
├── widgets/         # Reusable UI components
└── main.dart        # App entry point
```

## Dependencies

- **Provider**: State management
- **Go Router**: Navigation
- **HTTP**: API communication
- **Hive**: Local storage
- **Shared Preferences**: Simple data persistence
- **Cached Network Image**: Image caching
- **Carousel Slider**: Image carousels
- **Shimmer**: Loading animations

## Development

### Adding New Screens
1. Create screen file in `lib/screens/`
2. Add route in `main.dart`
3. Update navigation as needed

### Adding New Providers
1. Create provider file in `lib/providers/`
2. Extend `ChangeNotifier`
3. Add to `MultiProvider` in `main.dart`

### API Integration
1. Create service file in `lib/services/`
2. Use constants from `lib/utils/constants.dart`
3. Handle errors appropriately

## Platform Support

- ✅ iOS (iPhone, iPad)
- ✅ Android (Phone, Tablet)
- ✅ Web (Chrome, Safari, Firefox)
- ✅ macOS (Desktop)
- ✅ Windows (Desktop)
- ✅ Linux (Desktop)

## Troubleshooting

### Common Issues

1. **Dependencies not found**
   ```bash
   flutter clean
   flutter pub get
   ```

2. **iOS build issues**
   ```bash
   cd ios
   pod install
   cd ..
   flutter run
   ```

3. **Android build issues**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

### Flutter Doctor
Run `flutter doctor` to diagnose any setup issues.

## Contributing

1. Follow Flutter best practices
2. Use consistent naming conventions
3. Add proper error handling
4. Test on multiple platforms
5. Update documentation as needed

## License

MIT License - see LICENSE file for details
