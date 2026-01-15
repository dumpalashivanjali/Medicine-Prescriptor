import 'package:flutter/material.dart';
import '../models/medicine_model.dart';
import 'medicine_detail_screen.dart';

class CalendarScreen extends StatefulWidget {
  final List<Medicine> medicines;

  const CalendarScreen({super.key, required this.medicines});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Medicine Calendar"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Date Picker
            ElevatedButton.icon(
              icon: const Icon(Icons.calendar_today),
              label: Text(
                "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
              ),
              onPressed: _pickDate,
            ),

            const SizedBox(height: 20),

            Expanded(
              child: widget.medicines.isEmpty
                  ? const Center(child: Text("No medicines added"))
                  : ListView.builder(
                      itemCount: widget.medicines.length,
                      itemBuilder: (context, index) {
                        final medicine = widget.medicines[index];
                        return Card(
                          child: ListTile(
                            title: Text(medicine.name),
                            subtitle: _timingText(medicine),
                            trailing: const Icon(Icons.arrow_forward_ios),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      MedicineDetailScreen(medicine: medicine),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Widget _timingText(Medicine m) {
    List<String> times = [];
    if (m.morning) times.add("Morning");
    if (m.afternoon) times.add("Afternoon");
    if (m.night) times.add("Night");

    return Text(times.join(", "));
  }
}
