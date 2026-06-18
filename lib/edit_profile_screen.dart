import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mindskillz/user_profile_model.dart';

class EditProfileScreen extends StatefulWidget {
  final UserProfile profile;

  const EditProfileScreen({
    super.key,
    required this.profile,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController nameController;
  late TextEditingController studentIdController;
  late TextEditingController emailController;
  late TextEditingController departmentController;
  late TextEditingController contactController;

  String? selectedImagePath;
  bool isAssetImage = true;

  final ImagePicker imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.profile.name);
    studentIdController = TextEditingController(text: widget.profile.studentId);
    emailController = TextEditingController(text: widget.profile.email);
    departmentController = TextEditingController(text: widget.profile.department);
    contactController = TextEditingController(text: widget.profile.contactNumber);

    selectedImagePath = widget.profile.imagePath;
    isAssetImage = widget.profile.isAssetImage;
  }

  @override
  void dispose() {
    nameController.dispose();
    studentIdController.dispose();
    emailController.dispose();
    departmentController.dispose();
    contactController.dispose();
    super.dispose();
  }

  Future<void> pickImageFromGallery() async {
    final XFile? image = await imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      setState(() {
        selectedImagePath = image.path;
        isAssetImage = false;
      });
    }
  }

  ImageProvider getProfileImage() {
    if (isAssetImage) {
      return AssetImage(selectedImagePath!);
    } else {
      return FileImage(File(selectedImagePath!));
    }
  }

  Widget inputField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: GoogleFonts.poppins(fontSize: 18),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: GoogleFonts.poppins(
            fontSize: 16,
            color: Colors.black54,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color(0xFF18DFED),
              width: 1.4,
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color(0xFF18DFED),
              width: 2,
            ),
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
    );
  }

  void saveProfile() {
    final updatedProfile = widget.profile.copyWith(
      name: nameController.text.trim(),
      studentId: studentIdController.text.trim(),
      email: emailController.text.trim(),
      department: departmentController.text.trim(),
      contactNumber: contactController.text.trim(),
      imagePath: selectedImagePath,
      isAssetImage: isAssetImage,
    );

    Navigator.pop(context, updatedProfile);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 20, bottom: 25),
                color: const Color(0xFFD9F7FA),
                child: Column(
                  children: [
                    Text(
                      "Edit Profile",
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

                    const SizedBox(height: 25),

                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 85,
                          backgroundImage: getProfileImage(),
                        ),

                        Positioned(
                          right: 5,
                          bottom: 5,
                          child: InkWell(
                            onTap: pickImageFromGallery,
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: const BoxDecoration(
                                color: Color(0xFFD9F7FA),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.add_a_photo,
                                size: 32,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 22),
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: const Color(0xFF18DFED),
                    width: 1.4,
                  ),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [
                    inputField(
                      label: "Name",
                      controller: nameController,
                    ),
                    inputField(
                      label: "Student ID",
                      controller: studentIdController,
                      keyboardType: TextInputType.number,
                    ),
                    inputField(
                      label: "Email",
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    inputField(
                      label: "Department",
                      controller: departmentController,
                    ),
                    inputField(
                      label: "Contact Number",
                      controller: contactController,
                      keyboardType: TextInputType.phone,
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      width: double.infinity,
                      height: 58,
                      child: ElevatedButton(
                        onPressed: saveProfile,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF18DFED),
                          foregroundColor: Colors.black,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        child: Text(
                          "Save Profile",
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}