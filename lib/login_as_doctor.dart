import 'dart:developer';
import 'package:authentication/signup_page_doctor.dart';
import 'package:authentication/doctor_homescreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:authentication/custom_snackbar.dart';

class LoginAsDoctor extends StatefulWidget {
  const LoginAsDoctor({super.key});

  @override
  State<LoginAsDoctor> createState() => _LoginAsDoctorState();
}

class _LoginAsDoctorState extends State<LoginAsDoctor>
    with TickerProviderStateMixin {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  bool isLoading = false;
  bool isObscure = true;

  late AnimationController _floatController;
  double cardOpacity = 0;
  double cardScale = 0.9;

  @override
  void initState() {
    super.initState();

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    Future.delayed(const Duration(milliseconds: 200), () {
      setState(() {
        cardOpacity = 1;
        cardScale = 1;
      });
    });
  }

  @override
  void dispose() {
    _floatController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  bool isValidEmail(String email) {
    return RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);
  }

  Future<void> _loginUser() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      CustomSnackbar().showCustomSnackbar(
        context,
        "Please enter both email and password.",
        bgColor: Colors.red,
      );
      return;
    }

    if (!isValidEmail(email)) {
      CustomSnackbar().showCustomSnackbar(
        context,
        "Enter a valid email address.",
        bgColor: Colors.red,
      );
      return;
    }

    if (password.length < 6) {
      CustomSnackbar().showCustomSnackbar(
        context,
        "Password must be at least 6 characters long.",
        bgColor: Colors.red,
      );
      return;
    }

    try {
      setState(() => isLoading = true);

      UserCredential userCredential = await _firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);

      log("User UID: ${userCredential.user?.uid}");

      if (mounted) {
        CustomSnackbar().showCustomSnackbar(
          context,
          "Login Successful!",
          bgColor: Colors.green,
        );

        emailController.clear();
        passwordController.clear();

        // ✅ Navigate to DoctorHomeScreen instead of "do()"
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const DoctorHomeScreen()),
        );
      }
    } on FirebaseAuthException catch (error) {
      String message = "Login failed. Please try again.";

      switch (error.code) {
        case 'user-not-found':
          message = "No user found with this email.";
          break;
        case 'wrong-password':
          message = "Incorrect password. Please try again.";
          break;
        case 'invalid-email':
          message = "The email format is invalid.";
          break;
        case 'user-disabled':
          message = "This user account has been disabled.";
          break;
      }

      CustomSnackbar().showCustomSnackbar(
        context,
        message,
        bgColor: Colors.red,
      );
    } catch (e) {
      CustomSnackbar().showCustomSnackbar(
        context,
        "An unexpected error occurred. Please try again.",
        bgColor: Colors.red,
      );
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    double floatOffset = 3 * (_floatController.value - 0.5);

    return Scaffold(
      body: Stack(
        children: [
          // ✅ Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/bgimage1.jpeg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // ✅ Transparent overlay
          Container(color: Colors.teal.withOpacity(0.15)),

          // ✅ Center login card
          Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 600),
              transform: Matrix4.identity()
                ..scale(cardScale)
                ..translate(0.0, floatOffset),
              curve: Curves.easeOut,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 800),
                opacity: cardOpacity,
                curve: Curves.easeOut,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Container(
                    width: 340,
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Colors.tealAccent.withOpacity(0.4),
                        width: 1.2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedScale(
                          scale: cardOpacity,
                          duration: const Duration(milliseconds: 800),
                          curve: Curves.easeOutBack,
                          child: Image.asset('assets/logo.png', height: 90),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          "ANUDVEGA",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF004D40),
                            letterSpacing: 1.3,
                          ),
                        ),
                        const SizedBox(height: 30),

                        _buildTextField(
                          controller: emailController,
                          hintText: "Email",
                          icon: Icons.email_outlined,
                        ),
                        const SizedBox(height: 18),

                        _buildTextField(
                          controller: passwordController,
                          hintText: "Password",
                          icon: Icons.lock_outline,
                          isPassword: true,
                        ),
                        const SizedBox(height: 10),

                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              // TODO: Add Forgot Password logic
                            },
                            child: const Text(
                              "Forgot Password?",
                              style: TextStyle(
                                color: Colors.teal,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: isLoading ? null : _loginUser,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF00695C),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding:
                                  const EdgeInsets.symmetric(vertical: 14),
                              elevation: 6,
                            ),
                            child: isLoading
                                ? const CircularProgressIndicator(
                                    color: Colors.white)
                                : const Text(
                                    "Login",
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "New user? ",
                              style: TextStyle(fontSize: 14),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const SignupPageDoctor(),
                                  ),
                                );
                              },
                              child: const Text(
                                "Signup",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.teal,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Custom text field builder
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool isPassword = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword ? isObscure : false,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(icon, color: Colors.teal),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  isObscure ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey,
                ),
                onPressed: () {
                  setState(() => isObscure = !isObscure);
                },
              )
            : null,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.teal.shade100),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.teal, width: 1.5),
        ),
      ),
    );
  }
}
