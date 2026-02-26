import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:authentication/signup_page_patient.dart';
import 'package:authentication/custom_snackbar.dart';
import 'package:authentication/home_screen.dart';

class LoginAsPatient extends StatefulWidget {
  const LoginAsPatient({super.key});

  @override
  State<LoginAsPatient> createState() => _LoginAsPatientState();
}

class _LoginAsPatientState extends State<LoginAsPatient> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  bool isLoading = false;
  bool isObscure = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  bool isValidEmail(String email) {
    return RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);
  }

  // 🔐 LOGIN FUNCTION
  Future<void> _loginUser() async {
    final String email = emailController.text.trim();
    final String password = passwordController.text.trim();

    // Validation
    if (email.isEmpty || password.isEmpty) {
      CustomSnackbar().showCustomSnackbar(
        context,
        "Please enter both email and password",
        bgColor: Colors.red,
      );
      return;
    }

    if (!isValidEmail(email)) {
      CustomSnackbar().showCustomSnackbar(
        context,
        "Please enter a valid email address",
        bgColor: Colors.red,
      );
      return;
    }

    try {
      setState(() => isLoading = true);

      // Firebase login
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

        // ✅ Navigate to HomeScreen after successful login
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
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
          message = "Invalid email format.";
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

  // 🔁 FORGOT PASSWORD FUNCTION
  Future<void> _forgotPassword() async {
    String email = emailController.text.trim();

    if (email.isEmpty) {
      CustomSnackbar().showCustomSnackbar(
        context,
        "Please enter your registered email.",
        bgColor: Colors.orange,
      );
      return;
    }

    if (!isValidEmail(email)) {
      CustomSnackbar().showCustomSnackbar(
        context,
        "Please enter a valid email address.",
        bgColor: Colors.orange,
      );
      return;
    }

    try {
      setState(() => isLoading = true);

      await _firebaseAuth.sendPasswordResetEmail(email: email);

      CustomSnackbar().showCustomSnackbar(
        context,
        "Password reset email sent! Check your inbox/spam folder.",
        bgColor: Colors.green,
      );
    } on FirebaseAuthException catch (e) {
      String message = "Failed to send reset email.";

      if (e.code == 'user-not-found') {
        message = "No user found with this email.";
      } else if (e.code == 'invalid-email') {
        message = "Invalid email address.";
      }

      CustomSnackbar().showCustomSnackbar(
        context,
        message,
        bgColor: Colors.red,
      );
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 🌄 Background image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/bgimage1.jpeg'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// 🩵 Semi-transparent overlay
          Container(
            color: Colors.white.withOpacity(0.35),
          ),

          /// 💳 Login Card
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Container(
                width: 340,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.85),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 10,
                      spreadRadius: 2,
                      offset: const Offset(2, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// 🩺 Logo
                    Image.asset('assets/logo.png', height: 90),
                    const SizedBox(height: 12),

                    const Text(
                      "ANUDVEGA",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                        color: Color(0xFF004D40),
                      ),
                    ),
                    const SizedBox(height: 30),

                    /// ✉️ Email Field
                    TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        hintText: "Email",
                        prefixIcon: const Icon(Icons.email_outlined),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.teal.shade200),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              const BorderSide(color: Colors.teal, width: 1.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    /// 🔒 Password Field
                    TextField(
                      controller: passwordController,
                      obscureText: isObscure,
                      decoration: InputDecoration(
                        hintText: "Password",
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(
                            isObscure
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() => isObscure = !isObscure);
                          },
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.teal.shade200),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              const BorderSide(color: Colors.teal, width: 1.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    /// 🔁 Forgot Password
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: _forgotPassword,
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

                    /// 🔘 Login Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _loginUser,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00695C),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          elevation: 4,
                        ),
                        child: isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text(
                                "Login",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    /// 🧍‍♂️ Signup Redirect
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
                                builder: (_) => const SignupPagePatient(),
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
        ],
      ),
    );
  }
}
