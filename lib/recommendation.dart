import 'package:flutter/material.dart';
import 'package:authentication/exercise_page.dart';
import 'package:authentication/meditation_page.dart';
import 'package:authentication/affirmation_page.dart';
import 'package:authentication/dodonot_page.dart';

class RecommendationPage extends StatelessWidget {
  const RecommendationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Recommendations"),
          backgroundColor: const Color(0xFF6C63FF),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(
            children: [
              const Text(
                "Recommendations",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF04454E),
                ),
              ),
              const SizedBox(height: 20),

              // Exercise card
              _RecommendationCard(
                title: "Exercise",
                subtitle: "Morning Yoga Routine",
                description:
                    "Start your day with energizing yoga poses that improve flexibility and calm the mind.\n✓ Duration: 20 minutes\n✓ Beginner level\n✓ Needs: Yoga Mat",
                buttonText: "Start",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ExercisePage()),
                  );
                },
              ),

              const SizedBox(height: 8),

              // Meditation card
              _RecommendationCard(
                title: "Meditation",
                subtitle: "Mindfulness Meditation",
                description:
                    "Practice mindfulness to reduce stress and stay grounded.\n🕒 Duration: 15 minutes\n🎧 Guided audio\n🌿 Stress Relief",
                buttonText: "Begin",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const MeditationPage()),
                  );
                },
              ),

              const SizedBox(height: 8),

              // Affirmation card
              _RecommendationCard(
                title: "Daily Affirmations",
                subtitle: "Positive Self-Talk",
                description:
                    "Boost your confidence with powerful daily affirmations.\n✨ Example: 'I am strong and capable.'\n✓ Personalized affirmations daily",
                buttonText: "Begin",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AffirmationPage()),
                  );
                },
              ),

              const SizedBox(height: 8),

              // Do's & Don'ts card
              _RecommendationCard(
                title: "Do’s & Don’ts",
                subtitle: "Guidelines and Warnings",
                description:
                    "List your Do’s and Don’ts to improve focus and emotional balance.",
                buttonText: "Begin",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DoDontPage(
                        onBack: () => Navigator.pop(context),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//
// ---------------- REUSABLE CARD ----------------
//
class _RecommendationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String description;
  final String buttonText;
  final VoidCallback onPressed;

  const _RecommendationCard({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("🔹 $title",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(subtitle, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text(description, style: const TextStyle(fontSize: 13, color: Colors.black54)),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: onPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF04454E),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(buttonText),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
