# Screenshot Widget Guide 📸

Complete guide for using the Screenshot Widget in iWidgets.

---

## Overview

The **Screenshot Widget** allows users to display their favorite images or latest screenshots directly on their home screen. Perfect for:

- Quick access to important screenshots
- Displaying favorite photos
- Showing memes or inspirational images
- Visual reminders

---

## Features

✅ Display any image from your device
✅ Customizable label text
✅ Automatic image scaling (fits widget perfectly)
✅ Tap to open the app
✅ Works on both Android and iOS
✅ Supports Small and Medium widget sizes

---

## How to Use

### 1. Add the Widget to Home Screen

**Android:**
1. Long press home screen → **Widgets**
2. Find **iWidgets** → **Screenshot**
3. Drag to home screen

**iOS:**
1. Long press home screen → **+**
2. Find **Screenshot** widget
3. Select size (Small or Medium)
4. Tap **Add Widget**

### 2. Set an Image from Flutter App

```dart
import 'package:iwidgets/services/screenshot_service.dart';

// Set a screenshot
await ScreenshotService.updateScreenshot(
  imagePath: '/path/to/your/image.jpg',
  label: 'My Favorite Photo',
);
```

### 3. Clear the Widget

```dart
// Remove the image and show placeholder
await ScreenshotService.clearScreenshot();
```

---

## Example: Image Picker Integration

Here's a complete example showing how to let users pick images:

### 1. Add Image Picker Dependency

```yaml
# pubspec.yaml
dependencies:
  image_picker: ^1.0.4
```

### 2. Create Image Picker Screen

```dart
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:iwidgets/services/screenshot_service.dart';
import 'dart:io';

class ScreenshotPickerScreen extends StatefulWidget {
  @override
  State<ScreenshotPickerScreen> createState() => _ScreenshotPickerScreenState();
}

class _ScreenshotPickerScreenState extends State<ScreenshotPickerScreen> {
  String? _currentImagePath;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadCurrentScreenshot();
  }

  Future<void> _loadCurrentScreenshot() async {
    final path = await ScreenshotService.getCurrentScreenshot();
    setState(() {
      _currentImagePath = path;
    });
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );

      if (image != null) {
        // Update widget with selected image
        await ScreenshotService.updateScreenshot(
          imagePath: image.path,
          label: 'My Screenshot',
        );

        setState(() {
          _currentImagePath = image.path;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Widget updated!')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> _clearImage() async {
    await ScreenshotService.clearScreenshot();
    setState(() {
      _currentImagePath = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Widget cleared!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Screenshot Widget'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Preview
            Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(12),
              ),
              child: _currentImagePath != null && File(_currentImagePath!).existsSync()
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        File(_currentImagePath!),
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    )
                  : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.photo, size: 48, color: Colors.grey),
                          SizedBox(height: 8),
                          Text('No image selected'),
                        ],
                      ),
                    ),
            ),

            SizedBox(height: 24),

            // Buttons
            ElevatedButton.icon(
              onPressed: () => _pickImage(ImageSource.gallery),
              icon: Icon(Icons.photo_library),
              label: Text('Choose from Gallery'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 48),
              ),
            ),

            SizedBox(height: 12),

            ElevatedButton.icon(
              onPressed: () => _pickImage(ImageSource.camera),
              icon: Icon(Icons.camera_alt),
              label: Text('Take Photo'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 48),
              ),
            ),

            SizedBox(height: 12),

            if (_currentImagePath != null)
              OutlinedButton.icon(
                onPressed: _clearImage,
                icon: Icon(Icons.clear),
                label: Text('Clear Widget'),
                style: OutlinedButton.styleFrom(
                  minimumSize: Size(double.infinity, 48),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
```

---

## Technical Details

### Android Implementation

**File Structure:**
```
android/app/src/main/
├── kotlin/.../ScreenshotWidgetProvider.kt
└── res/
    ├── layout/screenshot_widget_layout.xml
    ├── drawable/
    │   ├── screenshot_widget_background.xml
    │   └── screenshot_overlay_gradient.xml
    └── xml/screenshot_widget_info.xml
```

**Key Features:**
- Loads images from file path stored in SharedPreferences
- Uses `BitmapFactory` to decode images
- Automatic placeholder when no image set
- Click opens the main app

### iOS Implementation

**File**: `ios/CounterWidget/ScreenshotWidget.swift`

**Key Features:**
- Loads images from App Group container
- SwiftUI-based responsive design
- Gradient overlay for better text visibility
- Supports Small and Medium sizes

---

## Data Storage

### Shared Preferences Keys

| Key | Type | Description |
|-----|------|-------------|
| `screenshot_path` | String | Absolute path to image file |
| `screenshot_label` | String | Text label shown on widget |

### Example Data

```dart
// Android
SharedPreferences: "flutter.screenshot_path" → "/storage/emulated/0/Pictures/screenshot.jpg"
SharedPreferences: "flutter.screenshot_label" → "My Screenshot"

// iOS
UserDefaults: "screenshot_path" → "screenshot.jpg" (in App Group)
UserDefaults: "screenshot_label" → "My Screenshot"
```

---

## Image Requirements

### Recommended Specifications

| Property | Recommendation |
|----------|---------------|
| **Format** | JPG, PNG |
| **Max Size** | 1920×1920 px |
| **File Size** | < 2MB |
| **Aspect Ratio** | Any (auto-scaled) |
| **Quality** | 80-90% compression |

### Tips

✅ **DO:**
- Use high-resolution images
- Compress large images before setting
- Use local file paths
- Test on multiple screen sizes

❌ **DON'T:**
- Use very large files (>5MB)
- Use network URLs directly
- Delete source images after setting

---

## Troubleshooting

### Widget Shows Placeholder

**Causes:**
- Image file doesn't exist
- Incorrect file path
- File permissions issue
- Image corrupted

**Solutions:**
```dart
// Verify file exists before setting
final file = File(imagePath);
if (await file.exists()) {
  await ScreenshotService.updateScreenshot(
    imagePath: imagePath,
    label: 'My Image',
  );
} else {
  print('File does not exist!');
}
```

### Widget Not Updating

**Android:**
```bash
# Force update
adb shell am broadcast -a android.appwidget.action.APPWIDGET_UPDATE
```

**iOS:**
- Wait 5-15 minutes (iOS timeline policy)
- Remove and re-add widget
- Restart device

### Image Quality Poor

**Solution:**
```dart
// Use higher quality when picking
final XFile? image = await picker.pickImage(
  source: ImageSource.gallery,
  maxWidth: 1920,
  maxHeight: 1920,
  imageQuality: 90, // Higher quality (0-100)
);
```

---

## Advanced Usage

### Save to App Group Container (iOS)

For better iOS widget support, copy images to App Group container:

```dart
import 'dart:io';
import 'package:path_provider/path_provider.dart';

Future<String> saveToAppGroup(String sourcePath) async {
  // iOS: Get App Group container
  // This would require platform-specific code

  final fileName = sourcePath.split('/').last;
  // Save to shared container
  // Return new path

  return fileName;
}
```

### Multiple Screenshot Widgets

Create different widget instances with different data:

```dart
// Widget 1: Favorite Photo
await HomeWidget.saveWidgetData<String>('screenshot_path', photo1Path);

// Widget 2: Latest Screenshot
await HomeWidget.saveWidgetData<String>('screenshot_path_2', photo2Path);
```

**Note:** Requires creating separate widget providers for each instance.

---

## Permissions

### Android

No special permissions needed! Images from gallery are accessible.

### iOS

Add to `Info.plist`:

```xml
<key>NSPhotoLibraryUsageDescription</key>
<string>We need access to your photos to display them in widgets</string>

<key>NSCameraUsageDescription</key>
<string>We need camera access to take photos for widgets</string>
```

---

## Performance Tips

1. **Compress images before setting:**
   ```dart
   final compressedImage = await compressImage(originalPath);
   await ScreenshotService.updateScreenshot(imagePath: compressedImage);
   ```

2. **Cache image paths:**
   ```dart
   // Store frequently used paths
   final prefs = await SharedPreferences.getInstance();
   await prefs.setString('last_screenshot', imagePath);
   ```

3. **Lazy loading:**
   ```dart
   // Only update when widget is visible
   if (WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed) {
     await ScreenshotService.updateScreenshot(...);
   }
   ```

---

## Examples Gallery

### Use Cases

1. **Quick Access Screenshot**
   - Take screenshot of important info
   - Add to widget for instant access

2. **Photo Frame**
   - Display favorite family photo
   - Change seasonally

3. **Motivational Quote**
   - Screenshot inspirational quotes
   - Display on home screen

4. **Meme Widget**
   - Quick access to favorite memes
   - Share with friends

5. **Visual Reminders**
   - Shopping lists
   - Todo screenshots
   - Important notes

---

## API Reference

### ScreenshotService

```dart
class ScreenshotService {
  /// Update screenshot widget with image
  static Future<void> updateScreenshot({
    required String imagePath,
    String label = 'Screenshot',
  });

  /// Clear the widget (show placeholder)
  static Future<void> clearScreenshot();

  /// Get current screenshot path
  static Future<String?> getCurrentScreenshot();
}
```

---

## What's Next?

**Potential Enhancements:**
- Multiple image support (carousel)
- Image filters/effects
- Automatic screenshot detection
- Cloud sync
- Sharing capabilities

---

**Enjoy your Screenshot Widget! 📸✨**
