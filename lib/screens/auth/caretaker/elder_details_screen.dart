import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'elder_medicines_screen.dart';

class ElderDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> elder;

  const ElderDetailsScreen({
    super.key,
    required this.elder,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7FCF7),
      appBar: AppBar(
        backgroundColor: const Color(0xff2E7D32),
        title: Text(
          elder["name"],
          style: GoogleFonts.playfairDisplay(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

          CircleAvatar(
            radius: 55,
            backgroundColor: Colors.grey.shade200,
            backgroundImage:
                elder["photo"] != null &&
                        elder["photo"].toString().isNotEmpty
                    ? NetworkImage(elder["photo"])
                    : null,
            child: elder["photo"] == null ||
                    elder["photo"].toString().isEmpty
                ? const Icon(
                    Icons.person,
                    size: 55,
                    color: Colors.grey,
                  )
                : null,
          ),

            const SizedBox(height: 20),

            Text(
              elder["name"],
              style: GoogleFonts.playfairDisplay(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              elder["phone"],
              style: GoogleFonts.poppins(
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 35),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.medication),
                label: const Text("Medicines"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ElderMedicinesScreen(
                        elder: elder,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.notifications),
                label: const Text("Reminders"),
                onPressed: () {},
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.warning),
                label: const Text("Emergency"),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}