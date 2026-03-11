import 'package:flutter/material.dart';
import '../widgets/section_title.dart';
import '../widgets/grid_sections.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard Overview')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              SectionTitle(title: 'Audit Scope'),
              SizedBox(height: 12),
              ScopeGrid(),
              SizedBox(height: 24),
              SectionTitle(title: 'Risk Severity'),
              SizedBox(height: 12),
              RiskGrid(),
            ],
          ),
        ),
      ),
    );
  }
}