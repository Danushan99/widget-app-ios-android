# iWidgets

A Flutter app demonstrating **Home Screen Widgets** for both Android and iOS platforms.

This project shows how to create native home screen widgets that display data from your Flutter app in real-time. The example implements a counter widget that updates whenever you increment the counter in the app.

## Features

✅ **Android Home Screen Widgets**
✅ **iOS Home/Lock Screen Widgets**
✅ **Real-time data synchronization** between app and widgets
✅ **Tap widget to open app** (deep linking)
✅ **Beautiful gradient design** matching Flutter's Material theme
✅ **Support for multiple widget sizes** (iOS: Small/Medium, Android: Resizable)

## Screenshots

| Android Widget | iOS Widget | Flutter App |
|---------------|------------|-------------|
| Coming soon   | Coming soon| Coming soon |

## How It Works

This app uses the [`home_widget`](https://pub.dev/packages/home_widget) package to bridge Flutter with native Android and iOS widget APIs:

1. **Flutter App** → Updates counter value
2. **Widget Service** → Saves data to shared storage (SharedPreferences on Android, UserDefaults on iOS)
3. **Native Widget** → Reads data and displays it on the home screen
4. **User taps widget** → Opens the Flutter app

## Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Android Studio / Xcode
- For iOS: Xcode 14+ and iOS 14+ device/simulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd iwidgets
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   # For Android
   flutter run -d android

   # For iOS
   flutter run -d ios
   ```

### Android Setup

The Android widget is already configured and ready to use! Just:

1. Run the app on your Android device
2. Long press on the home screen
3. Tap **Widgets**
4. Find **iWidgets** in the list
5. Drag the **Counter Widget** to your home screen

### iOS Setup

iOS requires manual configuration in Xcode. Follow the detailed guide:

📖 **[iOS Widget Setup Guide](IOS_WIDGET_SETUP.md)**

Key steps:
1. Open `ios/Runner.xcworkspace` in Xcode
2. Create a new Widget Extension target
3. Configure App Groups for data sharing
4. Replace the widget code with our implementation
5. Build and run

## Project Structure

```
lib/
├── main.dart                      # Main Flutter app with counter
└── services/
    └── widget_service.dart        # Widget data management service

android/
└── app/src/main/
    ├── kotlin/com/example/iwidgets/
    │   └── CounterWidgetProvider.kt    # Android widget provider
    ├── res/
    │   ├── layout/
    │   │   └── counter_widget_layout.xml   # Widget UI layout
    │   ├── drawable/
    │   │   └── widget_background.xml       # Widget background style
    │   ├── values/
    │   │   └── strings.xml                 # String resources
    │   └── xml/
    │       └── counter_widget_info.xml     # Widget configuration
    └── AndroidManifest.xml        # Widget registration

ios/
└── CounterWidget/                 # iOS Widget Extension (create in Xcode)
    └── CounterWidget.swift        # SwiftUI widget code
```

## How to Use

1. **Launch the app** on your device
2. **Add the widget** to your home screen (see setup instructions above)
3. **Increment the counter** by tapping the + button in the app
4. **Go to home screen** - the widget updates automatically
5. **Tap the widget** to reopen the app

## Customization

### Change Widget Appearance

**Android**: Edit [`counter_widget_layout.xml`](android/app/src/main/res/layout/counter_widget_layout.xml) and [`widget_background.xml`](android/app/src/main/res/drawable/widget_background.xml)

**iOS**: Modify the SwiftUI views in `CounterWidget.swift`

### Add More Data

Edit [`widget_service.dart`](lib/services/widget_service.dart) to save additional data:

```dart
await HomeWidget.saveWidgetData<String>('message', 'Hello Widget!');
```

Then read it in your native widget code (Kotlin/Swift).

### Multiple Widget Designs

You can create multiple widget layouts and let users choose by saving a style preference and loading different layouts based on that value.

## Technologies Used

- **Flutter** - Cross-platform app framework
- **home_widget** - Bridge between Flutter and native widgets
- **Kotlin** - Android widget implementation
- **SwiftUI** - iOS widget implementation
- **SharedPreferences** (Android) / **UserDefaults** (iOS) - Data persistence

## Troubleshooting

### Widget not updating on Android?
- Force close and reopen the app
- Remove and re-add the widget
- Check that `CounterWidgetProvider` is registered in `AndroidManifest.xml`

### Widget not updating on iOS?
- Verify App Groups are configured correctly in Xcode
- Check that the App Group ID matches in both Flutter and Swift code
- Widget updates may take a few seconds due to iOS timeline refresh policies

### Build errors?
- Run `flutter clean && flutter pub get`
- For Android: Check that Kotlin version is compatible
- For iOS: Run `cd ios && pod install`

## Learn More

- [Flutter Documentation](https://docs.flutter.dev/)
- [home_widget Package](https://pub.dev/packages/home_widget)
- [Android App Widgets Guide](https://developer.android.com/guide/topics/appwidgets)
- [iOS WidgetKit Documentation](https://developer.apple.com/documentation/widgetkit)

## Contributing

Contributions are welcome! Feel free to:
- Report bugs
- Suggest new features
- Submit pull requests
- Improve documentation

## License

This project is open source and available under the [MIT License](LICENSE).

## Contact

For questions or feedback, please open an issue on GitHub.
