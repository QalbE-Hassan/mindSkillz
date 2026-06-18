import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mindskillz/bottom_nav_bar.dart';
import 'package:mindskillz/edit_profile_screen.dart';
import 'package:mindskillz/user_profile_model.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  UserProfile profile = const UserProfile(
    name: "Qalb E Hassan",
    studentId: "41175",
    email: "qalbehassan@gmail",
    department: "Software Engineering",
    contactNumber: "+92-3356434934",
    imagePath: "assets/images/profile_pic.png",
    isAssetImage: true,
  );

  ImageProvider getProfileImage() {
    if (profile.isAssetImage) {
      return AssetImage(profile.imagePath);
    } else {
      return FileImage(File(profile.imagePath));
    }
  }

  Future<void> openEditProfile() async {
    final updatedProfile = await Navigator.push<UserProfile>(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfileScreen(profile: profile),
      ),
    );

    if (updatedProfile != null) {
      setState(() {
        profile = updatedProfile;
      });
    }
  }

  Widget infoRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 35),
      child: Row(
        children: [
          Icon(icon, size: 32, color: Colors.black),
          const SizedBox(width: 22),
          Expanded(
            child: Text(
              "$title: $value",
              style: GoogleFonts.poppins(
                fontSize: 18,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),

      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 20, bottom: 20),
              color: const Color(0xFFD9F7FA),
              child: Stack(
                children: [
                  Column(
                    children: [
                      Text(
                        "Profile",
                        style: GoogleFonts.poppins(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          shadows: const [
                            Shadow(
                              color: Colors.black26,
                              offset: Offset(3, 3),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      Center(
                        child: CircleAvatar(
                          radius: 85,
                          backgroundImage: getProfileImage(),
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        profile.name,
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),

                  Positioned(
                    top: 8,
                    right: 22,
                    child: IconButton(
                      onPressed: openEditProfile,
                      icon: const Icon(
                        Icons.edit,
                        size: 30,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 22),
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: const Color(0xFF18DFED),
                    width: 1.4,
                  ),
                  borderRadius: BorderRadius.circular(35),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    infoRow(
                      icon: Icons.person,
                      title: "Student ID",
                      value: profile.studentId,
                    ),
                    infoRow(
                      icon: Icons.email,
                      title: "Email",
                      value: profile.email,
                    ),
                    infoRow(
                      icon: Icons.account_balance,
                      title: "Department",
                      value: profile.department,
                    ),
                    infoRow(
                      icon: Icons.contact_phone,
                      title: "Contact Number",
                      value: profile.contactNumber,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 4),
    );
  }
}


