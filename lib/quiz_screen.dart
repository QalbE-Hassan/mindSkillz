import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mindskillz/bottom_nav_bar.dart';
import 'package:mindskillz/quiz_screen_detail.dart';

class QuizCategory {
  final String title;
  final String imagePath;
  final double rating;
  final int stars;

  const QuizCategory({
    required this.title,
    required this.imagePath,
    required this.rating,
    required this.stars,
  });
}

class QuizScreen extends StatefulWidget {


  static const List<QuizCategory> categories = [
    QuizCategory(
      title: "INFORMATION SECURITY",
      imagePath: "assets/images/security.png",
      rating: 4.8,
      stars: 4,
    ),
    QuizCategory(
      title: "INTRODUCTION TO DATABASE SYSTEM",
      imagePath: "assets/images/database.png",
      rating: 4.0,
      stars: 4,
    ),
    QuizCategory(
      title: "SYSTEM FOR SMALL & MOBILE PLATFORMS",
      imagePath: "assets/images/mobile.png",
      rating: 3.0,
      stars: 3,
    ),
  ];

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

      // Background
      Positioned.fill(
      child: Image.asset(
        "assets/images/background/Quiz_Background.png",
        fit: BoxFit.cover,
      ),
    ),
    SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "QUIZ",
                      style: GoogleFonts.poppins(
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.help_outline,
                    size: 110,
                    color: Color(0xFF18DFED),
                  ),
                ],
              ),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: const Color(0xFF18DFED),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Text(
                  "Test your knowledge and\nchallenge your mind!",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Categories",
                    style: GoogleFonts.poppins(fontSize: 16),
                  ),
                  Text(
                    "View All",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Expanded(
                child: ListView.builder(
                  itemCount: QuizScreen.categories.length,
                  itemBuilder: (context, index) {
                    final category = QuizScreen.categories[index];
                    return InkWell(

                      borderRadius: BorderRadius.circular(20),
                      focusColor: Colors.black,
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => QuizDetailScreen(
                              title: category.title,
                              imagePath: category.imagePath,
                            ),
                          ),
                        );
                      },
                      child: QuizCategoryCard(
                        category: QuizScreen.categories[index],
                        isSelected: selectedIndex == index,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      ],
      ),
        bottomNavigationBar: const CustomBottomNavBar(currentIndex: 3
      ),
    );

  }
}

class QuizCategoryCard extends StatelessWidget {
  final QuizCategory category;
  final bool isSelected;

  const QuizCategoryCard({
    super.key,
    required this.category,
    required this.isSelected,
  });

  Widget buildStars() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return Icon(
          Icons.star,
          size: 26,
          color: index < category.stars
              ? const Color(0xFFFFB74D)
              : Colors.grey.shade300,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF18DFED) : Colors.white,
        border: Border.all(
          color: const Color(0xFF18DFED),
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Image.asset(
            category.imagePath,
            height: 60,
            width: 60,
            fit: BoxFit.contain,
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),

                const Spacer(),

                Align(
                  alignment: Alignment.bottomRight,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          radius: 17,
                          backgroundColor: const Color(0xFF18DFED),
                          child: Text(
                            "A",
                            style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        buildStars(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          Text(
            category.rating.toStringAsFixed(1),
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: isSelected ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}