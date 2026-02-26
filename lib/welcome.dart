import 'package:authentication/login_as_doctor.dart';
import 'package:authentication/login_as_patient.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> with TickerProviderStateMixin {
  late AnimationController _floatController;

  double vboxOpacity = 0;
  double vboxScale = 0.9;
  bool showWelcome = false;
  bool showLogo = false;
  bool showQuestion = false;
  bool showUser = false;
  bool showDoctor = false;

  @override
  void initState() {
    super.initState();

    // Smooth floating animation for the card
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    startEntranceAnimation();
  }

  Future<void> startEntranceAnimation() async {
    setState(() {
      vboxOpacity = 1;
      vboxScale = 1;
    });

    await Future.delayed(const Duration(milliseconds: 250));
    setState(() => showWelcome = true);
    await Future.delayed(const Duration(milliseconds: 250));
    setState(() => showLogo = true);
    await Future.delayed(const Duration(milliseconds: 250));
    setState(() => showQuestion = true);
    await Future.delayed(const Duration(milliseconds: 250));
    setState(() => showUser = true);
    await Future.delayed(const Duration(milliseconds: 150));
    setState(() => showDoctor = true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  void navigateToUser() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LoginAsPatient()),
    );
  }

  void navigateToDoctor() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LoginAsDoctor()),
    );
  }

  Widget buildAnimatedButton(String text, VoidCallback onPressed) {
    return GestureDetector(
      onTapDown: (_) => setState(() {}),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 100));
        onPressed();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 200,
        height: 45,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFF055D63), // Calm teal shade
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final floatOffset = 3 * (_floatController.value - 0.5);

    return Scaffold(
      body: Stack(
        children: [
          /// 🌄 Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/bgimage1.jpeg"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// 🌈 Faint Gradient Overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white.withOpacity(0.3),
                  const Color.fromARGB(255, 78, 171, 184).withOpacity(0.3),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          /// ✨ Floating Center Card
          Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 600),
              transform: Matrix4.identity()
                ..scale(vboxScale)
                ..translate(0.0, floatOffset),
              curve: Curves.easeOut,
              child: AnimatedOpacity(
                opacity: vboxOpacity,
                duration: const Duration(milliseconds: 600),
                child: Container(
                  padding: const EdgeInsets.all(25),
                  width: 350,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3), // faint card
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.4),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      /// 💬 Welcome Text
                      AnimatedOpacity(
                        opacity: showWelcome ? 1 : 0,
                        duration: const Duration(milliseconds: 400),
                        child: const Text(
                          "Welcome",
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.3,
                            shadows: [
                              Shadow(
                                offset: Offset(1, 1),
                                blurRadius: 6,
                                color: Colors.black38,
                              )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      /// 🩺 Logo Animation
                      AnimatedScale(
                        scale: showLogo ? 1 : 0.85,
                        duration: const Duration(milliseconds: 600),
                        curve: Curves.easeInOut,
                        child: AnimatedOpacity(
                          opacity: showLogo ? 1 : 0,
                          duration: const Duration(milliseconds: 600),
                          child: Image.asset(
                            "assets/logo.png",
                            width: 130,
                            height: 130,
                          ),
                        ),
                      ),
                      const SizedBox(height: 25),

                      /// ❓ Question Text
                      AnimatedOpacity(
                        opacity: showQuestion ? 1 : 0,
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                        child: const Text(
                          "Are you a Doctor or a User?",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 0.5,
                            shadows: [
                              Shadow(
                                offset: Offset(1, 1),
                                blurRadius: 4,
                                color: Colors.black38,
                              )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 25),

                      /// 👤 User Button
                      AnimatedOpacity(
                        opacity: showUser ? 1 : 0,
                        duration: const Duration(milliseconds: 400),
                        child: buildAnimatedButton("User", navigateToUser),
                      ),
                      const SizedBox(height: 18),

                      /// 👨‍⚕️ Doctor Button
                      AnimatedOpacity(
                        opacity: showDoctor ? 1 : 0,
                        duration: const Duration(milliseconds: 400),
                        child: buildAnimatedButton("Doctor", navigateToDoctor),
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
