import 'package:home_widget/home_widget.dart';
import 'dart:io';

class ScreenshotService {
  /// Update the screenshot widget with an image file
  static Future<void> updateScreenshot({
    required String imagePath,
    String label = 'Screenshot',
  }) async {
    try {
      // Verify file exists
      final file = File(imagePath);
      if (!await file.exists()) {
        print('Screenshot file does not exist: $imagePath');
        return;
      }

      // Save image path and label
      await HomeWidget.saveWidgetData<String>('screenshot_path', imagePath);
      await HomeWidget.saveWidgetData<String>('screenshot_label', label);

      // Update the widget
      await HomeWidget.updateWidget(
        androidName: 'ScreenshotWidgetProvider',
        iOSName: 'ScreenshotWidget',
      );

      print('Screenshot widget updated successfully');
    } catch (e) {
      print('Error updating screenshot widget: $e');
    }
  }

  /// Clear the screenshot widget
  static Future<void> clearScreenshot() async {
    try {
      await HomeWidget.saveWidgetData<String>('screenshot_path', '');
      await HomeWidget.saveWidgetData<String>('screenshot_label', 'Screenshot');

      await HomeWidget.updateWidget(
        androidName: 'ScreenshotWidgetProvider',
        iOSName: 'ScreenshotWidget',
      );

      print('Screenshot widget cleared');
    } catch (e) {
      print('Error clearing screenshot widget: $e');
    }
  }

  /// Get the current screenshot path
  static Future<String?> getCurrentScreenshot() async {
    try {
      return await HomeWidget.getWidgetData<String>('screenshot_path');
    } catch (e) {
      print('Error getting screenshot: $e');
      return null;
    }
  }
}
