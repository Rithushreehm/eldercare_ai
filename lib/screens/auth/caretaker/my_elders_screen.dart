import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'add_elder_screen.dart';
import 'elder_details_screen.dart';

class MyEldersScreen extends StatelessWidget {
  const MyEldersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      backgroundColor: const Color(0xffF7FCF7),

      appBar: AppBar(
        backgroundColor: const Color(0xff2E7D32),
        elevation: 0,
        title: Text(
          "My Elders",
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
              builder: (_) => const AddElderScreen(),
            ),
          );
        },
      ),

      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection("caretakers")
            .doc(uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(
              child: Text("Caretaker data not found"),
            );
          }

          final data =
              snapshot.data!.data() as Map<String, dynamic>;

          final List<dynamic> elders =
              data["elders"] ?? [];

          if (elders.isEmpty) {
            return const Center(
              child: Text(
                "No elders linked yet",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: elders.length,
            itemBuilder: (context, index) {
              final elder =
                  elders[index] as Map<String, dynamic>;

              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(15),

                  leading: CircleAvatar(
                    radius: 28,
                    backgroundColor:
                        const Color(0xffE8F5E9),
                    child: const Icon(
                      Icons.elderly,
                      color: Color(0xff2E7D32),
                      size: 30,
                    ),
                  ),

                  title: Text(
                    elder["name"] ?? "",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),

                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      "Phone : ${elder["phone"] ?? ""}",
                      style: GoogleFonts.poppins(
                        color: Colors.black54,
                      ),
                    ),
                  ),

                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 18,
                  ),

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ElderDetailsScreen(
                          elder: elder,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}