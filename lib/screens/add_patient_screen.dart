import 'package:flutter/material.dart';

class AddPatientScreen extends StatefulWidget {
  const AddPatientScreen({super.key});

  @override
  State<AddPatientScreen> createState() => _AddPatientScreenState();
}

class _AddPatientScreenState extends State<AddPatientScreen> {
  String gender = 'Male';
  String diet = 'Mixed';
  double stressLevel = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Patient'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle('Patient Details'),
            _textField('Full Name'),
            _textField('Age', TextInputType.number),
            _dropdown('Gender', ['Male', 'Female', 'Other'], gender,
                (v) => setState(() => gender = v)),
            _textField('Blood Group'),
            _textField('Contact Number', TextInputType.phone),

            const SizedBox(height: 20),

            _sectionTitle('Vitals'),
            _textField('Height (cm)', TextInputType.number),
            _textField('Weight (kg)', TextInputType.number),
            _textField('Blood Pressure (e.g. 120/80)'),
            _textField('Fasting Sugar (mg/dL)', TextInputType.number),

            const SizedBox(height: 20),

            _sectionTitle('Lifestyle'),
            _dropdown('Diet Type', ['Veg', 'Non-Veg', 'Mixed'], diet,
                (v) => setState(() => diet = v)),
            _textField('Physical Activity (Low / Moderate / High)'),
            _textField('Smoking (Yes / No)'),
            _textField('Alcohol (Yes / No)'),
            _textField('Sleep Hours', TextInputType.number),

            const SizedBox(height: 12),
            Text('Stress Level: ${stressLevel.toInt()}'),
            Slider(
              value: stressLevel,
              min: 0,
              max: 10,
              divisions: 10,
              label: stressLevel.toInt().toString(),
              onChanged: (value) {
                setState(() => stressLevel = value);
              },
            ),

            const SizedBox(height: 20),

            _sectionTitle('Medical & Family History'),
            _textField('Family ID'),
            _textArea('Hereditary Diseases (Diabetes, Heart, etc.)'),
            _textArea('Previous Diagnosis'),
            _textArea('Current Medications'),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 52),
              ),
              child: const Text('Save Patient'),
            ),
          ],
        ),
      ),
    );
  }

  // ----------------- UI HELPERS -----------------

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _textField(String label,
      [TextInputType type = TextInputType.text]) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
        ),
      ),
    );
  }

  Widget _textArea(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        maxLines: 3,
        decoration: InputDecoration(
          labelText: label,
          alignLabelWithHint: true,
        ),
      ),
    );
  }

  Widget _dropdown(String label, List<String> items, String value,
      ValueChanged<String> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(labelText: label),
        items: items
            .map(
              (e) => DropdownMenuItem(
                value: e,
                child: Text(e),
              ),
            )
            .toList(),
        onChanged: (v) => onChanged(v!),
      ),
    );
  }
}
