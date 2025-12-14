import 'package:flutter/material.dart';
import '../widgets/stat_card.dart';
import '../theme/app_colors.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Doctor Dashboard')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: const [
                StatCard(
                  title: 'Patients',
                  value: '24',
                  icon: Icons.person,
                  color: AppColors.primary,
                ),
                StatCard(
                  title: 'Families',
                  value: '6',
                  icon: Icons.groups,
                  color: Colors.green,
                ),
                StatCard(
                  title: 'High Risk',
                  value: '5',
                  icon: Icons.warning,
                  color: AppColors.highRisk,
                ),
                StatCard(
                  title: 'Screenings',
                  value: '8',
                  icon: Icons.medical_services,
                  color: Colors.orange,
                ),
              ],
            ),
            const SizedBox(height: 24),
            _navButton(context, 'Add Patient', Icons.add, '/add-patient'),
            _navButton(context, 'View Families', Icons.groups, '/families'),
            _navButton(context, 'View Risk Result', Icons.analytics, '/risk'),
          ],
        ),
      ),
    );
  }

  Widget _navButton(
      BuildContext context, String text, IconData icon, String route) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ElevatedButton.icon(
        onPressed: () => Navigator.pushNamed(context, route),
        icon: Icon(icon),
        label: Text(text),
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 50),
        ),
      ),
    );
  }
}
