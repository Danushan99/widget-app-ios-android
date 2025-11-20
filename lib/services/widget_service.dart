import 'package:home_widget/home_widget.dart';

class WidgetService {
  static const String _androidProviderName = 'CounterWidgetProvider';
  static const String _iOSWidgetName = 'CounterWidget';
  static const String _appGroupId = 'group.com.example.iwidgets';

  /// Initialize the home widget service
  static Future<void> initialize() async {
    // Set app group ID for iOS
    await HomeWidget.setAppGroupId(_appGroupId);
  }

  /// Update the counter value on the home screen widget
  static Future<void> updateCounter(int counter) async {
    try {
      // Save data for the widget
      await HomeWidget.saveWidgetData<int>('counter', counter);
      await HomeWidget.saveWidgetData<String>('title', 'Counter Widget');

      // Update the widget on both platforms
      await HomeWidget.updateWidget(
        androidName: _androidProviderName,
        iOSName: _iOSWidgetName,
      );
    } catch (e) {
      print('Error updating widget: $e');
    }
  }

  /// Get the current counter value from widget storage
  static Future<int?> getCounter() async {
    try {
      return await HomeWidget.getWidgetData<int>('counter');
    } catch (e) {
      print('Error getting counter: $e');
      return null;
    }
  }

  /// Handle when widget is tapped (opens the app)
  static void registerInteractivity(Function() onTap) {
    HomeWidget.widgetClicked.listen((uri) {
      onTap();
    });
  }
}
