import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'my_elders_screen.dart';
import 'medicines_screen.dart';

class CaretakerHomeScreen extends StatelessWidget {
  const CaretakerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7FCF7),

      appBar: AppBar(
        backgroundColor: const Color(0xff2E7D32),
        elevation: 0,
        title: Text(
          "Caretaker Home",
          style: GoogleFonts.playfairDisplay(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Welcome Back 👋",
              style: GoogleFonts.playfairDisplay(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: const Color(0xff0D4D3A),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "Take care of your loved ones",
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 30),

            Text(
              "Quick Access",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: const Color(0xff0D4D3A),
              ),
            ),

            const SizedBox(height: 15),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              mainAxisExtent: 190, // controls card height
              children: [
                _buildFeatureCard(
                  icon: Icons.elderly,
                  title: "My Elders",
                  subtitle: "View linked elders",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const MyEldersScreen(),
                      ),
                    );
                  },
                ),
                _buildFeatureCard(
                  icon: Icons.medication_outlined,
                  title: "Medicines",
                  subtitle: "Manage medicines",
                  onTap: () {
                     Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const MedicinesScreen(),
                      ),
                    );
                  },
                ),
                _buildFeatureCard(
                  icon: Icons.notifications_active_outlined,
                  title: "Reminders",
                  subtitle: "Medicine reminders",
                  onTap: () {},
                ),
                _buildFeatureCard(
                  icon: Icons.warning_amber_rounded,
                  title: "Emergency",
                  subtitle: "Emergency help",
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 65,
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () {},
                  child: Row(
                    children: [

                      const SizedBox(width: 20),

                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xffE8F5E9),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.smart_toy_outlined,
                          color: Color(0xff2E7D32),
                          size: 30,
                        ),
                      ),

                      const SizedBox(width: 15),

                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            "ElderCare AI Assistant",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          Text(
                            "Ask your healthcare assistant",
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),

                      const Spacer(),

                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 18,
                        color: Colors.grey,
                      ),

                      const SizedBox(width: 15),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.person_outline),
                label: const Text("Profile"),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xff2E7D32),
                  side: const BorderSide(
                    color: Color(0xff2E7D32),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Icon(
                icon,
                size: 38,
                color: const Color(0xff2E7D32),
              ),

              const SizedBox(height: 8),

              Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}