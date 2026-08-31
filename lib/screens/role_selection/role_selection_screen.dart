import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../auth/caretaker/caretaker_login_screen.dart';
import '../auth/elder/elder_login_screen.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7FCF7),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Color(0xff2E7D32),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Choose Your Role",
          style: GoogleFonts.playfairDisplay(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: const Color(0xff0D4D3A),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Center(
          child: SizedBox(
            width: MediaQuery.of(context).size.width > 700
                ? 420
                : MediaQuery.of(context).size.width * 0.90,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [

                  const SizedBox(height: 10),

                  Image.asset(
                    "assets/images/eldercare_logo.png",
                    width: 190,
                  ),

                  const SizedBox(height: 18),

                  Text(
                    "Who are you?",
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff0D4D3A),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Select your role to continue",
                    style: GoogleFonts.poppins(
                      fontSize: 17,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 28),

                  RoleCard(
                    image: "assets/images/elder_icon.png",
                    title: "Continue as Elder",
                    features: const [
                      "Medicine reminders",
                      "Voice Assistant",
                      "Emergency SOS",
                    ],
                    icons: const [
                      Icons.notifications_none,
                      Icons.mic_none,
                      Icons.shield_outlined,
                    ],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ElderLoginScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 25),

                  RoleCard(
                    image: "assets/images/caretaker_icon.png",
                    title: "Continue as Caretaker",
                    features: const [
                      "Manage medicines",
                      "Monitor health",
                      "AI Reports",
                    ],
                    icons: const [
                      Icons.assignment_outlined,
                      Icons.monitor_heart_outlined,
                      Icons.bar_chart_outlined,
                    ],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CaretakerLoginScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 45),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
class RoleCard extends StatelessWidget {
  final String image;
  final String title;
  final List<String> features;
  final List<IconData> icons;
  final VoidCallback onTap;

  const RoleCard({
    super.key,
    required this.image,
    required this.title,
    required this.features,
    required this.icons,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 500, // Makes card smaller
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
        ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(35),
            boxShadow: [
              BoxShadow(
                color: Colors.green.withValues(alpha: 0.10),
                blurRadius: 15,
                spreadRadius: 0,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              CircleAvatar(
                radius: 54,
                backgroundColor: const Color(0xffF2FFF2),
                child: Image.asset(
                  image,
                  width: 85,
                ),
              ),

              const SizedBox(height: 18),

              Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.playfairDisplay(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xff0D4D3A),
                ),
              ),

              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 50,
                    height: 2,
                    color: Colors.green.shade300,
                  ),
                  const SizedBox(width: 10),
                  const Icon(
                    Icons.favorite,
                    size: 16,
                    color: Colors.green,
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 50,
                    height: 2,
                    color: Colors.green.shade300,
                  ),
                ],
              ),

              const SizedBox(height: 14),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      children: List.generate(
                        features.length,
                        (index) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            children: [
                              Icon(
                                icons[index],
                                color: Colors.green,
                                size: 20,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  features[index],
                                  style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 15),

                  InkWell(
                    onTap: onTap,
                    borderRadius: BorderRadius.circular(40),
                    child: Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xff2E7D32),
                        border: Border.all(
                          color: Colors.green.shade100,
                        ),
                      ),
                      child: const Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}