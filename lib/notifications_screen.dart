import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mindskillz/bottom_nav_bar.dart';

class NotificationsScreen extends StatelessWidget {

  final List<Map<String, dynamic>> notifications = [
    {
      "title": "Information Security Task Submitted",
      "time": "6 days ago",
      "icon": Icons.assignment_turned_in_outlined,
    },
    {
      "title": "Overdue: Task 6",
      "time": "6 days ago",
      "icon": Icons.upload_file,
    },
    {
      "title": "You have assignments due in 7 days",
      "time": "6 days ago",
      "icon": Icons.upload_file,
    },
    {
      "title": "Data base management system project",
      "time": "a day ago",
      "icon": Icons.upload_file,
    },
    {
      "title": "Mobile application quiz in friday",
      "time": "6 days ago",
      "icon": Icons.quiz_outlined,
    },
  ];

  Widget notificationCard({
    required IconData icon,
    required String title,
    required String time,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: const Color(0xFF18DFED),
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(35),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 34,
            color: Color(0xFF18DFED),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  time,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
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
        "assets/images/background/Notification_Background.png",
        fit: BoxFit.cover,
      ),
    ),

    SafeArea(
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
                "Notification",
                style: GoogleFonts.poppins(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                  shadows: const [
                    Shadow(
                      color: Colors.black26,
                      offset: Offset(3, 3),
                      blurRadius: 5,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: notifications.length,
                itemBuilder: (context, index) {
                  final item = notifications[index];

                  return notificationCard(
                    icon: item["icon"],
                    title: item["title"],
                    time: item["time"],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ],

      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: 2,
      ),
    );
  }
}