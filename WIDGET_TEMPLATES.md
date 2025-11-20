# Widget Templates - Copy & Paste

Quick copy-paste templates for creating new widgets fast.

## 📋 Quick Template Selection

| Template | Use Case | Complexity |
|----------|----------|------------|
| [Simple Display](#1-simple-display-template) | Show single value | ⭐ Easy |
| [Dual Metric](#2-dual-metric-template) | Compare two values | ⭐⭐ Medium |
| [List View](#3-list-view-template) | Show multiple items | ⭐⭐ Medium |
| [Interactive](#4-interactive-widget-template) | Buttons/actions | ⭐⭐⭐ Advanced |

---

## 1. Simple Display Template

**Perfect for**: Weather, Clock, Battery, Single stat

### Android Layout (`simple_widget_layout.xml`)
```xml
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:orientation="vertical"
    android:padding="16dp"
    android:background="@drawable/simple_widget_background"
    android:gravity="center">

    <!-- Main Icon/Emoji -->
    <TextView
        android:id="@+id/widget_icon"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:text="📊"
        android:textSize="48sp" />

    <!-- Main Value -->
    <TextView
        android:id="@+id/widget_value"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:text="100"
        android:textColor="#FFFFFF"
        android:textSize="48sp"
        android:textStyle="bold"
        android:paddingTop="8dp" />

    <!-- Label -->
    <TextView
        android:id="@+id/widget_label"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:text="Label"
        android:textColor="#B0FFFFFF"
        android:textSize="14sp"
        android:paddingTop="4dp" />

</LinearLayout>
```

### Android Background (`simple_widget_background.xml`)
```xml
<?xml version="1.0" encoding="utf-8"?>
<shape xmlns:android="http://schemas.android.com/apk/res/android"
    android:shape="rectangle">
    <gradient
        android:angle="135"
        android:startColor="#YOUR_START_COLOR"
        android:endColor="#YOUR_END_COLOR"
        android:type="linear" />
    <corners android:radius="20dp" />
</shape>
```

### Android Provider (`SimpleWidgetProvider.kt`)
```kotlin
package com.example.iwidgets

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.widget.RemoteViews
import android.app.PendingIntent
import android.content.Intent

class SimpleWidgetProvider : AppWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        appWidgetIds.forEach { widgetId ->
            updateWidget(context, appWidgetManager, widgetId)
        }
    }

    private fun updateWidget(
        context: Context,
        appWidgetManager: AppWidgetManager,
        widgetId: Int
    ) {
        val views = RemoteViews(context.packageName, R.layout.simple_widget_layout).apply {

            // Get data from SharedPreferences
            val prefs = context.getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
            val value = prefs.getInt("flutter.widget_value", 0)
            val label = prefs.getString("flutter.widget_label", "Label") ?: "Label"

            // Update views
            setTextViewText(R.id.widget_value, value.toString())
            setTextViewText(R.id.widget_label, label)

            // Set click listener
            val intent = Intent(context, MainActivity::class.java)
            val pendingIntent = PendingIntent.getActivity(
                context,
                0,
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            setOnClickPendingIntent(R.id.widget_value, pendingIntent)
        }

        appWidgetManager.updateAppWidget(widgetId, views)
    }
}
```

### iOS Widget (`SimpleWidget.swift`)
```swift
import WidgetKit
import SwiftUI

struct SimpleProvider: TimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), value: 100, label: "Label")
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = fetchData()
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        let entry = fetchData()
        let nextUpdate = Calendar.current.date(byAdding: .minute, value: 15, to: Date())!
        let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
        completion(timeline)
    }

    private func fetchData() -> SimpleEntry {
        let sharedDefaults = UserDefaults(suiteName: "group.com.example.iwidgets")
        let value = sharedDefaults?.integer(forKey: "widget_value") ?? 100
        let label = sharedDefaults?.string(forKey: "widget_label") ?? "Label"
        return SimpleEntry(date: Date(), value: value, label: label)
    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
    let value: Int
    let label: String
}

struct SimpleWidgetEntryView : View {
    var entry: SimpleProvider.Entry

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(hex: "YOUR_START_COLOR"),
                    Color(hex: "YOUR_END_COLOR")
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(spacing: 8) {
                Text("📊")
                    .font(.system(size: 48))

                Text("\(entry.value)")
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(.white)

                Text(entry.label)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.8))
            }
            .padding()
        }
    }
}

struct SimpleWidget: Widget {
    let kind: String = "SimpleWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: SimpleProvider()) { entry in
            SimpleWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Simple Widget")
        .description("Display a single value.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

// Color extension helper
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6: // RGB
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
```

---

## 2. Dual Metric Template

**Perfect for**: Compare two stats, Before/After, High/Low

### Android Layout (`dual_widget_layout.xml`)
```xml
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:orientation="horizontal"
    android:padding="16dp"
    android:background="@drawable/dual_widget_background"
    android:weightSum="2">

    <!-- Left Metric -->
    <LinearLayout
        android:layout_width="0dp"
        android:layout_height="match_parent"
        android:layout_weight="1"
        android:orientation="vertical"
        android:gravity="center">

        <TextView
            android:id="@+id/widget_left_value"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:text="72°"
            android:textColor="#FFFFFF"
            android:textSize="32sp"
            android:textStyle="bold" />

        <TextView
            android:id="@+id/widget_left_label"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:text="Current"
            android:textColor="#B0FFFFFF"
            android:textSize="12sp"
            android:paddingTop="4dp" />

    </LinearLayout>

    <!-- Divider -->
    <View
        android:layout_width="1dp"
        android:layout_height="match_parent"
        android:background="#40FFFFFF"
        android:layout_marginVertical="8dp" />

    <!-- Right Metric -->
    <LinearLayout
        android:layout_width="0dp"
        android:layout_height="match_parent"
        android:layout_weight="1"
        android:orientation="vertical"
        android:gravity="center">

        <TextView
            android:id="@+id/widget_right_value"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:text="85°"
            android:textColor="#FFFFFF"
            android:textSize="32sp"
            android:textStyle="bold" />

        <TextView
            android:id="@+id/widget_right_label"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:text="High"
            android:textColor="#B0FFFFFF"
            android:textSize="12sp"
            android:paddingTop="4dp" />

    </LinearLayout>

</LinearLayout>
```

### iOS Dual Widget View
```swift
struct DualWidgetEntryView : View {
    var entry: DualProvider.Entry

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(hex: "START_COLOR"),
                    Color(hex: "END_COLOR")
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            HStack(spacing: 0) {
                // Left Metric
                VStack(spacing: 4) {
                    Text(entry.leftValue)
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.white)

                    Text(entry.leftLabel)
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.8))
                }
                .frame(maxWidth: .infinity)

                // Divider
                Rectangle()
                    .fill(Color.white.opacity(0.25))
                    .frame(width: 1)
                    .padding(.vertical, 8)

                // Right Metric
                VStack(spacing: 4) {
                    Text(entry.rightValue)
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.white)

                    Text(entry.rightLabel)
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.8))
                }
                .frame(maxWidth: .infinity)
            }
            .padding()
        }
    }
}
```

---

## 3. List View Template

**Perfect for**: Tasks, News, Calendar events

### Android Layout (`list_widget_layout.xml`)
```xml
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:orientation="vertical"
    android:padding="16dp"
    android:background="@drawable/list_widget_background">

    <!-- Header -->
    <TextView
        android:id="@+id/widget_list_title"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:text="My List"
        android:textColor="#FFFFFF"
        android:textSize="18sp"
        android:textStyle="bold"
        android:paddingBottom="8dp" />

    <!-- List Items -->
    <TextView
        android:id="@+id/widget_list_item1"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:text="• Item 1"
        android:textColor="#FFFFFF"
        android:textSize="14sp"
        android:paddingVertical="4dp" />

    <TextView
        android:id="@+id/widget_list_item2"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:text="• Item 2"
        android:textColor="#FFFFFF"
        android:textSize="14sp"
        android:paddingVertical="4dp" />

    <TextView
        android:id="@+id/widget_list_item3"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:text="• Item 3"
        android:textColor="#FFFFFF"
        android:textSize="14sp"
        android:paddingVertical="4dp" />

</LinearLayout>
```

### iOS List Widget
```swift
struct ListWidgetEntryView : View {
    var entry: ListProvider.Entry

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(hex: "START_COLOR"),
                    Color(hex: "END_COLOR")
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(alignment: .leading, spacing: 8) {
                // Header
                Text(entry.title)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.bottom, 4)

                // List Items
                ForEach(entry.items, id: \.self) { item in
                    HStack(spacing: 8) {
                        Text("•")
                            .foregroundColor(.white)
                        Text(item)
                            .font(.system(size: 14))
                            .foregroundColor(.white)
                    }
                }

                Spacer()
            }
            .padding()
        }
    }
}
```

---

## 4. Interactive Widget Template

**Perfect for**: Toggles, Buttons, Controls

**Note**: Requires iOS 17+ for interactive widgets

### iOS Interactive Widget
```swift
import AppIntents

// Define action
struct ToggleAction: AppIntent {
    static var title: LocalizedStringResource = "Toggle"

    func perform() async throws -> some IntentResult {
        // Perform action
        let sharedDefaults = UserDefaults(suiteName: "group.com.example.iwidgets")
        let currentState = sharedDefaults?.bool(forKey: "toggle_state") ?? false
        sharedDefaults?.set(!currentState, forKey: "toggle_state")

        return .result()
    }
}

struct InteractiveWidgetView : View {
    var entry: InteractiveProvider.Entry

    var body: some View {
        ZStack {
            Color.blue.gradient

            VStack(spacing: 16) {
                Text(entry.isOn ? "ON" : "OFF")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)

                Button(intent: ToggleAction()) {
                    Image(systemName: entry.isOn ? "lightbulb.fill" : "lightbulb")
                        .font(.system(size: 40))
                        .foregroundColor(.white)
                }
                .buttonStyle(.plain)
            }
            .padding()
        }
    }
}
```

---

## 🎨 Color Palette Library

```swift
// Paste these into your iOS widget file

// Blues
Color(hex: "1E88E5"), Color(hex: "1565C0")  // Material Blue
Color(hex: "00BCD4"), Color(hex: "0097A7")  // Cyan
Color(hex: "5C6BC0"), Color(hex: "3F51B5")  // Indigo

// Purples
Color(hex: "673AB7"), Color(hex: "512DA8")  // Deep Purple
Color(hex: "9C27B0"), Color(hex: "7B1FA2")  // Purple

// Greens
Color(hex: "4CAF50"), Color(hex: "388E3C")  // Green
Color(hex: "009688"), Color(hex: "00796B")  // Teal

// Oranges/Reds
Color(hex: "FF9800"), Color(hex: "F57C00")  // Orange
Color(hex: "FF5722"), Color(hex: "E64A19")  // Deep Orange

// Pinks
Color(hex: "E91E63"), Color(hex: "C2185B")  // Pink
Color(hex: "F06292"), Color(hex: "EC407A")  // Light Pink

// Neutrals
Color(hex: "607D8B"), Color(hex: "455A64")  // Blue Grey
Color(hex: "757575"), Color(hex: "424242")  // Grey
```

---

## 📦 Checklist for Each Template

When using a template:

- [ ] Replace `simple_widget` with your widget name
- [ ] Update package name (`com.example.iwidgets`)
- [ ] Change color hex codes
- [ ] Update icon/emoji
- [ ] Modify text labels
- [ ] Adjust font sizes for your content
- [ ] Set appropriate `updatePeriodMillis`
- [ ] Create corresponding widget info XML
- [ ] Add to `AndroidManifest.xml`
- [ ] Add to iOS `WidgetBundle`
- [ ] Update `widget_model.dart`
- [ ] Test on both platforms

---

## 🚀 Quick Start Command

```bash
# 1. Copy template files
# 2. Find and replace:
#    - "Simple" → "YourWidget"
#    - "simple" → "yourwidget"
#    - "YOUR_START_COLOR" → actual hex
#    - "YOUR_END_COLOR" → actual hex

# 3. Register widget
# Android: Add to AndroidManifest.xml
# iOS: Add to CounterWidgetBundle.swift

# 4. Update model
# Add to lib/models/widget_model.dart

# 5. Build and test
flutter run
```

---

**Copy, customize, and ship! 🚀**
