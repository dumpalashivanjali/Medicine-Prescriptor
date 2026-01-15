import 'package:flutter/material.dart';
import '../models/medicine_model.dart';
import 'calendar_screen.dart';
import 'medicine_detail_screen.dart';
import 'add_medicine_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Shared medicines list
  final List<Medicine> medicines = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Medicine Reminder"),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: _addMedicine),
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: _viewMedicineDetails,
          ),
          IconButton(icon: const Icon(Icons.logout), onPressed: _logout),
        ],
      ),

      body: medicines.isEmpty
          ? const Center(
              child: Text(
                "No medicines added yet",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: medicines.length,
              itemBuilder: (context, index) {
                final medicine = medicines[index];
                return Card(
                  margin: const EdgeInsets.all(10),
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

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        child: const Icon(Icons.calendar_month),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CalendarScreen(
                medicines: medicines, // ✅ REQUIRED ARGUMENT
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _timingText(Medicine m) {
    List<String> times = [];
    if (m.morning) times.add("Morning");
    if (m.afternoon) times.add("Afternoon");
    if (m.night) times.add("Night");

    return Text(times.join(", "));
  }

  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  void _addMedicine() async {
    final newMedicine = await Navigator.push<Medicine>(
      context,
      MaterialPageRoute(builder: (_) => const AddMedicineScreen()),
    );

    if (newMedicine != null) {
      setState(() {
        medicines.add(newMedicine);
      });
    }
  }

  void _viewMedicineDetails() {
    if (medicines.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MedicineDetailScreen(medicine: medicines.first),
        ),
      );
    }
  }
}
