# Widget Design Patterns & Templates

Quick reference for common widget layouts and patterns.

## 📐 Layout Patterns

### 1. **Centered Content** (Clock, Weather)
```
┌──────────────┐
│              │
│      🕐      │
│    12:34     │
│   Monday     │
│              │
└──────────────┘
```

**Best for**: Time, Weather, Single metrics

**Android Layout**:
```xml
<LinearLayout
    android:orientation="vertical"
    android:gravity="center">
    <!-- Content here -->
</LinearLayout>
```

**iOS SwiftUI**:
```swift
VStack(spacing: 8) {
    // Content here
}
.padding()
```

---

### 2. **Top-Aligned with Icon** (Apps, Shortcuts)
```
┌──────────────┐
│ 📱  App Name │
│              │
│   Content    │
│              │
└──────────────┘
```

**Best for**: App shortcuts, Quick actions

**Android**:
```xml
<LinearLayout
    android:orientation="vertical"
    android:gravity="top">
    <LinearLayout
        android:orientation="horizontal">
        <!-- Icon + Title -->
    </LinearLayout>
    <!-- Content -->
</LinearLayout>
```

---

### 3. **Grid Layout** (Calendar, Photos)
```
┌──────────────┐
│ Mon Tue Wed  │
│  1   2   3   │
│  8   9  10   │
│ 15  16  17   │
└──────────────┘
```

**Best for**: Calendars, Photo grids, Stats

**Android**:
```xml
<GridLayout
    android:columnCount="3"
    android:rowCount="4">
    <!-- Grid items -->
</GridLayout>
```

**iOS**:
```swift
LazyVGrid(columns: [
    GridItem(.flexible()),
    GridItem(.flexible()),
    GridItem(.flexible())
]) {
    // Grid items
}
```

---

### 4. **List/Stack** (Tasks, News)
```
┌──────────────┐
│ • Task 1     │
│ • Task 2     │
│ • Task 3     │
│              │
└──────────────┘
```

**Best for**: Lists, Tasks, News headlines

**Android**:
```xml
<LinearLayout
    android:orientation="vertical"
    android:gravity="start">
    <!-- List items -->
</LinearLayout>
```

**iOS**:
```swift
VStack(alignment: .leading, spacing: 8) {
    // List items
}
```

---

### 5. **Split View** (Dual metrics)
```
┌──────────────┐
│ 72°  │ 🌡️   │
│ Temp │ Feel  │
│      │ 68°   │
└──────────────┘
```

**Best for**: Comparisons, Multiple metrics

**Android**:
```xml
<LinearLayout
    android:orientation="horizontal"
    android:weightSum="2">
    <LinearLayout android:layout_weight="1">
        <!-- Left content -->
    </LinearLayout>
    <LinearLayout android:layout_weight="1">
        <!-- Right content -->
    </LinearLayout>
</LinearLayout>
```

---

## 🎨 Color Schemes

### Gradient Templates

```kotlin
// Cool Blue (Weather, Clock)
gradient: Gradient(colors: [
    Color(red: 0.31, green: 0.76, blue: 0.97),
    Color(red: 0.01, green: 0.66, blue: 0.96)
])

// Warm Sunset (Calendar, Events)
gradient: Gradient(colors: [
    Color(red: 1.0, green: 0.60, blue: 0.20),
    Color(red: 1.0, green: 0.35, blue: 0.35)
])

// Purple Deep (Counter, Stats)
gradient: Gradient(colors: [
    Color(red: 0.40, green: 0.23, blue: 0.72),
    Color(red: 0.32, green: 0.18, blue: 0.66)
])

// Green Fresh (Fitness, Health)
gradient: Gradient(colors: [
    Color(red: 0.30, green: 0.85, blue: 0.50),
    Color(red: 0.15, green: 0.70, blue: 0.40)
])

// Dark Elegant (Music, Media)
gradient: Gradient(colors: [
    Color(red: 0.15, green: 0.15, blue: 0.20),
    Color(red: 0.10, green: 0.10, blue: 0.15)
])
```

---

## 📏 Size Guidelines

### Widget Dimensions

| Size | Android (dp) | iOS (points) | Grid Cells |
|------|-------------|--------------|------------|
| Small | 70×70 | 158×158 | 2×2 |
| Medium | 160×70 | 360×158 | 4×2 |
| Large | 160×160 | 360×376 | 4×4 |

### Typography Scale

```swift
// iOS
.font(.system(size: 48, weight: .ultraLight))  // Main display
.font(.system(size: 24, weight: .semibold))    // Secondary
.font(.system(size: 14, weight: .medium))      // Labels
.font(.system(size: 10))                       // Captions
```

```xml
<!-- Android -->
android:textSize="56sp"  <!-- Main display -->
android:textSize="24sp"  <!-- Secondary -->
android:textSize="14sp"  <!-- Labels -->
android:textSize="10sp"  <!-- Captions -->
```

---

## 🔤 Font Weights

### iOS
```swift
.ultraLight  // Very thin
.thin        // Thin
.light       // Light
.regular     // Normal
.medium      // Medium
.semibold    // Semi-bold
.bold        // Bold
.black       // Extra bold
```

### Android
```xml
android:textStyle="normal"
android:textStyle="bold"
android:fontFamily="sans-serif-light"
android:fontFamily="sans-serif-thin"
android:fontFamily="sans-serif-medium"
```

---

## 🎯 Common Widget Types

### 1. **Information Display**
- Clock
- Weather
- Date
- Battery
- Storage

**Pattern**: Centered, Large text, Icon

### 2. **Quick Actions**
- App shortcuts
- Settings toggles
- Smart home controls

**Pattern**: Icon + label, Grid layout

### 3. **Data Visualization**
- Charts
- Graphs
- Progress bars
- Stats

**Pattern**: Visual elements, Compact

### 4. **Content Feed**
- News headlines
- Social media
- RSS feeds
- Photos

**Pattern**: List/Stack, Scrollable

### 5. **Productivity**
- Tasks
- Calendar
- Reminders
- Notes

**Pattern**: List, Checkboxes

---

## 📱 Responsive Design

### Adjust for Widget Size

**iOS**:
```swift
@Environment(\.widgetFamily) var widgetFamily

var fontSize: CGFloat {
    switch widgetFamily {
    case .systemSmall:
        return 24
    case .systemMedium:
        return 32
    case .systemLarge:
        return 40
    @unknown default:
        return 24
    }
}
```

**Android**:
```kotlin
// Create separate layouts for different sizes
// layout/widget_small.xml
// layout/widget_medium.xml
// layout/widget_large.xml

val layoutId = when {
    width < 160 -> R.layout.widget_small
    width < 320 -> R.layout.widget_medium
    else -> R.layout.widget_large
}
```

---

## 🌈 Emoji Icons Reference

Quick copy-paste emojis for widget icons:

### Time & Calendar
⏰ 🕐 📅 📆 ⏱️ ⌚

### Weather
☀️ 🌤️ ⛅ ☁️ 🌧️ ⛈️ 🌩️ ❄️ 🌨️ 🌪️ 🌈

### Numbers & Stats
🔢 📊 📈 📉 💯 ➕ ➖ ✖️ ➗

### Activities
🏃 🚴 🏊 ⚽ 🏀 🎾 ⛳ 🎯

### Media
🎵 🎶 🎧 📻 🎤 🎸 📺 🎬 📷 📸

### Health & Fitness
❤️ 💪 🏥 💊 🩺 🧘 🧘‍♀️

### Productivity
✅ ☑️ 📝 📌 📍 🔖 📎 📋

### Nature
🌲 🌳 🌴 🌱 🌿 🍃 🌾 🌺 🌻 🌷

### Food & Drink
☕ 🍕 🍔 🍟 🌮 🥗 🍎 🍌 🍇

### Transportation
🚗 🚕 🚙 ✈️ 🚀 🚁 🚂 🚆 🚇

---

## 💡 Design Tips

### 1. **Contrast is Key**
```swift
// Good
Text("72°")
    .foregroundColor(.white)
    .background(Color.blue)

// Better
Text("72°")
    .foregroundColor(.white)
    .shadow(radius: 2)  // Adds depth
```

### 2. **Use Opacity for Hierarchy**
```swift
Text("Main Info")
    .foregroundColor(.white)           // 100% opacity

Text("Secondary")
    .foregroundColor(.white.opacity(0.8))   // 80%

Text("Tertiary")
    .foregroundColor(.white.opacity(0.6))   // 60%
```

### 3. **Spacing Matters**
```swift
VStack(spacing: 8) {    // Small spacing for related items
    // Content
}

VStack(spacing: 16) {   // Medium spacing for sections
    // Content
}
```

### 4. **Round Corners**
```xml
<!-- Android -->
<corners android:radius="16dp" />  <!-- Standard -->
<corners android:radius="20dp" />  <!-- Large -->
<corners android:radius="24dp" />  <!-- Extra large -->
```

```swift
// iOS
.cornerRadius(16)  // Standard
.cornerRadius(20)  // Large
```

---

## 📦 Widget Component Library

### Reusable Components

**Android - Rounded Container**:
```xml
<!-- res/drawable/rounded_container.xml -->
<shape android:shape="rectangle">
    <solid android:color="#FFFFFF" />
    <corners android:radius="12dp" />
    <padding android:padding="8dp" />
</shape>
```

**iOS - Card View**:
```swift
struct WidgetCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding()
            .background(Color.white)
            .cornerRadius(16)
            .shadow(radius: 4)
    }
}
```

---

## 🎨 Theme System

### Create Consistent Themes

**Define Colors**:
```swift
// iOS
extension Color {
    static let widgetPrimary = Color(red: 0.40, green: 0.23, blue: 0.72)
    static let widgetSecondary = Color(red: 0.32, green: 0.18, blue: 0.66)
    static let widgetText = Color.white
    static let widgetSubtext = Color.white.opacity(0.8)
}
```

```kotlin
// Android - colors.xml
<color name="widget_primary">#673AB7</color>
<color name="widget_secondary">#512DA8</color>
<color name="widget_text">#FFFFFF</color>
<color name="widget_subtext">#CCFFFFFF</color>
```

---

## ✅ Pre-launch Checklist

Before publishing your widget:

- [ ] Looks good on both small and medium sizes
- [ ] Text is readable on all backgrounds
- [ ] Works in light mode
- [ ] Works in dark mode (if supported)
- [ ] Updates at appropriate intervals
- [ ] Handles missing data gracefully
- [ ] Tap action works
- [ ] Tested on multiple devices
- [ ] Follows platform guidelines
- [ ] Has appropriate padding
- [ ] Colors are accessible (WCAG compliant)

---

## 🔗 Resources

- [Material Design Widgets](https://material.io/components)
- [iOS Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/widgets)
- [Android Widget Design](https://developer.android.com/guide/topics/appwidgets/design)
- [Emoji Reference](https://emojipedia.org/)

---

**Happy Designing!** 🎨✨
