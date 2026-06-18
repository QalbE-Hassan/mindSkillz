import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mindskillz/bottom_nav_bar.dart';
import 'package:mindskillz/gpa_calculator_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => DashboardScreenState();
}

class DashboardScreenState extends State<DashboardScreen> {
  Widget quickActionCard({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFF18DFED)),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Icon(icon, size: 34, color: const Color(0xFF18DFED)),
            const SizedBox(width: 10),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget noticeBoard({
    required String title,
    String? imagePath,
    String? newsText,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
      padding: const EdgeInsets.all(14),
      height: 400,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF18DFED)),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w400,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 12),

          if (imagePath != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                imagePath,
                height: 260,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

          if (newsText != null) ...[
            const SizedBox(height: 10),
            Text(
              newsText,
              style: GoogleFonts.poppins(fontSize: 15),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

      // Background
      Positioned.fill(
      child: Image.asset(
        "assets/images/background/Dashboard_Background.png",
        fit: BoxFit.cover,
      ),
    ),
       SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  top: 35,
                  left: 35,
                  right: 35,
                ),
                child: Text(
                  'Dashboard',
                  style: GoogleFonts.poppins(
                    fontSize: 28,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 20),


              noticeBoard(
                title: "Noticeboard for Faculty",
                imagePath: "assets/images/student_announcement.png",
              ),

              noticeBoard(
                title: "Noticeboard for Student",
                newsText: "Quiz schedule will be uploaded soon.",
              ),

              SizedBox(height: 15,),

              quickActionCard(
                title: "GPA / CGPA Calculator",
                icon: Icons.calculate,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const GpaCalculatorScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),

    ],
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentIndex: 0,
      ),
    );
  }
}