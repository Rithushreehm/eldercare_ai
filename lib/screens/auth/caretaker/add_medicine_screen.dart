import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddMedicineScreen extends StatefulWidget {
  final String elderId;
  final String elderName;

  const AddMedicineScreen({
    super.key,
    required this.elderId,
    required this.elderName,
  });

  @override
  State<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  final _formKey = GlobalKey<FormState>();

  final medicineController = TextEditingController();
  final dosageController = TextEditingController();
  final timeController = TextEditingController();

  bool loading = false;

  String meal = "After Food";

  Future<void> pickTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      final hour =
          picked.hourOfPeriod == 0 ? 12 : picked.hourOfPeriod;
      final minute =
          picked.minute.toString().padLeft(2, '0');
      final period =
          picked.period == DayPeriod.am ? "AM" : "PM";

      timeController.text = "$hour:$minute $period";
    }
  }

  Future<void> saveMedicine() async {
    if (!_formKey.currentState!.validate()) return;

    print("Saving Medicine...");
    print("elderId = ${widget.elderId}");

    setState(() {
      loading = true;
    });

    await FirebaseFirestore.instance
        .collection("medicines")
        .add({
      "elderId": widget.elderId,
      "elderName": widget.elderName,
      "medicineName": medicineController.text.trim(),
      "dosage": dosageController.text.trim(),
      "time": timeController.text.trim(),
      "meal": meal,
      "createdAt": Timestamp.now(),
    });

    setState(() {
      loading = false;
    });

    if (mounted) {
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Medicine Added Successfully"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7FCF7),
      appBar: AppBar(
        backgroundColor: const Color(0xff2E7D32),
        title: Text(
          "Add Medicine",
          style: GoogleFonts.playfairDisplay(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              Text(
                widget.elderName,
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              TextFormField(
                controller: medicineController,
                decoration: const InputDecoration(
                  labelText: "Medicine Name",
                  prefixIcon: Icon(Icons.medication),
                ),
                validator: (value) =>
                    value == null || value.isEmpty
                        ? "Enter medicine name"
                        : null,
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: dosageController,
                decoration: const InputDecoration(
                  labelText: "Dosage",
                  prefixIcon: Icon(Icons.local_hospital),
                ),
                validator: (value) =>
                    value == null || value.isEmpty
                        ? "Enter dosage"
                        : null,
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: timeController,
                readOnly: true,
                onTap: pickTime,
                decoration: const InputDecoration(
                  labelText: "Medicine Time",
                  prefixIcon: Icon(Icons.access_time),
                  suffixIcon: Icon(Icons.arrow_drop_down),
                ),
                validator: (value) =>
                    value == null || value.isEmpty
                        ? "Select medicine time"
                        : null,
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                value: meal,
                decoration: const InputDecoration(
                  labelText: "Medicine Timing",
                  prefixIcon: Icon(Icons.restaurant),
                ),
                items: const [
                  DropdownMenuItem(
                    value: "Before Food",
                    child: Text("Before Food"),
                  ),
                  DropdownMenuItem(
                    value: "After Food",
                    child: Text("After Food"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    meal = value!;
                  });
                },
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff2E7D32),
                  ),
                  onPressed: loading ? null : saveMedicine,
                  child: loading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text(
                          "SAVE MEDICINE",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}