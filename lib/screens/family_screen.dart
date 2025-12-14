import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class FamilyScreen extends StatelessWidget {
  const FamilyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Family Groups')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _FamilyCard('Family A', 'Screening Required', AppColors.highRisk),
          _FamilyCard('Family B', 'Medium Risk', AppColors.mediumRisk),
          _FamilyCard('Family C', 'Low Risk', AppColors.lowRisk),
        ],
      ),
    );
  }
}

class _FamilyCard extends StatelessWidget {
  final String name;
  final String status;
  final Color color;

  const _FamilyCard(this.name, this.status, this.color);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(name),
        trailing: Text(
          status,
          style: TextStyle(color: color, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
