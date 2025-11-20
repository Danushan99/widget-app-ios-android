import 'package:flutter/material.dart';
import 'dart:io' show Platform;
import '../models/widget_model.dart';

class WidgetDetailScreen extends StatelessWidget {
  final WidgetModel widget;

  const WidgetDetailScreen({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.secondary,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(51),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Center(
                      child: Text(
                        widget.iconAsset,
                        style: const TextStyle(fontSize: 64),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.name,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.description,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withAlpha(230),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Supported Sizes
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Available Sizes',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: widget.supportedSizes.map((size) {
                      return Chip(
                        label: Text(size.name.toUpperCase()),
                        avatar: const Icon(Icons.widgets, size: 18),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            const Divider(),

            // How to Add Instructions
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'How to Add to Home Screen',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  if (Platform.isAndroid) ...[
                    _buildInstructionStep(
                      '1',
                      'Long press on your home screen',
                      Icons.touch_app,
                    ),
                    _buildInstructionStep(
                      '2',
                      'Tap "Widgets" from the menu',
                      Icons.widgets,
                    ),
                    _buildInstructionStep(
                      '3',
                      'Find "iWidgets" in the list',
                      Icons.search,
                    ),
                    _buildInstructionStep(
                      '4',
                      'Drag "${widget.name}" to your home screen',
                      Icons.open_with,
                    ),
                  ] else ...[
                    _buildInstructionStep(
                      '1',
                      'Long press on your home screen',
                      Icons.touch_app,
                    ),
                    _buildInstructionStep(
                      '2',
                      'Tap the + button in the top corner',
                      Icons.add_circle_outline,
                    ),
                    _buildInstructionStep(
                      '3',
                      'Find "${widget.name}" widget',
                      Icons.search,
                    ),
                    _buildInstructionStep(
                      '4',
                      'Select size and tap "Add Widget"',
                      Icons.add_box,
                    ),
                  ],
                ],
              ),
            ),

            const Divider(),

            // Platform Info
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Platform Support',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.android, size: 32),
                      const SizedBox(width: 12),
                      const Text(
                        'Android',
                        style: TextStyle(fontSize: 16),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.check_circle,
                        color: Colors.green[600],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.apple, size: 32),
                      const SizedBox(width: 12),
                      const Text(
                        'iOS',
                        style: TextStyle(fontSize: 16),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.check_circle,
                        color: Colors.green[600],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInstructionStep(String number, String text, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.deepPurple[100],
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, size: 20, color: Colors.grey[700]),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        text,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
