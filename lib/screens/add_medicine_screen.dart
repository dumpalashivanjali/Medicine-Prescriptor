import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import '../models/medicine_model.dart';

class AddMedicineScreen extends StatefulWidget {
  const AddMedicineScreen({super.key});

  @override
  State<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  final TextEditingController _controller = TextEditingController();

  bool morning = false;
  bool afternoon = false;
  bool night = false;

  String medicineInfo = "";
  bool loadingInfo = false;

  Future<void> pickImageAndDetectText() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.camera);

    if (image == null) return;

    final inputImage = InputImage.fromFile(File(image.path));
    final textRecognizer = TextRecognizer();
    final RecognizedText recognizedText =
        await textRecognizer.processImage(inputImage);

    if (recognizedText.text.isNotEmpty) {
      setState(() {
        _controller.text = recognizedText.text.split('\n').first;
      });
      fetchMedicineInfo();
    }
  }

  void fetchMedicineInfo() async {
    if (_controller.text.isEmpty) return;

    setState(() => loadingInfo = true);

    // TEMP INFO (later we’ll use a real API)
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      medicineInfo =
          "This medicine is commonly used as prescribed by doctors. Take as advised.";
      loadingInfo = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Medicine"),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // TEXT INPUT
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Medicine Name",
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => fetchMedicineInfo(),
            ),

            const SizedBox(height: 10),

            // IMAGE OCR BUTTON
            ElevatedButton.icon(
              icon: const Icon(Icons.camera_alt),
              label: const Text("Scan from Prescription"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              onPressed: pickImageAndDetectText,
            ),

            const SizedBox(height: 20),

            // TIME TOGGLES
            const Text("When to take:", style: TextStyle(fontSize: 16)),
            Wrap(
              spacing: 10,
              children: [
                FilterChip(
                  label: const Text("Morning"),
                  selected: morning,
                  onSelected: (v) => setState(() => morning = v),
                ),
                FilterChip(
                  label: const Text("Afternoon"),
                  selected: afternoon,
                  onSelected: (v) => setState(() => afternoon = v),
                ),
                FilterChip(
                  label: const Text("Night"),
                  selected: night,
                  onSelected: (v) => setState(() => night = v),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // MEDICINE INFO
            if (loadingInfo)
              const Center(child: CircularProgressIndicator()),

            if (medicineInfo.isNotEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    medicineInfo,
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              ),

            const SizedBox(height: 30),

            // ADD BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                onPressed: () {
                  if (_controller.text.isEmpty) return;

                  final medicine = Medicine(
                    name: _controller.text,
                    morning: morning,
                    afternoon: afternoon,
                    night: night,
                  );

                  Navigator.pop(context, medicine);
                },
                child: const Text("Add Medicine"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
