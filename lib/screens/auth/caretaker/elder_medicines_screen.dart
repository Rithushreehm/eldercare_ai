import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'add_medicine_screen.dart';

class ElderMedicinesScreen extends StatelessWidget {
  final Map<String, dynamic> elder;

  const ElderMedicinesScreen({
    super.key,
    required this.elder,
  });

  @override
  Widget build(BuildContext context) {
    print("Elder Map: $elder");
    print("elderId: ${elder["elderId"]}");

    return Scaffold(
      backgroundColor: const Color(0xffF7FCF7),

      appBar: AppBar(
        backgroundColor: const Color(0xff2E7D32),
        title: Text(
          "${elder["name"]}'s Medicines",
          style: GoogleFonts.playfairDisplay(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xff2E7D32),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddMedicineScreen(
                elderId: elder["elderId"],
                elderName: elder["name"],
              ),
            ),
          );
        },
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("medicines")
            .where("elderId", isEqualTo: elder["elderId"])
            
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "No medicines added yet",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          final medicines = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: medicines.length,
            itemBuilder: (context, index) {
              final medicine = medicines[index];

              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xffE8F5E9),
                    child: Icon(
                      Icons.medication,
                      color: Color(0xff2E7D32),
                    ),
                  ),

                  title: Text(
                    medicine["medicineName"],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Text(
                    "Dosage : ${medicine["dosage"]}\n"
                    "Time : ${medicine["time"]}\n"
                    "${medicine["meal"]}",
                  ),

                  trailing: PopupMenuButton<String>(
                    onSelected: (value) async {
                      if (value == "delete") {
                        await FirebaseFirestore.instance
                            .collection("medicines")
                            .doc(medicine.id)
                            .delete();

                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Medicine Deleted",
                            ),
                          ),
                        );
                      }

                      if (value == "edit") {
                        // TODO: Edit medicine
                      }
                    },
                    itemBuilder: (context) => const [
                      PopupMenuItem(
                        value: "edit",
                        child: Text("Edit"),
                      ),
                      PopupMenuItem(
                        value: "delete",
                        child: Text("Delete"),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}