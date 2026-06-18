  import 'package:flutter/material.dart';
  import 'package:google_fonts/google_fonts.dart';
  import 'package:mindskillz/cgpa_calculator_Screen.dart';
  
  class CourseInput {
    String name;
    String grade;
    int creditHours;
  
    CourseInput({
      required this.name,
      required this.grade,
      required this.creditHours,
    });
  }
  
  class GpaCalculatorScreen extends StatefulWidget {
    const GpaCalculatorScreen({super.key});
  
    @override
    State<GpaCalculatorScreen> createState() => _GpaCalculatorScreenState();
  }
  
  class _GpaCalculatorScreenState extends State<GpaCalculatorScreen> {
    final List<CourseInput> courses = [
      CourseInput(
        name: "Data Structure and Algorithm",
        grade: "A",
        creditHours: 4,
      ),
    ];
  
    double gpa = 0.0;
    int totalCreditHours = 0;
  
    final Map<String, double> gradePoints = {
      "A": 4.0,
      "B+": 3.5,
      "B": 3.0,
      "C+": 2.5,
      "C": 2.0,
      "D": 1.5,
      "F": 0.0,
    };
  
    int currentSemester = 1;
  
    final Map<int, SemesterResult> semesterResults = {};
    SemesterResult getSemesterResult() {
      double totalPoints = 0;
      int credits = 0;
  
      for (final course in courses) {
        final point = gradePoints[course.grade] ?? 0.0;
        totalPoints += point * course.creditHours;
        credits += course.creditHours;
      }
  
      final calculatedGpa = credits == 0 ? 0.0 : totalPoints / credits;
  
      return SemesterResult(
        gpa: calculatedGpa,
        subjects: courses.length,
        creditHours: credits,
      );
    }
  
    void saveCurrentSemester() {
      semesterResults[currentSemester] = getSemesterResult();
    }
  
    final Map<int, List<CourseInput>> semesterCourses = {};
  
    void addSemester() {
      setState(() {
        saveCurrentSemester();
  
        semesterCourses[currentSemester] = List.from(courses);
  
        currentSemester++;
  
        courses.clear();
  
        courses.add(
          CourseInput(
            name: "Data Structure and Algorithm",
            grade: "A",
            creditHours: 4,
          ),
        );
  
        gpa = 0.0;
        totalCreditHours = 0;
      });
    }
  
    void addCourse() {
      setState(() {
        courses.add(
          CourseInput(
            name: "",
            grade: "A",
            creditHours: 3,
          ),
        );
      });
    }
  
    void removeCourse(int index) {
      setState(() {
        courses.removeAt(index);
      });
    }
  
    void calculateGpa() {
      double totalPoints = 0;
      int credits = 0;
  
      for (final course in courses) {
        final point = gradePoints[course.grade] ?? 0.0;
        totalPoints += point * course.creditHours;
        credits += course.creditHours;
      }
  
      final calculatedGpa = credits == 0 ? 0.0 : totalPoints / credits;
  
      setState(() {
        totalCreditHours = credits;
        gpa = calculatedGpa;
  
        semesterResults[currentSemester] = SemesterResult(
          gpa: calculatedGpa,
          subjects: courses.length,
          creditHours: credits,
        );
      });
    }
  
    Widget courseCard(int index) {
      final course = courses[index];
  
      return Container(
        margin: const EdgeInsets.only(bottom: 18),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: const Color(0xFF18DFED),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  TextFormField(
                    initialValue: course.name,
                    onChanged: (value) => course.name = value,
                    style: GoogleFonts.poppins(fontSize: 20),
                    decoration: const InputDecoration(
                      hintText: "Course Name",
                      border: InputBorder.none,
                    ),
                  ),
  
                  const Divider(color: Color(0xFF18DFED)),
  
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: course.grade,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                          ),
                          items: gradePoints.keys.map((grade) {
                            return DropdownMenuItem(
                              value: grade,
                              child: Text(
                                grade,
                                style: GoogleFonts.poppins(fontSize: 18),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              course.grade = value!;
                            });
                          },
                        ),
                      ),
  
                      const SizedBox(width: 20),
  
                      Expanded(
                        child: DropdownButtonFormField<int>(
                          initialValue: course.creditHours,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                          ),
                          items: [1, 2, 3, 4].map((hour) {
                            return DropdownMenuItem(
                              value: hour,
                              child: Text(
                                "$hour",
                                style: GoogleFonts.poppins(fontSize: 18),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              course.creditHours = value!;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 20,),
  
            IconButton(
              onPressed: () => removeCourse(index),
              icon: const Icon(Icons.cancel, size: 30,),
              color: const Color(0xFF18DFED),
  
            ),
          ],
        ),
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
                  "GPA Calculator",
                  style: GoogleFonts.poppins(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                  ),
                ),
  
                const SizedBox(height: 25),
  
                Row(
                  children: [
  
                Text(
                "Semester $currentSemester",
                  style: GoogleFonts.poppins(fontSize: 20),
                ),
  
                    SizedBox(width: 15,),
  
                    OutlinedButton(
                      onPressed: addSemester,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(30, 45),
                        side: const BorderSide(color: Color(0xFF18DFED)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),
                      child: Text(
                        "Add Semester",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),
  
                const SizedBox(height: 10),
  
                Expanded(
                  child: ListView.builder(
                    itemCount: courses.length,
                    itemBuilder: (context, index) {
                      return courseCard(index);
                    },
                  ),
                ),
  
                     Row(
  
                      children: [
                      OutlinedButton(
                      onPressed: addCourse,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(60, 50),
                        side: const BorderSide(color: Color(0xFF18DFED)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),
                        child: Text(
                          "Add Course",
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                        SizedBox(width: 20,),
  
                        ElevatedButton(
                            onPressed: calculateGpa,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF18DFED),
                              foregroundColor: Colors.black,
                              fixedSize: const Size(160, 50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(35),
                              ),
                            ),
                            child: Text(
                              "Calculate",
                              style: GoogleFonts.poppins(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                      ],
                    ),
  
  
                const SizedBox(height: 10),
  
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    resultText("Total Credit Hours", "$totalCreditHours"),
                    resultText("Your GPA", gpa.toStringAsFixed(2)),
                  ],
                ),
  
  
  
            Center(
              child: TextButton(
                onPressed: () {
                  saveCurrentSemester();
  
                  final results = semesterResults.entries
                      .map((entry) => entry.value)
                      .toList();
  
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CgpaCalculatorScreen(
                        semesters: results,
                      ),
                    ),
                  );
                },
                child: Text(
                  "Go to CGPA Calculator",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: const Color(0xFF18DFED),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
  
              ],
            ),
            ),
        ),
      ],
        ),
      );
    }
  
    Widget resultText(String title, String value) {
      return Column(
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(fontSize: 16),
          ),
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
  }