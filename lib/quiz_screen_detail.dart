import 'package:flutter/material.dart';
import 'package:mindskillz/quiz_question_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class QuizDetailScreen extends StatelessWidget {
  final String title;
  final String imagePath;

  const QuizDetailScreen({
    super.key,
    required this.title,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
    resizeToAvoidBottomInset: false,
      body: Stack(
        children: [

      // Background
      Positioned.fill(
      child: Image.asset(
        "assets/images/background/QuestionQuiz_Background.png",
        fit: BoxFit.cover,
      ),
    ),
       SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Quiz Detail",
                style: GoogleFonts.poppins(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                  shadows: const [
                    Shadow(
                      color: Colors.black26,
                      offset: Offset(3, 3),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              Align(
                alignment: Alignment.centerRight,
                child: ClipRRect(
                  child:Image.asset(
                    "assets/images/quiz.png",
                    height: 90,
                    width: 100,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              QuizInfoCard(
                title: title,
                imagePath: imagePath,
              ),

              const SizedBox(height: 25),

              Center(
                child: SizedBox(
                  width: 300,
                  height: 90,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => QuizQuestionScreen(
                            title: title,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF18DFED),
                      foregroundColor: Colors.black,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40),
                      ),
                    ),
                    child: Text(
                      "Start Quiz",
                      style: GoogleFonts.poppins(
                        fontSize: 28,
                        fontWeight: FontWeight.w500,
                      ),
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
}

class QuizInfoCard extends StatelessWidget {
  final String title;
  final String imagePath;

  const QuizInfoCard({
    super.key,
    required this.title,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: const Color(0xFF18DFED),
          width: 1.4,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "$title Quiz",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF18DFED),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "Test your knowledge\nwith this quiz",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),

              Image.asset(
                imagePath,
                height: 90,
                width: 60,
                fit: BoxFit.contain,
              ),

            ],
          ),

          const SizedBox(height: 30),

          const Row(
            children: [
              Expanded(
                child: QuizStatItem(
                  title: "Questions",
                  value: "25",
                ),
              ),
              Expanded(
                child: QuizStatItem(
                  title: "Time",
                  value: "20 Mins",
                ),
              ),
            ],
          ),

          const SizedBox(height: 45),

          const Row(
            children: [
              Expanded(
                child: QuizStatItem(
                  title: "Difficulty",
                  value: "Medium",
                ),
              ),

            ],
          ),
        ],
      ),
    );
  }
}

class QuizStatItem extends StatelessWidget {
  final String title;
  final String value;

  const QuizStatItem({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: "$title\n",
        style: GoogleFonts.poppins(
          fontSize: 18,
          color: Colors.black,
          height: 1.5,
        ),
        children: [
          TextSpan(
            text: value,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}