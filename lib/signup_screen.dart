import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mindskillz/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SignupScreen extends StatefulWidget {

  @override
  State<SignupScreen> createState() => SignupScreenState();
}

class SignupScreenState extends State<SignupScreen> {

  TextEditingController nameControllerS = TextEditingController();
  TextEditingController emailControllerS = TextEditingController();
  TextEditingController phoneControllerS = TextEditingController();
  TextEditingController passwordControllerS = TextEditingController();

  bool isHidden = true;

    Future<void> _signUp() async {

      String name = nameControllerS.text.trim();
      String email = emailControllerS.text.trim();
      String phone = phoneControllerS.text.trim();
      String password = passwordControllerS.text.trim();

      if (name.isEmpty ||
          email.isEmpty ||
          password.isEmpty) {

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please fill all fields"),
          ),
        );
        return;
      }

      try {

        UserCredential userCredential =
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );

        await FirebaseFirestore.instance
            .collection("users")
            .doc(userCredential.user!.uid)
            .set({
          "uid": userCredential.user!.uid,
          "name": name,
          "email": email,
          "createdAt": DateTime.now(),
        });


        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Account Created Successfully"),
          ),
        );

        Future.delayed(const Duration(seconds: 1), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => LoginScreen(),
            ),
          );
        });


      } on FirebaseAuthException catch (e) {

        String message = "";

        if (e.code == 'email-already-in-use') {
          message = "This email is already registered";
        }
        else if (e.code == 'weak-password') {
          message = "Password should be at least 6 characters";
        }
        else if (e.code == 'invalid-email') {
          message = "Invalid email format";
        }
        else {
          message = e.message ?? "Signup Failed";
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
      }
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

        child: Column(

          children: [
            Padding(
              padding: EdgeInsets.only(
                  top: 100,
                  left: 35,
                  right: 35
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Create Account",
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                      shadows: [
                        Shadow(
                          color: Colors.black38,
                          offset: Offset(3, 3),
                          blurRadius: 5,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 15),

                  Row(
                    children: [
                      Text(
                        "Already have an account?",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),

                      SizedBox(width: 20),

                      InkWell(
                        onTap: (){
                          Navigator.pop(
                              context,
                            MaterialPageRoute(
                                builder: (context) => LoginScreen(),
                            ),
                          );
                        },

                        child: Text(
                          "Login",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF18dfed),
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            Padding(
              padding: EdgeInsets.only(
                  left: 20,
                  right: 20
              ),

              child: Column(
                children: [

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),

                  child: TextFormField(
                    controller: emailControllerS,
                    decoration: InputDecoration(
                      hintText: "Email",
                      hintStyle: TextStyle(
                        color: Colors.grey,
                      ),

                      prefixIcon: Icon(
                        Icons.email_outlined,
                        color: Colors.black,
                      ),

                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          width: 2.0,
                          style: BorderStyle.solid,
                        ),
                        borderRadius: BorderRadius.circular(18),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xFF18dfed),
                          width: 2.0,
                          style: BorderStyle.solid,
                        ),
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                  ),
              ),

                  SizedBox(height: 20),


                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),

                    child: TextFormField(
                      controller: passwordControllerS,
                      obscureText: isHidden,

                      decoration: InputDecoration(

                        hintText: "Password",
                        hintStyle: TextStyle(
                          color: Colors.grey,
                        ),

                        prefixIcon: Icon(
                          Icons.lock_outline,
                          color: Colors.black,
                        ),

                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              isHidden = !isHidden;
                            });
                          },

                          icon: Icon(
                            isHidden
                                ? Icons.visibility_off
                                : Icons.visibility,

                            color: Colors.black,
                          ),
                        ),

                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 2.0,
                            style: BorderStyle.solid,
                          ),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFF18dfed),
                            width: 2.0,
                            style: BorderStyle.solid,
                          ),
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                    ),

                  ),

                  SizedBox(height: 20,),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),

                    child: TextFormField(
                      controller: nameControllerS,

                      decoration: InputDecoration(

                        hintText: "Name",
                        hintStyle: TextStyle(
                          color: Colors.grey,
                        ),

                        prefixIcon: Icon(
                          Icons.person_outline,
                          color: Colors.black,
                        ),

                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 2.0,
                            style: BorderStyle.solid,
                          ),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFF18dfed),
                            width: 2.0,
                            style: BorderStyle.solid,
                          ),
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: _signUp,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF18dfed),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40),
                        side: BorderSide(
                          color: Colors.black,
                          width: 2,

                        ),
                      ),
                    ),

                    child: Text(
                      "SignUp",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    ],
      ),
    );
  }
}
