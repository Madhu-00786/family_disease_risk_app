import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class PatientRiskScreen extends StatelessWidget {
  const PatientRiskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Risk Assessment')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.highRisk,
                AppColors.highRisk.withOpacity(0.7)
              ],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: const [
              Icon(Icons.health_and_safety, size: 56, color: Colors.white),
              SizedBox(height: 12),
              Text(
                'HIGH RISK',
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Immediate screening & family alert recommended',
                style: TextStyle(color: Colors.white70),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
