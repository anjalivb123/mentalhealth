import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  double moodProgress = 0.75; // 75%
  double meditationProgress = 0.60; // 60%
  double exerciseProgress = 0.45; // 45%
  double notesWritten = 0.8; // 80%

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8f9fa),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6C63FF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Your Progress",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const SizedBox(height: 10),
            buildProgressCard(
              title: "Mood Tracker",
              progress: moodProgress,
              color: Colors.teal,
              subtitle: "You're feeling better than before!",
              icon: Icons.emoji_emotions,
            ),
            const SizedBox(height: 16),
            buildProgressCard(
              title: "Meditation",
              progress: meditationProgress,
              color: Colors.blueAccent,
              subtitle: "You've meditated 60% of your weekly goal",
              icon: Icons.self_improvement,
            ),
            const SizedBox(height: 16),
            buildProgressCard(
              title: "Exercise",
              progress: exerciseProgress,
              color: Colors.deepPurpleAccent,
              subtitle: "Keep moving for a healthier mind!",
              icon: Icons.fitness_center,
            ),
            const SizedBox(height: 16),
            buildProgressCard(
              title: "Notes Written",
              progress: notesWritten,
              color: Colors.orangeAccent,
              subtitle: "You're consistent in expressing your thoughts",
              icon: Icons.note_alt,
            ),
            const SizedBox(height: 30),
            buildOverallProgressCard(),
          ],
        ),
      ),
    );
  }

  Widget buildProgressCard({
    required String title,
    required double progress,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: color.withOpacity(0.2),
                  child: Icon(icon, color: color),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF6C63FF),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            LinearPercentIndicator(
              lineHeight: 14.0,
              percent: progress,
              barRadius: const Radius.circular(8),
              backgroundColor: Colors.grey[300],
              progressColor: color,
              animation: true,
              animationDuration: 800,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: const TextStyle(color: Colors.black87, fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildOverallProgressCard() {
    double overall = (moodProgress + meditationProgress + exerciseProgress + notesWritten) / 4;
    return Card(
      color: const Color(0xffe0e7ff),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              "Overall Mental Wellness Progress",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xff04454e),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            CircularPercentIndicator(
              radius: 80.0,
              lineWidth: 10.0,
              percent: overall,
              center: Text(
                "${(overall * 100).toInt()}%",
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              progressColor: Colors.teal,
              backgroundColor: Colors.grey[300]!,
              circularStrokeCap: CircularStrokeCap.round,
              animation: true,
              animationDuration: 1200,
            ),
            const SizedBox(height: 20),
            const Text(
              "Keep up the great work! Your consistency is improving your wellness.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black87, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}