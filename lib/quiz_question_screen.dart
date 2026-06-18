import 'dart:async';
import 'package:mindskillz/result_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionModel {
  final String question;
  final List<String> options;
  final int correctIndex;

  const QuestionModel({
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}

class QuizQuestionScreen extends StatefulWidget {

  final String title;

  const QuizQuestionScreen({
    super.key,
    required this.title,
  });

  @override
  State<QuizQuestionScreen> createState() => _QuizQuestionScreenState();
}

class _QuizQuestionScreenState extends State<QuizQuestionScreen> {
  List<int?> selectedAnswers = [];
  int currentQuestion = 0;
  int? selectedOption;

  Timer? timer;
  int remainingSeconds = 20 * 60;

  @override
  void initState() {
    selectedAnswers = List.filled(questions.length, null);
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds > 0) {
        setState(() {
          remainingSeconds--;
        });
      } else {
        timer.cancel();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Time is over")),
          );

          Navigator.pop(context);
        }
      }
    });
  }

  String formatTime() {
    int minutes = remainingSeconds ~/ 60;
    int seconds = remainingSeconds % 60;

    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  List<QuestionModel> get questions {
    if (widget.title == "INFORMATION SECURITY") {
      return informationSecurityQuestions;
    } else if (widget.title == "INTRODUCTION TO DATABASE SYSTEM") {
      return databaseQuestions;
    } else {
      return mobileQuestions;
    }
  }

  void previousQuestion() {
    if (currentQuestion > 0) {
      setState(() {
        currentQuestion--;
        selectedOption = selectedAnswers[currentQuestion];
      });
    }
  }

  void nextQuestion() {
    if (selectedOption == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select an option first!")),
      );
      return;
    }

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedOption = selectedAnswers[currentQuestion];
      });
    } else {
      finishQuiz();
    }
  }

  void finishQuiz() {
    timer?.cancel();

    int correct = 0;

    for (int i = 0; i < questions.length; i++) {
      if (selectedAnswers[i] == questions[i].correctIndex) {
        correct++;
      }
    }

    int incorrect = questions.length - correct;
    int usedSeconds = (20 * 60) - remainingSeconds;

    int minutes = usedSeconds ~/ 60;
    int seconds = usedSeconds % 60;

    String timeTaken =
        "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          totalQuestions: questions.length,
          correctAnswers: correct,
          incorrectAnswers: incorrect,
          timeTaken: timeTaken,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestion];

    return Scaffold(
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
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                color: const Color(0xFF18DFED),
                    child : Text(
                      "Question ${currentQuestion + 1} of ${questions.length}",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                ),

              const SizedBox(height: 20),

              Align(
                alignment: Alignment.centerRight,
               child: Text(formatTime(),
               style: TextStyle(color: Colors.red, fontSize: 14,),
               ),
              ),

              const SizedBox(height: 30),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFF18DFED)),
                ),
                child: Text(
                  question.question,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFF18DFED), width: 2),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: List.generate(question.options.length, (index) {
                    final isSelected = selectedOption == index;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedOption = index;
                          selectedAnswers[currentQuestion] = index;
                        });
                      },
                      child: Container(
                        width: double.infinity,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF18DFED)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(25),
                          border: isSelected
                              ? Border.all(color: Colors.black)
                              : null,
                        ),
                        child: Text(
                          question.options[index],
                          style: GoogleFonts.poppins(fontSize: 16),
                          maxLines: 2,
                        ),
                      ),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 35),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    width: 150,
                    height: 70,
                    child: ElevatedButton(
                      onPressed: previousQuestion,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF18DFED),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(35),
                        ),
                      ),
                      child: Text(
                        "Previous",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(
                    width: 150,
                    height: 70,
                    child: ElevatedButton(
                      onPressed: nextQuestion,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF18DFED),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(35),
                        ),
                      ),
                      child: Text(
                        "Next",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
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

const List<QuestionModel> informationSecurityQuestions = [

  QuestionModel(
    question: "Which one is the strongest password?",
    options: [
      "a) password123",
      "b) firaj123",
      "c) p@55sw0rd",
      "d) 7x!Qm#9Lp@2"
    ],
    correctIndex: 3,
  ),

  QuestionModel(
    question: "CIA stands for?",
    options: [
      "a) Control Internet Access",
      "b) Confidentiality Integrity Availability",
      "c) Cyber Internet Attack",
      "d) Computer Internal Access"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which protocol is used for secure web browsing?",
    options: [
      "a) HTTP",
      "b) FTP",
      "c) HTTPS",
      "d) SMTP"
    ],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "What does VPN stand for?",
    options: [
      "a) Virtual Private Network",
      "b) Visual Public Network",
      "c) Virtual Public Node",
      "d) Verified Private Node"
    ],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "Which attack involves sending excessive traffic to a server?",
    options: [
      "a) Phishing",
      "b) SQL Injection",
      "c) DoS Attack",
      "d) Spoofing"
    ],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "What is phishing?",
    options: [
      "a) Database attack",
      "b) Social engineering attack",
      "c) Password encryption",
      "d) Network protocol"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which of the following is a symmetric encryption algorithm?",
    options: [
      "a) RSA",
      "b) ECC",
      "c) AES",
      "d) DSA"
    ],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "What is the purpose of a firewall?",
    options: [
      "a) Store files",
      "b) Filter network traffic",
      "c) Encrypt data",
      "d) Compress files"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which attack targets database queries?",
    options: [
      "a) Phishing",
      "b) SQL Injection",
      "c) DDoS",
      "d) Spoofing"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "What does MFA stand for?",
    options: [
      "a) Multi-Factor Authentication",
      "b) Main File Access",
      "c) Multiple Firewall Access",
      "d) Managed File Authentication"
    ],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "Which one is an example of malware?",
    options: [
      "a) Antivirus",
      "b) Trojan",
      "c) Firewall",
      "d) VPN"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which principle gives users minimum required permissions?",
    options: [
      "a) Open Access",
      "b) Least Privilege",
      "c) Full Control",
      "d) Public Access"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "What is hashing primarily used for?",
    options: [
      "a) Data compression",
      "b) Password storage",
      "c) Network routing",
      "d) File transfer"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which protocol is commonly used for secure remote login?",
    options: [
      "a) Telnet",
      "b) FTP",
      "c) SSH",
      "d) SMTP"
    ],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "What is a brute-force attack?",
    options: [
      "a) Guessing passwords repeatedly",
      "b) Encrypting files",
      "c) Scanning ports",
      "d) Creating backups"
    ],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "Which of the following is NOT malware?",
    options: [
      "a) Worm",
      "b) Trojan",
      "c) Firewall",
      "d) Ransomware"
    ],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "What does SSL/TLS provide?",
    options: [
      "a) Data encryption",
      "b) File compression",
      "c) Network routing",
      "d) Device authentication only"
    ],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "Which attack tricks users into revealing credentials?",
    options: [
      "a) DDoS",
      "b) Phishing",
      "c) Sniffing",
      "d) Spoofing"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which port is commonly used for HTTPS?",
    options: [
      "a) 21",
      "b) 22",
      "c) 80",
      "d) 443"
    ],
    correctIndex: 3,
  ),

  QuestionModel(
    question: "What is ransomware?",
    options: [
      "a) Software that steals RAM",
      "b) Malware that encrypts files for payment",
      "c) Antivirus tool",
      "d) Secure storage"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which type of hacker is authorized to test systems?",
    options: [
      "a) Black Hat",
      "b) White Hat",
      "c) Grey Hat",
      "d) Script Kiddie"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "What is social engineering?",
    options: [
      "a) Manipulating people to gain access",
      "b) Programming websites",
      "c) Building networks",
      "d) Encrypting files"
    ],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "Which security goal ensures data is not altered?",
    options: [
      "a) Availability",
      "b) Integrity",
      "c) Confidentiality",
      "d) Authentication"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "What is the primary purpose of antivirus software?",
    options: [
      "a) Detect and remove malware",
      "b) Encrypt data",
      "c) Route traffic",
      "d) Backup files"
    ],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "Which authentication method is generally the most secure?",
    options: [
      "a) Password only",
      "b) Security questions",
      "c) Multi-Factor Authentication",
      "d) Username only"
    ],
    correctIndex: 2,
  ),
];

const List<QuestionModel> databaseQuestions = [

  QuestionModel(
    question: "Which language is primarily used to query databases?",
    options: ["a) HTML", "b) CSS", "c) SQL", "d) Dart"],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "What is the purpose of a Primary Key?",
    options: [
      "a) Duplicate records",
      "b) Uniquely identify records",
      "c) Store images",
      "d) Create indexes"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which JOIN returns matching rows from both tables?",
    options: [
      "a) LEFT JOIN",
      "b) RIGHT JOIN",
      "c) INNER JOIN",
      "d) FULL JOIN"
    ],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "What does ACID stand for?",
    options: [
      "a) Atomicity Consistency Isolation Durability",
      "b) Access Control Integrity Data",
      "c) Atomic Control Isolation Data",
      "d) Authentication Consistency Integrity Durability"
    ],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "Which normal form removes partial dependency?",
    options: ["a) 1NF", "b) 2NF", "c) 3NF", "d) BCNF"],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which command is used to retrieve data?",
    options: ["a) INSERT", "b) UPDATE", "c) SELECT", "d) DELETE"],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "Which index type provides the fastest lookup?",
    options: ["a) B-Tree", "b) Hash Index", "c) Bitmap", "d) Clustered"],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "What is a Foreign Key?",
    options: [
      "a) Unique identifier",
      "b) Reference to another table",
      "c) Database password",
      "d) Backup key"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which SQL clause filters grouped records?",
    options: ["a) WHERE", "b) HAVING", "c) ORDER BY", "d) LIMIT"],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "What is denormalization?",
    options: [
      "a) Removing tables",
      "b) Adding redundancy for performance",
      "c) Encrypting data",
      "d) Creating indexes"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which SQL function counts rows?",
    options: ["a) SUM()", "b) AVG()", "c) COUNT()", "d) MAX()"],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "Which transaction property ensures data remains valid?",
    options: [
      "a) Atomicity",
      "b) Consistency",
      "c) Isolation",
      "d) Durability"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "What is a deadlock?",
    options: [
      "a) Lost data",
      "b) Two transactions waiting for each other",
      "c) Database crash",
      "d) Index failure"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which JOIN returns all rows from left table?",
    options: [
      "a) INNER JOIN",
      "b) LEFT JOIN",
      "c) RIGHT JOIN",
      "d) CROSS JOIN"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "What is the default sorting order of ORDER BY?",
    options: ["a) DESC", "b) RANDOM", "c) ASC", "d) NONE"],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "Which isolation level prevents dirty reads?",
    options: [
      "a) Read Uncommitted",
      "b) Read Committed",
      "c) Serializable",
      "d) Snapshot"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "What does SQL stand for?",
    options: [
      "a) Structured Query Language",
      "b) System Query Language",
      "c) Secure Query Language",
      "d) Standard Query Logic"
    ],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "Which command removes a table permanently?",
    options: ["a) DELETE", "b) REMOVE", "c) DROP", "d) ERASE"],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "Which database is classified as NoSQL?",
    options: [
      "a) MySQL",
      "b) Postgre SQL",
      "c) Oracle",
      "d) MongoDB"
    ],
    correctIndex: 3,
  ),

  QuestionModel(
    question: "What is indexing used for?",
    options: [
      "a) Faster searching",
      "b) Data deletion",
      "c) Encryption",
      "d) Compression"
    ],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "Which key uniquely identifies each tuple?",
    options: [
      "a) Foreign Key",
      "b) Candidate Key",
      "c) Composite Key",
      "d) Alternate Key"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which SQL command modifies existing records?",
    options: ["a) INSERT", "b) UPDATE", "c) ALTER", "d) MODIFY"],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "What is a Composite Key?",
    options: [
      "a) Multiple databases",
      "b) Multiple columns forming a key",
      "c) Backup key",
      "d) Secondary index"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which normal form removes transitive dependency?",
    options: ["a) 1NF", "b) 2NF", "c) 3NF", "d) 4NF"],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "What is query optimization?",
    options: [
      "a) Encrypting queries",
      "b) Executing queries efficiently",
      "c) Deleting queries",
      "d) Storing queries"
    ],
    correctIndex: 1,
  ),
];

const List<QuestionModel> mobileQuestions = [

  QuestionModel(
    question: "Which company developed Android?",
    options: ["a) Apple", "b) Google", "c) Microsoft", "d) IBM"],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which programming language is used by Flutter?",
    options: ["a) Java", "b) Kotlin", "c) Dart", "d) Python"],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "Which file contains Flutter dependencies?",
    options: ["a) main.dart", "b) pubspec.yaml", "c) app.dart", "d) config.xml"],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which widget is used for a screen structure in Flutter?",
    options: ["a) Scaffold", "b) Column", "c) Row", "d) Text"],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "What is APK in Android?",
    options: [
      "a) Android Package Kit",
      "b) Android Programming Kit",
      "c) Application Package Key",
      "d) App Program Kernel"
    ],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "Which widget creates a clickable button in Flutter?",
    options: [
      "a) Text",
      "b) ElevatedButton",
      "c) Container",
      "d) Column"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which widget arranges children vertically?",
    options: ["a) Row", "b) Stack", "c) Column", "d) Expanded"],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "Which widget arranges children horizontally?",
    options: ["a) Row", "b) Column", "c) Stack", "d) Padding"],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "What is Hot Reload in Flutter?",
    options: [
      "a) Restart app",
      "b) Update UI without losing state",
      "c) Delete cache",
      "d) Build APK"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which widget is used to display text?",
    options: ["a) Label", "b) Text", "c) Container", "d) AppBar"],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "What is the entry point of a Flutter application?",
    options: [
      "a) start()",
      "b) main()",
      "c) init()",
      "d) run()"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which widget is used for scrolling content?",
    options: [
      "a) ListView",
      "b) Text",
      "c) Column",
      "d) Row"
    ],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "Which method updates UI in StatefulWidget?",
    options: [
      "a) refresh()",
      "b) update()",
      "c) setState()",
      "d) buildUI()"
    ],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "Which database is commonly used in Flutter apps?",
    options: ["a) Oracle", "b) SQLite", "c) PostgreSQL", "d) MongoDB"],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "What is the purpose of Navigator in Flutter?",
    options: [
      "a) Database access",
      "b) Screen navigation",
      "c) API calls",
      "d) Authentication"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which Android language is officially recommended by Google?",
    options: ["a) Java", "b) C#", "c) Kotlin", "d) PHP"],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "Which widget allows flexible spacing?",
    options: ["a) Expanded", "b) Text", "c) AppBar", "d) Icon"],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "What is BuildContext?",
    options: [
      "a) Widget location in widget tree",
      "b) Database object",
      "c) API response",
      "d) Memory manager"
    ],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "Which widget displays an image from assets?",
    options: [
      "a) AssetImage",
      "b) Image.asset",
      "c) ImageView",
      "d) PhotoWidget"
    ],
    correctIndex: 1,
  ),

  QuestionModel(
    question: "Which widget detects user taps?",
    options: [
      "a) GestureDetector",
      "b) Container",
      "c) Expanded",
      "d) Card"
    ],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "Which widget is used to create an application bar?",
    options: ["a) Toolbar", "b) Header", "c) AppBar", "d) NavBar"],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "What does UI stand for?",
    options: [
      "a) User Interface",
      "b) Universal Interface",
      "c) User Internet",
      "d) Unique Identifier"
    ],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "What does UX stand for?",
    options: [
      "a) User Experience",
      "b) User Execution",
      "c) Universal Experience",
      "d) User Extension"
    ],
    correctIndex: 0,
  ),

  QuestionModel(
    question: "Which widget places widgets on top of each other?",
    options: ["a) Row", "b) Column", "c) Stack", "d) Wrap"],
    correctIndex: 2,
  ),

  QuestionModel(
    question: "Which command runs a Flutter application?",
    options: [
      "a) flutter build",
      "b) flutter create",
      "c) flutter run",
      "d) flutter init"
    ],
    correctIndex: 2,
  ),
];