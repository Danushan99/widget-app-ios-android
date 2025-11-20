# Quick Start Guide

Get your Flutter home screen widgets running in 5 minutes!

## Android (Ready to Go!)

### 1. Run the App
```bash
flutter run -d android
```

### 2. Add Widget to Home Screen
1. Long press on your Android home screen
2. Tap **Widgets**
3. Find **iWidgets**
4. Drag **Counter Widget** to your home screen

### 3. Test It
1. Open the app
2. Tap the **+** button
3. Go to home screen
4. See the widget update!

---

## iOS (Requires Xcode Setup)

### 1. Open in Xcode
```bash
cd ios
open Runner.xcworkspace
```

### 2. Create Widget Extension
- **File → New → Target**
- Select **Widget Extension**
- Name: `CounterWidget`
- Click **Finish** → **Activate**

### 3. Configure App Groups
For **both** Runner and CounterWidget targets:
1. **Signing & Capabilities**
2. **+ Capability** → **App Groups**
3. Add: `group.com.example.iwidgets`

### 4. Update Widget Code
Replace `CounterWidget/CounterWidget.swift` with the code from [IOS_WIDGET_SETUP.md](IOS_WIDGET_SETUP.md#step-4-replace-widget-code)

### 5. Run
1. Select **Runner** scheme
2. Run on device/simulator
3. Long press home screen → Add Widget

---

## File Overview

| File | Purpose |
|------|---------|
| [`lib/main.dart`](lib/main.dart) | Flutter app with counter |
| [`lib/services/widget_service.dart`](lib/services/widget_service.dart) | Widget data sync service |
| [`android/.../CounterWidgetProvider.kt`](android/app/src/main/kotlin/com/example/iwidgets/CounterWidgetProvider.kt) | Android widget code |
| [`android/.../counter_widget_layout.xml`](android/app/src/main/res/layout/counter_widget_layout.xml) | Android widget UI |
| `ios/CounterWidget/CounterWidget.swift` | iOS widget code (create in Xcode) |

---

## Common Issues

**Widget not showing?**
- ✅ Check widget is registered in AndroidManifest.xml (Android)
- ✅ Verify App Groups are configured (iOS)
- ✅ Rebuild: `flutter clean && flutter run`

**Widget not updating?**
- ✅ Make sure you call `WidgetService.updateCounter()`
- ✅ Check console for errors
- ✅ Try removing and re-adding the widget

**iOS build errors?**
- ✅ Clean: **Product → Clean Build Folder** in Xcode
- ✅ Update pods: `cd ios && pod install`

---

## Next Steps

1. ✨ Customize widget appearance (edit XML/Swift)
2. 📊 Add more data to the widget
3. 🎨 Create multiple widget designs
4. 🔔 Add background refresh support

See [README.md](README.md) for detailed documentation!
