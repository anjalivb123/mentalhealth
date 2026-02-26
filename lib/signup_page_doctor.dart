import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:authentication/doctor_homescreen.dart';
import 'package:authentication/custom_snackbar.dart';

class SignupPageDoctor extends StatefulWidget {
  const SignupPageDoctor({super.key});

  @override
  State<SignupPageDoctor> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupPageDoctor>
    with SingleTickerProviderStateMixin {
  final _nameController = TextEditingController();
  final _professionController = TextEditingController();
  final _contactController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String? _selectedGender;
  bool isLoading = false;
  bool obscurePassword = true;
  bool obscureConfirm = true;

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  late AnimationController _controller;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
    _floatAnimation = Tween<double>(begin: -3, end: 3).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _nameController.dispose();
    _professionController.dispose();
    _contactController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _signup() async {
    String name = _nameController.text.trim();
    String profession = _professionController.text.trim();
    String contact = _contactController.text.trim();
    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();
    String confirmPassword = _confirmPasswordController.text.trim();

    if (name.isEmpty ||
        profession.isEmpty ||
        contact.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        _selectedGender == null) {
      CustomSnackbar().showCustomSnackbar(
        context,
        "All fields including gender are required",
        bgColor: Colors.red,
      );
      return;
    }

    // ✅ Mobile number validation: exactly 10 digits
    if (contact.length != 10 || !RegExp(r'^[0-9]+$').hasMatch(contact)) {
      CustomSnackbar().showCustomSnackbar(
        context,
        "Contact number must be exactly 10 digits",
        bgColor: Colors.red,
      );
      return;
    }

    if (password != confirmPassword) {
      CustomSnackbar().showCustomSnackbar(
        context,
        "Passwords do not match",
        bgColor: Colors.red,
      );
      return;
    }

    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email)) {
      CustomSnackbar().showCustomSnackbar(
        context,
        "Enter a valid email address",
        bgColor: Colors.red,
      );
      return;
    }

    if (password.length < 6) {
      CustomSnackbar().showCustomSnackbar(
        context,
        "Password must be at least 6 characters long",
        bgColor: Colors.red,
      );
      return;
    }

    try {
      setState(() => isLoading = true);

      // ✅ Firebase signup
      UserCredential userCredential = await _firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);

      log("Doctor UID: ${userCredential.user?.uid}");

      CustomSnackbar().showCustomSnackbar(
        context,
        "Signup successful!",
        bgColor: Colors.green,
      );

      // Clear fields
      _nameController.clear();
      _professionController.clear();
      _contactController.clear();
      _emailController.clear();
      _passwordController.clear();
      _confirmPasswordController.clear();

      // Navigate to Doctor Home
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const DoctorHomeScreen()),
      );
    } on FirebaseAuthException catch (error) {
      String message = "Signup failed. Please try again.";
      if (error.code == 'email-already-in-use') {
        message = "This email is already registered.";
      } else if (error.code == 'invalid-email') {
        message = "Invalid email address.";
      } else if (error.code == 'weak-password') {
        message = "Password is too weak.";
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

  Widget _buildTextField(
    TextEditingController controller,
    String hint, {
    bool obscure = false,
    IconData? icon,
    VoidCallback? toggleObscure,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xFF04454E)),
        suffixIcon: toggleObscure != null
            ? IconButton(
                icon: Icon(
                  obscure ? Icons.visibility_off : Icons.visibility,
                  color: const Color(0xFF04454E),
                ),
                onPressed: toggleObscure,
              )
            : null,
        filled: true,
        fillColor: Colors.white.withOpacity(0.8),
        hintText: hint,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              BorderSide(color: const Color(0xFF04454E).withOpacity(0.3)),
        ),
      ),
    );
  }

  Widget _buildGenderDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedGender,
      onChanged: (value) {
        setState(() {
          _selectedGender = value;
        });
      },
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.male, color: Color(0xFF04454E)),
        filled: true,
        fillColor: Colors.white.withOpacity(0.8),
        hintText: "Select Gender",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              BorderSide(color: const Color(0xFF04454E).withOpacity(0.3)),
        ),
      ),
      items: const [
        DropdownMenuItem(value: "Male", child: Text("Male")),
        DropdownMenuItem(value: "Female", child: Text("Female")),
        DropdownMenuItem(value: "Other", child: Text("Other")),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final double formWidth = 350;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/bgimage1.jpeg",
              fit: BoxFit.cover,
            ),
          ),
          AnimatedBuilder(
            animation: _floatAnimation,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _floatAnimation.value),
                child: child,
              );
            },
            child: Center(
              child: Container(
                width: formWidth + 50,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.35),
                  borderRadius: BorderRadius.circular(40),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset("assets/logo.png", height: 120, width: 120),
                      const SizedBox(height: 20),
                      _buildTextField(_nameController, "Full Name",
                          icon: Icons.person_outline),
                      const SizedBox(height: 15),
                      _buildTextField(_professionController, "Profession",
                          icon: Icons.work_outline),
                      const SizedBox(height: 15),
                      _buildTextField(_contactController, "Contact Number",
                          icon: Icons.phone_outlined,
                          keyboardType: TextInputType.phone),
                      const SizedBox(height: 15),
                      _buildTextField(_emailController, "Email",
                          icon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress),
                      const SizedBox(height: 15),
                      _buildGenderDropdown(),
                      const SizedBox(height: 15),
                      _buildTextField(_passwordController, "Password",
                          obscure: obscurePassword,
                          icon: Icons.lock_outline,
                          toggleObscure: () => setState(() {
                                obscurePassword = !obscurePassword;
                              })),
                      const SizedBox(height: 15),
                      _buildTextField(
                        _confirmPasswordController,
                        "Confirm Password",
                        obscure: obscureConfirm,
                        icon: Icons.lock_reset_outlined,
                        toggleObscure: () => setState(() {
                          obscureConfirm = !obscureConfirm;
                        }),
                      ),
                      const SizedBox(height: 25),
                      GestureDetector(
                        onTap: isLoading ? null : _signup,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          height: 45,
                          width: formWidth,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0xFF04454E),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: isLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : const Text(
                                  "Signup",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: RichText(
                          text: const TextSpan(
                            children: [
                              TextSpan(
                                text: "Already have an account? ",
                                style: TextStyle(
                                  color: Color(0xFF04454E),
                                  fontSize: 14,
                                ),
                              ),
                              TextSpan(
                                text: "Login",
                                style: TextStyle(
                                  color: Color(0xFF04454E),
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
