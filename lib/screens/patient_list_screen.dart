import 'package:flutter/material.dart';

class PatientListScreen extends StatelessWidget {
  const PatientListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Patients'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _patientTile(context, 'Ravi Kumar', 'Family A', 'High'),
          _patientTile(context, 'Anita Sharma', 'Family A', 'Medium'),
          _patientTile(context, 'Suresh Rao', 'Family B', 'Low'),
        ],
      ),
    );
  }

  Widget _patientTile(
      BuildContext context, String name, String family, String risk) {
    Color color =
        risk == 'High' ? Colors.red : risk == 'Medium' ? Colors.orange : Colors.green;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(name),
        subtitle: Text('Family: $family'),
        trailing: Text(
          risk,
          style: TextStyle(color: color, fontWeight: FontWeight.bold),
        ),
        onTap: () {
          Navigator.pushNamed(context, '/patient-risk');
        },
      ),
    );
  }
}
