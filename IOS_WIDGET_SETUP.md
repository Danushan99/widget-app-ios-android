# iOS Widget Extension Setup Guide

Since Flutter cannot automatically create iOS widget extensions, you need to manually set them up in Xcode. Follow these steps:

## Step 1: Open Xcode

```bash
cd ios
open Runner.xcworkspace
```

## Step 2: Create Widget Extension

1. In Xcode, go to **File → New → Target**
2. Select **Widget Extension**
3. Configure the extension:
   - **Product Name**: `CounterWidget`
   - **Team**: Select your development team
   - **Bundle Identifier**: `com.example.iwidgets.CounterWidget`
   - **Include Configuration Intent**: Uncheck this (we don't need it for simple widgets)
4. Click **Finish**
5. When asked to activate the scheme, click **Activate**

## Step 3: Configure App Groups

Both your main app and widget extension need to share data using App Groups.

### 3.1 For Main App (Runner)
1. Select **Runner** target in Xcode
2. Go to **Signing & Capabilities**
3. Click **+ Capability**
4. Add **App Groups**
5. Click **+** and create: `group.com.example.iwidgets`
6. Check the checkbox to enable it

### 3.2 For Widget Extension (CounterWidget)
1. Select **CounterWidget** target in Xcode
2. Go to **Signing & Capabilities**
3. Click **+ Capability**
4. Add **App Groups**
5. Click **+** and add the same: `group.com.example.iwidgets`
6. Check the checkbox to enable it

## Step 4: Replace Widget Code

Open `CounterWidget/CounterWidget.swift` and replace the entire content with:

```swift
import WidgetKit
import SwiftUI

// MARK: - Timeline Provider
struct CounterProvider: TimelineProvider {
    func placeholder(in context: Context) -> CounterEntry {
        CounterEntry(date: Date(), counter: 0, title: "Counter Widget")
    }

    func getSnapshot(in context: Context, completion: @escaping (CounterEntry) -> ()) {
        let sharedDefaults = UserDefaults(suiteName: "group.com.example.iwidgets")
        let counter = sharedDefaults?.integer(forKey: "counter") ?? 0
        let title = sharedDefaults?.string(forKey: "title") ?? "Counter Widget"

        let entry = CounterEntry(date: Date(), counter: counter, title: title)
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        let sharedDefaults = UserDefaults(suiteName: "group.com.example.iwidgets")
        let counter = sharedDefaults?.integer(forKey: "counter") ?? 0
        let title = sharedDefaults?.string(forKey: "title") ?? "Counter Widget"

        let entry = CounterEntry(date: Date(), counter: counter, title: title)

        // Update every 5 minutes
        let nextUpdate = Calendar.current.date(byAdding: .minute, value: 5, to: Date())!
        let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
        completion(timeline)
    }
}

// MARK: - Entry
struct CounterEntry: TimelineEntry {
    let date: Date
    let counter: Int
    let title: String
}

// MARK: - Widget View
struct CounterWidgetEntryView : View {
    var entry: CounterProvider.Entry

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color(red: 0.40, green: 0.23, blue: 0.72),
                                           Color(red: 0.32, green: 0.18, blue: 0.66)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(spacing: 8) {
                Text(entry.title)
                    .font(.headline)
                    .foregroundColor(.white)

                Text("\(entry.counter)")
                    .font(.system(size: 48, weight: .bold, design: .rounded))
                    .foregroundColor(.white)

                Text("Tap to open app")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.7))
            }
            .padding()
        }
    }
}

// MARK: - Widget Configuration
@main
struct CounterWidget: Widget {
    let kind: String = "CounterWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: CounterProvider()) { entry in
            CounterWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Counter Widget")
        .description("Display the counter value from your app.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

// MARK: - Preview
struct CounterWidget_Previews: PreviewProvider {
    static var previews: some View {
        CounterWidgetEntryView(entry: CounterEntry(date: Date(), counter: 42, title: "Counter Widget"))
            .previewContext(WidgetPreviewContext(family: .systemSmall))
    }
}
```

## Step 5: Build and Run

1. Select **Runner** scheme (not CounterWidget scheme)
2. Choose your device or simulator
3. Click **Run** (▶️)

## Step 6: Add Widget to Home Screen

### iOS Device
1. Long press on the home screen
2. Tap the **+** button in the top-left corner
3. Search for **iWidgets** or scroll to find it
4. Select **CounterWidget**
5. Choose a widget size (Small or Medium)
6. Tap **Add Widget**
7. Tap **Done**

### iOS Simulator
1. Long press anywhere on the home screen
2. Tap the **+** button
3. Find **CounterWidget**
4. Add to home screen

## Step 7: Test

1. Open your Flutter app
2. Tap the **+** button to increment the counter
3. Go back to the home screen
4. The widget should update to show the new counter value
5. Tap the widget to open the app

## Troubleshooting

### Widget not updating?
- Make sure App Groups are properly configured
- Check that both targets use the same App Group ID
- Verify the App Group ID in `lib/services/widget_service.dart` matches Xcode

### Widget not showing?
- Clean build folder: **Product → Clean Build Folder**
- Delete the app from device/simulator and reinstall
- Check Console for errors: **Window → Devices and Simulators → View Device Logs**

### Build errors?
- Make sure your iOS deployment target is 14.0 or higher
- Update CocoaPods: `cd ios && pod install`

## Advanced Configuration

### Refresh Widget from Background
To update the widget when the app is in the background, you can use background fetch or push notifications to trigger widget updates.

### Multiple Widget Sizes
The current widget supports `.systemSmall` and `.systemMedium`. You can add `.systemLarge` for a bigger widget by modifying the `.supportedFamilies()` line.

### Custom Intents
For configurable widgets where users can set options, you'll need to create an Intent Definition file and enable "Include Configuration Intent" when creating the extension.
