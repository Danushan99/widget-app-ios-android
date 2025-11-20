# How to Design and Add New Widgets

This guide walks you through creating new widgets for your iWidgets app with a complete example.

---

## 📋 Table of Contents

1. [Overview](#overview)
2. [Step-by-Step Process](#step-by-step-process)
3. [Example: Weather Widget](#example-weather-widget)
4. [Widget Design Best Practices](#widget-design-best-practices)
5. [Testing Your Widget](#testing-your-widget)

---

## Overview

Creating a new widget involves 4 main steps:

```
1. Define Widget Model (Flutter)
   ↓
2. Create Android Widget (Kotlin + XML)
   ↓
3. Create iOS Widget (Swift)
   ↓
4. Test on Both Platforms
```

**Time Required**: 30-60 minutes per widget

---

## Step-by-Step Process

### Step 1: Define the Widget Model

**File**: `lib/models/widget_model.dart`

Add your widget to the `availableWidgets` list:

```dart
WidgetModel(
  id: 'weather',                    // Unique identifier
  name: 'Weather',                  // Display name
  description: 'Current weather conditions and temperature',
  iconAsset: '🌤️',                 // Emoji icon
  type: WidgetType.weather,        // Add new type to enum
  supportedSizes: [WidgetSize.small, WidgetSize.medium],
),
```

**Don't forget to add the new type to the enum:**

```dart
enum WidgetType {
  clock,
  counter,
  weather,  // ← Add this
  // Add more types as needed
}
```

---

### Step 2: Create Android Widget

#### 2.1 Create Widget Layout XML

**File**: `android/app/src/main/res/layout/weather_widget_layout.xml`

```xml
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:orientation="vertical"
    android:padding="16dp"
    android:background="@drawable/weather_widget_background"
    android:gravity="center">

    <!-- Weather Icon -->
    <TextView
        android:id="@+id/widget_weather_icon"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:text="☀️"
        android:textSize="48sp" />

    <!-- Temperature -->
    <TextView
        android:id="@+id/widget_temperature"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:text="72°"
        android:textColor="#FFFFFF"
        android:textSize="36sp"
        android:textStyle="bold"
        android:paddingTop="8dp" />

    <!-- Location -->
    <TextView
        android:id="@+id/widget_location"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:text="San Francisco"
        android:textColor="#B0FFFFFF"
        android:textSize="14sp"
        android:paddingTop="4dp" />

    <!-- Condition -->
    <TextView
        android:id="@+id/widget_condition"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:text="Partly Cloudy"
        android:textColor="#B0FFFFFF"
        android:textSize="12sp" />

</LinearLayout>
```

#### 2.2 Create Background Drawable

**File**: `android/app/src/main/res/drawable/weather_widget_background.xml`

```xml
<?xml version="1.0" encoding="utf-8"?>
<shape xmlns:android="http://schemas.android.com/apk/res/android"
    android:shape="rectangle">
    <gradient
        android:angle="135"
        android:startColor="#4FC3F7"
        android:centerColor="#29B6F6"
        android:endColor="#03A9F4"
        android:type="linear" />
    <corners android:radius="20dp" />
</shape>
```

#### 2.3 Create Widget Info XML

**File**: `android/app/src/main/res/xml/weather_widget_info.xml`

```xml
<?xml version="1.0" encoding="utf-8"?>
<appwidget-provider xmlns:android="http://schemas.android.com/apk/res/android"
    android:minWidth="180dp"
    android:minHeight="110dp"
    android:targetCellWidth="3"
    android:targetCellHeight="2"
    android:updatePeriodMillis="1800000"
    android:initialLayout="@layout/weather_widget_layout"
    android:description="@string/weather_widget_description"
    android:resizeMode="horizontal|vertical"
    android:widgetCategory="home_screen"
    android:previewImage="@mipmap/ic_launcher" />
```

**Note**: `updatePeriodMillis="1800000"` = 30 minutes

#### 2.4 Add String Resource

**File**: `android/app/src/main/res/values/strings.xml`

```xml
<string name="weather_widget_description">Current weather and temperature</string>
```

#### 2.5 Create Widget Provider (Kotlin)

**File**: `android/app/src/main/kotlin/com/example/iwidgets/WeatherWidgetProvider.kt`

```kotlin
package com.example.iwidgets

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews
import android.app.PendingIntent

class WeatherWidgetProvider : AppWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        appWidgetIds.forEach { widgetId ->
            updateWeatherWidget(context, appWidgetManager, widgetId)
        }
    }

    private fun updateWeatherWidget(
        context: Context,
        appWidgetManager: AppWidgetManager,
        widgetId: Int
    ) {
        val views = RemoteViews(context.packageName, R.layout.weather_widget_layout).apply {

            // Get weather data from SharedPreferences or API
            val prefs = context.getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
            val temperature = prefs.getInt("flutter.weather_temp", 72)
            val condition = prefs.getString("flutter.weather_condition", "Sunny") ?: "Sunny"
            val location = prefs.getString("flutter.weather_location", "Location") ?: "Location"

            // Get weather icon based on condition
            val weatherIcon = getWeatherIcon(condition)

            // Update views
            setTextViewText(R.id.widget_weather_icon, weatherIcon)
            setTextViewText(R.id.widget_temperature, "$temperature°")
            setTextViewText(R.id.widget_location, location)
            setTextViewText(R.id.widget_condition, condition)

            // Set click listener to open app
            val intent = Intent(context, MainActivity::class.java)
            val pendingIntent = PendingIntent.getActivity(
                context,
                0,
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            setOnClickPendingIntent(R.id.widget_temperature, pendingIntent)
        }

        appWidgetManager.updateAppWidget(widgetId, views)
    }

    private fun getWeatherIcon(condition: String): String {
        return when (condition.lowercase()) {
            "sunny", "clear" -> "☀️"
            "cloudy", "partly cloudy" -> "⛅"
            "rainy", "rain" -> "🌧️"
            "stormy", "thunderstorm" -> "⛈️"
            "snowy", "snow" -> "❄️"
            else -> "🌤️"
        }
    }
}
```

#### 2.6 Register in AndroidManifest

**File**: `android/app/src/main/AndroidManifest.xml`

Add inside `<application>` tag:

```xml
<!-- Weather Widget -->
<receiver
    android:name=".WeatherWidgetProvider"
    android:exported="true">
    <intent-filter>
        <action android:name="android.appwidget.action.APPWIDGET_UPDATE" />
    </intent-filter>
    <meta-data
        android:name="android.appwidget.provider"
        android:resource="@xml/weather_widget_info" />
</receiver>
```

---

### Step 3: Create iOS Widget

#### 3.1 Create Swift Widget File

**File**: `ios/CounterWidget/WeatherWidget.swift`

```swift
import WidgetKit
import SwiftUI

// MARK: - Weather Timeline Provider
struct WeatherProvider: TimelineProvider {
    func placeholder(in context: Context) -> WeatherEntry {
        WeatherEntry(date: Date(), temperature: 72, condition: "Sunny", location: "Location")
    }

    func getSnapshot(in context: Context, completion: @escaping (WeatherEntry) -> ()) {
        let entry = fetchWeatherData()
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        let entry = fetchWeatherData()

        // Update every 30 minutes
        let nextUpdate = Calendar.current.date(byAdding: .minute, value: 30, to: Date())!
        let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
        completion(timeline)
    }

    private func fetchWeatherData() -> WeatherEntry {
        let sharedDefaults = UserDefaults(suiteName: "group.com.example.iwidgets")
        let temperature = sharedDefaults?.integer(forKey: "weather_temp") ?? 72
        let condition = sharedDefaults?.string(forKey: "weather_condition") ?? "Sunny"
        let location = sharedDefaults?.string(forKey: "weather_location") ?? "Location"

        return WeatherEntry(
            date: Date(),
            temperature: temperature,
            condition: condition,
            location: location
        )
    }
}

// MARK: - Weather Entry
struct WeatherEntry: TimelineEntry {
    let date: Date
    let temperature: Int
    let condition: String
    let location: String
}

// MARK: - Weather Widget View
struct WeatherWidgetEntryView : View {
    var entry: WeatherProvider.Entry
    @Environment(\.widgetFamily) var widgetFamily

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.31, green: 0.76, blue: 0.97),
                    Color(red: 0.16, green: 0.71, blue: 0.96),
                    Color(red: 0.01, green: 0.66, blue: 0.96)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(spacing: 8) {
                // Weather Icon
                Text(weatherIcon(for: entry.condition))
                    .font(.system(size: widgetFamily == .systemSmall ? 40 : 50))

                // Temperature
                Text("\(entry.temperature)°")
                    .font(.system(size: widgetFamily == .systemSmall ? 32 : 36, weight: .bold))
                    .foregroundColor(.white)

                // Location
                Text(entry.location)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white.opacity(0.9))

                // Condition
                Text(entry.condition)
                    .font(.system(size: 10))
                    .foregroundColor(.white.opacity(0.8))
            }
            .padding()
        }
    }

    private func weatherIcon(for condition: String) -> String {
        switch condition.lowercased() {
        case "sunny", "clear":
            return "☀️"
        case "cloudy", "partly cloudy":
            return "⛅"
        case "rainy", "rain":
            return "🌧️"
        case "stormy", "thunderstorm":
            return "⛈️"
        case "snowy", "snow":
            return "❄️"
        default:
            return "🌤️"
        }
    }
}

// MARK: - Weather Widget Configuration
struct WeatherWidget: Widget {
    let kind: String = "WeatherWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: WeatherProvider()) { entry in
            WeatherWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Weather")
        .description("Current weather conditions and temperature.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

// MARK: - Preview
struct WeatherWidget_Previews: PreviewProvider {
    static var previews: some View {
        WeatherWidgetEntryView(entry: WeatherEntry(
            date: Date(),
            temperature: 72,
            condition: "Sunny",
            location: "San Francisco"
        ))
        .previewContext(WidgetPreviewContext(family: .systemSmall))
    }
}
```

#### 3.2 Add to Widget Bundle

**File**: `ios/CounterWidget/CounterWidgetBundle.swift`

```swift
@main
struct CounterWidgetBundle: WidgetBundle {
    var body: some Widget {
        CounterWidget()
        ClockWidget()
        WeatherWidget()  // ← Add this line
    }
}
```

#### 3.3 Add File to Xcode Target

1. Open Xcode: `open ios/Runner.xcworkspace`
2. Right-click on `CounterWidget` folder
3. Select **Add Files to "CounterWidget"...**
4. Choose `WeatherWidget.swift`
5. Make sure **CounterWidget** target is checked
6. Click **Add**

---

### Step 4: Create Flutter Service (Optional)

If your widget needs data from the Flutter app:

**File**: `lib/services/weather_service.dart`

```dart
import 'package:home_widget/home_widget.dart';

class WeatherService {
  static Future<void> updateWeather({
    required int temperature,
    required String condition,
    required String location,
  }) async {
    try {
      await HomeWidget.saveWidgetData<int>('weather_temp', temperature);
      await HomeWidget.saveWidgetData<String>('weather_condition', condition);
      await HomeWidget.saveWidgetData<String>('weather_location', location);

      await HomeWidget.updateWidget(
        androidName: 'WeatherWidgetProvider',
        iOSName: 'WeatherWidget',
      );
    } catch (e) {
      print('Error updating weather widget: $e');
    }
  }
}
```

**Use in your app:**

```dart
// Update weather widget with new data
await WeatherService.updateWeather(
  temperature: 72,
  condition: 'Sunny',
  location: 'San Francisco',
);
```

---

## Widget Design Best Practices

### 1. **Keep It Simple**
- Show only essential information
- Avoid clutter
- Use clear, readable fonts

### 2. **Design for Multiple Sizes**
```dart
// Adjust based on widget size
@Environment(\.widgetFamily) var widgetFamily

var fontSize: CGFloat {
    widgetFamily == .systemSmall ? 24 : 32
}
```

### 3. **Use Appropriate Colors**
- High contrast for readability
- Consider light/dark mode
- Use gradients for visual appeal

### 4. **Update Frequency**
| Widget Type | Update Interval |
|-------------|----------------|
| Clock | Every minute |
| Weather | 30 minutes |
| News | 1 hour |
| Calendar | When data changes |

### 5. **Handle Errors Gracefully**
```kotlin
// Show fallback data if fetch fails
val temperature = prefs.getInt("flutter.weather_temp", 72) // Default: 72°
```

### 6. **Optimize for Battery**
- Avoid frequent updates
- Use system broadcasts when possible
- Cache data locally

---

## Testing Your Widget

### Android Testing

1. **Build and Run**
   ```bash
   flutter run -d android
   ```

2. **Add Widget**
   - Long press home screen → Widgets → iWidgets → Your Widget

3. **Test Updates**
   ```bash
   # Force widget update
   adb shell am broadcast -a android.appwidget.action.APPWIDGET_UPDATE
   ```

4. **Check Logs**
   ```bash
   adb logcat | grep WeatherWidget
   ```

### iOS Testing

1. **Build and Run**
   ```bash
   flutter run -d ios
   ```

2. **Add Widget**
   - Long press home screen → + → Your Widget

3. **Debug in Xcode**
   - Select Widget Extension scheme
   - Run with debugger attached

4. **Check Console**
   - Window → Devices and Simulators → View Device Logs

---

## Common Issues & Solutions

### Issue: Widget not showing in picker

**Android:**
- Check `AndroidManifest.xml` registration
- Verify XML file names match

**iOS:**
- Ensure Swift file is in Widget Extension target
- Check `CounterWidgetBundle.swift` includes widget

### Issue: Widget not updating

**Android:**
- Check `updatePeriodMillis` in widget info
- Verify SharedPreferences key names

**iOS:**
- Check App Group configuration
- Verify UserDefaults suite name matches

### Issue: Layout issues

**Android:**
- Test on multiple screen densities
- Use `dp` units, not `px`

**iOS:**
- Test both Small and Medium sizes
- Use `.scaledToFit()` for flexible layouts

---

## Quick Checklist

Before considering your widget complete:

- [ ] Widget model added to `widget_model.dart`
- [ ] Android layout XML created
- [ ] Android background drawable created
- [ ] Android widget info XML created
- [ ] Android provider (Kotlin) created
- [ ] String resource added
- [ ] Registered in `AndroidManifest.xml`
- [ ] iOS Swift file created
- [ ] Added to `CounterWidgetBundle.swift`
- [ ] Added to Xcode target
- [ ] Tested on Android device/emulator
- [ ] Tested on iOS device/simulator
- [ ] Verified updates work correctly
- [ ] Checked both small and medium sizes

---

## 🎉 You're Done!

Your new widget should now appear in the app's gallery and be available to add to the home screen!

**Want to see more examples?** Check out:
- [ClockWidgetProvider.kt](../android/app/src/main/kotlin/com/example/iwidgets/ClockWidgetProvider.kt)
- [ClockWidget.swift](../ios/CounterWidget/ClockWidget.swift)
- [CounterWidgetProvider.kt](../android/app/src/main/kotlin/com/example/iwidgets/CounterWidgetProvider.kt)

**Need help?** Open an issue or check the documentation!
