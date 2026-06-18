import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'signup_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> {


  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool isHidden = true;
  Future<void> _login() async {

    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter email and password"),
        ),
      );
      return;
    }

    try {

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Login Successful"),
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => DashboardScreen(),
        ),
      );

    } on FirebaseAuthException catch (e) {

      String message = "";

      if (e.code == 'user-not-found') {
        message = "No account found with this email";
      }
      else if (e.code == 'wrong-password') {
        message = "Incorrect password";
      }
      else if (e.code == 'invalid-email') {
        message = "Invalid email format";
      }
      else if (e.code == 'invalid-credential') {
        message = "Email or password is incorrect";
      }
      else {
        message = e.message ?? "Login Failed";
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

    Center(
        child: Padding(

          padding: const EdgeInsets.symmetric(
            horizontal: 25,
            vertical: 40,
          ),

          child: Column(


            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                "Login",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),


              Row(
                children: [

                  Text(
                    "Don't have an account?",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(width: 8),

                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SignupScreen(),
                        ),
                      );
                    },

                    child: Text(
                      "Sign Up",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF18dfed),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 40),

              // EMAIL FIELD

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
                  controller: emailController,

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

              SizedBox(height: 25),

              // PASSWORD FIELD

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
                  controller: passwordController,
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

              SizedBox(height: 40),

              // LOGIN BUTTON

              Center(
                child: SizedBox(
                  width: 150,
                  height: 50,

                  child: ElevatedButton(

                    onPressed: _login,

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
                      "Login",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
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
