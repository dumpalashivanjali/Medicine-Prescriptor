import 'package:flutter/material.dart';
import '../models/medicine_model.dart';

class MedicineDetailScreen extends StatefulWidget {
  final Medicine medicine;

  const MedicineDetailScreen({super.key, required this.medicine});

  @override
  State<MedicineDetailScreen> createState() => _MedicineDetailScreenState();
}

class _MedicineDetailScreenState extends State<MedicineDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final m = widget.medicine;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Medicine Details"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              m.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            if (m.morning)
              _timeTile(
                "Morning",
                m.takenMorning,
                (val) => setState(() => m.takenMorning = val),
              ),

            if (m.afternoon)
              _timeTile(
                "Afternoon",
                m.takenAfternoon,
                (val) => setState(() => m.takenAfternoon = val),
              ),

            if (m.night)
              _timeTile(
                "Night",
                m.takenNight,
                (val) => setState(() => m.takenNight = val),
              ),
          ],
        ),
      ),
    );
  }

  Widget _timeTile(String label, bool value, Function(bool) onChanged) {
    return Card(
      child: CheckboxListTile(
        title: Text(label),
        value: value,
        onChanged: (val) => onChanged(val!),
      ),
    );
  }
}
