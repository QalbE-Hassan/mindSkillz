import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mindskillz/bottom_nav_bar.dart';
import 'package:mindskillz/course_detail_screen.dart';

class MyCoursesScreen extends StatefulWidget {
  @override
  State<MyCoursesScreen> createState() => _MyCoursesScreenState();
}

class _MyCoursesScreenState extends State<MyCoursesScreen> {

  int currentIndex = 1;

  final List<Map<String, String>> courses = [
    {
      "title": "INFORMATION SECURITY",
      "image": "assets/images/security.png",
      "time": "Monday 08:00 09:35     Tuesday 09:35 11:05",
    },
    {
      "title": "INTRODUCTION TO DATABASE SYSTEM",
      "image": "assets/images/database.png",
      "time": "Monday 08:00 09:35     Tuesday 09:35 11:05",
    },
    {
      "title": "SYSTEM FOR SMALL & MOBILE PLATFORMS",
      "image": "assets/images/mobile.png",
      "time": "Monday 08:00 09:35     Tuesday 09:35 11:05",
    },
  ];

  Widget courseCard(Map<String, String> course) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CourseDetailScreen(
              courseName: course["title"]!,
            ),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        padding: EdgeInsets.all(20),
        height: 150,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: Color(0xFF18DFED)),
        ),
        child: Row(
          children: [
            Container(
              height: 80,
              width: 80,
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Color(0xFF18DFED)),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.asset(course["image"]!,
                  fit: BoxFit.contain),
            ),

            SizedBox(width: 18),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Course Name"),
                          content: Text(course["title"]!),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("OK"),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Text(
                      course["title"]!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    course["time"]!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F8F8),

      body: SafeArea(
        child: Stack(
          children: [
            Container(
              height: 400,
              decoration: BoxDecoration(
                color: Color(0xFFD9F7FA),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(220),
                  bottomRight: Radius.circular(220),
                ),
              ),
            ),

            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 30, left: 35),
                    child: Text(
                      "MyCourses",
                      style: GoogleFonts.poppins(
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                        shadows: [
                          Shadow(
                            color: Colors.black26,
                            offset: Offset(3, 3),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 30),

                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    height: 55,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Color(0xFF18DFED),
                        width: 2,
                      ),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Filter my courses",
                        hintStyle: GoogleFonts.poppins(
                          fontSize: 18,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.black,
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                  ),

                  SizedBox(height: 30),

                  ...courses.map((course) => courseCard(course)).toList(),

                  SizedBox(height: 90),
                ],
              ),
            ),
          ],
        ),
      ),

        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: 1,
        ),
    );
  }
}

