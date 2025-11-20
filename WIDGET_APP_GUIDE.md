# iWidgets - Widget Collection App

A complete Flutter app where users can browse and add home screen widgets to their device.

## 📱 App Features

### Widget Gallery
- Beautiful Material Design 3 UI
- Grid view of available widgets
- Widget details with installation instructions
- Platform-specific setup guides

### Available Widgets

#### 1. ⏰ Digital Clock Widget
- **Description**: Beautiful digital clock with date and time
- **Sizes**: Small, Medium
- **Features**:
  - Live time updates (every minute)
  - Current date display
  - Beautiful blue gradient design
  - Auto-updates with system time changes

#### 2. 🔢 Counter Widget
- **Description**: Track anything with a simple counter
- **Sizes**: Small
- **Features**:
  - Syncs with Flutter app
  - Tap to open app
  - Purple gradient design

## 🏗️ Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   └── widget_model.dart             # Widget data model
├── screens/
│   ├── home_screen.dart              # Widget gallery UI
│   └── widget_detail_screen.dart     # Widget details & instructions
└── services/
    └── widget_service.dart           # Widget data management

android/
└── app/src/main/
    ├── kotlin/com/example/iwidgets/
    │   ├── CounterWidgetProvider.kt  # Counter widget
    │   └── ClockWidgetProvider.kt    # Clock widget
    ├── res/
    │   ├── layout/
    │   │   ├── counter_widget_layout.xml
    │   │   └── clock_widget_layout.xml
    │   ├── drawable/
    │   │   ├── widget_background.xml
    │   │   └── clock_widget_background.xml
    │   └── xml/
    │       ├── counter_widget_info.xml
    │       └── clock_widget_info.xml
    └── AndroidManifest.xml

ios/CounterWidget/
├── CounterWidget.swift               # Counter widget
├── ClockWidget.swift                 # Clock widget
└── CounterWidgetBundle.swift         # Widget bundle (entry point)
```

## 🚀 How to Run

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Run on Android
```bash
flutter run -d android
```

The app will launch showing the widget gallery.

### 3. Run on iOS
```bash
flutter run -d ios
```

**Note**: iOS widgets require the Widget Extension to be set up in Xcode (see [IOS_WIDGET_SETUP.md](IOS_WIDGET_SETUP.md))

## 📲 Adding Widgets to Home Screen

### Android

1. **Open the app** to see available widgets
2. **Long press** on your home screen
3. Tap **Widgets**
4. Find **iWidgets** in the list
5. Choose your widget:
   - **Counter** - Small widget
   - **Digital Clock** - Small or Medium
6. Drag it to your home screen

### iOS

1. **Open the app** to see available widgets
2. **Long press** on your home screen
3. Tap the **+** button (top-left)
4. Find your widget:
   - **Counter Widget**
   - **Clock Widget**
5. Select size and tap **Add Widget**

## 🎨 Widget Customization

### Adding New Widgets

To add a new widget to the collection:

#### 1. Update the Model
Edit `lib/models/widget_model.dart`:
```dart
WidgetModel(
  id: 'my_new_widget',
  name: 'My Widget',
  description: 'Widget description',
  iconAsset: '📱',  // Emoji icon
  type: WidgetType.newType,  // Add new type
  supportedSizes: [WidgetSize.small, WidgetSize.medium],
),
```

#### 2. Create Android Widget
- Create layout XML in `android/app/src/main/res/layout/`
- Create widget info XML in `android/app/src/main/res/xml/`
- Create Kotlin provider in `android/app/src/main/kotlin/`
- Register in `AndroidManifest.xml`

#### 3. Create iOS Widget
- Create Swift file in `ios/CounterWidget/`
- Add to `CounterWidgetBundle.swift`

## 🔧 Widget Features Explained

### Digital Clock Widget

**Android Implementation:**
- Uses `TextClock` for automatic time updates
- Listens to system time change broadcasts
- Updates date using `SimpleDateFormat`

**iOS Implementation:**
- Uses `Timeline` API for updates
- Generates 60 entries (one per minute)
- Uses SwiftUI's `Text(date, style: .time)`

### Counter Widget

**Both Platforms:**
- Shares data using SharedPreferences/UserDefaults
- Updates when app counter changes
- Tap widget to open app

## 💡 Tips & Tricks

### Widget Update Frequency

**Android:**
- Clock: Updates every minute (via TIME_TICK broadcast)
- Counter: Updates when app changes value

**iOS:**
- Clock: Timeline with 60 entries (hourly refresh)
- Counter: Manual refresh when app is active

### Widget Sizes

- **Small**: 2x2 grid cells (~70x70 dp)
- **Medium**: 4x2 grid cells (~160x70 dp)
- **Large**: 4x4 grid cells (iOS only, not implemented yet)

### Performance

- Widgets are lightweight and battery-efficient
- Clock updates only when time changes
- Counter uses minimal SharedPreferences reads

## 🎯 Future Enhancements

Potential widgets to add:

1. **Weather Widget** - Current weather and forecast
2. **Calendar Widget** - Upcoming events
3. **Quote Widget** - Daily motivational quotes
4. **Progress Widget** - Track goals and habits
5. **Photo Widget** - Display favorite photos
6. **Music Widget** - Now playing controls

## 🐛 Troubleshooting

### Widget Not Showing

**Android:**
- Check `AndroidManifest.xml` has receiver registered
- Verify XML files are in correct folders
- Clean and rebuild: `flutter clean && flutter run`

**iOS:**
- Ensure `ClockWidget.swift` is added to Widget Extension target in Xcode
- Check `CounterWidgetBundle.swift` includes all widgets
- Clean build folder in Xcode

### Widget Not Updating

**Android:**
- Check widget provider's `onUpdate` method
- Verify intent filters in manifest
- Test with: `adb shell am broadcast -a android.appwidget.action.APPWIDGET_UPDATE`

**iOS:**
- Check timeline entries are being generated
- Verify App Groups are configured
- Widget updates can take 5-15 minutes

## 📚 Learn More

- [Android App Widgets](https://developer.android.com/guide/topics/appwidgets)
- [iOS WidgetKit](https://developer.apple.com/documentation/widgetkit)
- [Flutter home_widget Package](https://pub.dev/packages/home_widget)

## ✨ Credits

Built with:
- Flutter SDK
- Material Design 3
- Android WidgetKit
- iOS WidgetKit
- home_widget package

---

**Happy Widget Building!** 🎉
