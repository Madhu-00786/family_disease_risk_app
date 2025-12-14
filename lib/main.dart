import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/dashboard_screen.dart';
import 'screens/add_patient_screen.dart';
import 'screens/family_screen.dart';
import 'screens/patient_risk_screen.dart';

void main() {
  runApp(const DoctorRiskApp());
}

class DoctorRiskApp extends StatelessWidget {
  const DoctorRiskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardScreen(),
        '/add-patient': (context) => const AddPatientScreen(),
        '/families': (context) => const FamilyScreen(),
        '/risk': (context) => const PatientRiskScreen(),
      },
    );
  }
}
