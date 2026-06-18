import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SemesterResult {
  double gpa;
  int subjects;
  int creditHours;

  SemesterResult({
    required this.gpa,
    required this.subjects,
    required this.creditHours,
  });
}

class CgpaCalculatorScreen extends StatefulWidget {
  final List<SemesterResult> semesters;

  const CgpaCalculatorScreen({
    super.key,
    required this.semesters,
  });

  @override
  State<CgpaCalculatorScreen> createState() => _CgpaCalculatorScreenState();
}

class _CgpaCalculatorScreenState extends State<CgpaCalculatorScreen> {
  double cgpa = 0.0;
  int totalCredits = 0;

  @override
  void initState() {
    super.initState();
    calculateCgpa();
  }

  void calculateCgpa() {
    double totalPoints = 0;
    int credits = 0;

    for (final semester in widget.semesters) {
      totalPoints += semester.gpa * semester.creditHours;
      credits += semester.creditHours;
    }

    setState(() {
      totalCredits = credits;
      cgpa = credits == 0 ? 0.0 : totalPoints / credits;
    });
  }

  Widget semesterCard(int index) {
    final semester = widget.semesters[index];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Semester ${index + 1}",
          style: GoogleFonts.poppins(
            fontSize: 26,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 10),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(22),
          margin: const EdgeInsets.only(bottom: 22),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: const Color(0xFF18DFED),
              width: 1.4,
            ),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Column(
            children: [
              rowText("Total GPA", semester.gpa.toStringAsFixed(2)),
              rowText("Total Subjects", semester.subjects.toString()),
              rowText("Total Credit hours", semester.creditHours.toString()),
            ],
          ),
        ),
      ],
    );
  }

  Widget rowText(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: GoogleFonts.poppins(fontSize: 20)),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget resultText(String title, String value) {
    return Column(
      children: [
        Text(title, style: GoogleFonts.poppins(fontSize: 16)),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 32,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
      // Background
      Positioned.fill(
      child: Image.asset(
        "assets/images/background/SignUp_Background.png",
        fit: BoxFit.cover,
      ),
    ),
       SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Total Courses",
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 25),

              Expanded(
                child: ListView.builder(
                  itemCount: widget.semesters.length,
                  itemBuilder: (context, index) {
                    return semesterCard(index);
                  },
                ),
              ),

              Center(
                child: ElevatedButton(
                  onPressed: calculateCgpa,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF18DFED),
                    foregroundColor: Colors.black,
                    fixedSize: const Size(300, 65),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(35),
                    ),
                  ),
                  child: Text(
                    "Calculate CGPA",
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  resultText("Total Credit Hours", "$totalCredits"),
                  resultText("Your CGPA", cgpa.toStringAsFixed(2)),
                ],
              ),
            ],
          ),
        ),
      ),
    ],
      ),
    );
  }
}