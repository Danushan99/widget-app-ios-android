class WidgetModel {
  final String id;
  final String name;
  final String description;
  final String iconAsset;
  final WidgetType type;
  final List<WidgetSize> supportedSizes;

  WidgetModel({
    required this.id,
    required this.name,
    required this.description,
    required this.iconAsset,
    required this.type,
    required this.supportedSizes,
  });
}

enum WidgetType {
  clock,
  counter,
  weather,
  calendar,
  quote,
  screenshot,
}

enum WidgetSize {
  small,
  medium,
  large,
}

// Available widgets
final List<WidgetModel> availableWidgets = [
  WidgetModel(
    id: 'digital_clock',
    name: 'Digital Clock',
    description: 'A beautiful digital clock widget with date and time',
    iconAsset: '⏰',
    type: WidgetType.clock,
    supportedSizes: [WidgetSize.small, WidgetSize.medium],
  ),
  WidgetModel(
    id: 'counter',
    name: 'Counter',
    description: 'Keep track of anything with a simple counter',
    iconAsset: '🔢',
    type: WidgetType.counter,
    supportedSizes: [WidgetSize.small],
  ),
  WidgetModel(
    id: 'screenshot',
    name: 'Screenshot',
    description: 'Display your latest screenshot or favorite image',
    iconAsset: '📸',
    type: WidgetType.screenshot,
    supportedSizes: [WidgetSize.small, WidgetSize.medium],
  ),
];
