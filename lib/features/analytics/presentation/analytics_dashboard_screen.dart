import 'package:flutter/material.dart';

class AnalyticsDashboardScreen extends StatelessWidget {
  final String eventId;
  
  const AnalyticsDashboardScreen({super.key, required this.eventId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Analytics')),
      body: Center(child: Text('Analytics Dashboard for $eventId - TODO')),
    );
  }
}
