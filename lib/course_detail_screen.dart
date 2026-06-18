import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'assignment_Screen.dart';
class CourseDetailScreen extends StatelessWidget {
  final String courseName;

  const CourseDetailScreen({super.key, required this.courseName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
         body: SafeArea(
       child: SizedBox(
        width: 250,
        height: 60,
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AssignmentScreen(),
              ),
            );
          },
          icon: const Icon(
            Icons.assignment_rounded,
            size: 28,
          ),
          label: Text(
            "Assignment",
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF18DFED),
            foregroundColor: Colors.black,
            elevation: 8,
            shadowColor: Colors.black26,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
      ),
        ),


        );
  }
}