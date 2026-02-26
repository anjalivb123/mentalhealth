import 'package:flutter/material.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8f9fa),

      // ✅ AppBar with back arrow
      appBar: AppBar(
        backgroundColor: const Color(0xff04454e),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "About Us",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Shashi Sir Section
            buildMentorSection(
              context,
              "Shashi Sir",
              "The Founder of Core2web. Shashi Sir has been an exceptional teacher throughout our journey. "
              "His guidance has consistently helped us grasp even the most difficult coding topics "
              "in a simple and easy-to-understand manner, enabling us to apply these concepts effectively in our projects.",
              "assets/shashi_sir.jpg",
            ),
            const SizedBox(height: 24),

            // Gratitude Title
            const Text(
              "Our Gratitude",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xff04454e),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),

            // Teachers Section
            Wrap(
              spacing: 16,
              runSpacing: 16,
              alignment: WrapAlignment.center,
              children: [
                buildTeacherCard(
                  context,
                  "Thank You, Akshay Sir",
                  "Sir has taught us how to build the logic and the UI required for our project. "
                  "He explained each concept clearly, which made it easy for us to understand and implement.",
                ),
                buildTeacherCard(
                  context,
                  "Thank You, Prajwal Sir",
                  "Pramod Sir taught us about Firebase integration and backend development, "
                  "which greatly helped us in building the backend of our project.",
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Dhanshri Ma'am Section
            buildMentorSectionNoImage(
              context,
              "Thank You, Punam",
              "We are deeply grateful to our mentor Punam for her continuous guidance and support "
              "throughout our entire project journey.",
            ),
            const SizedBox(height: 24),

            // Project Section
            buildProjectSection(context),
            const SizedBox(height: 24),

            // Team Section
            buildTeamSection(context),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ================= Helper Widgets (unchanged) =================

  Widget buildMentorSection(
      BuildContext context, String name, String description, String imagePath) {
    final double width = MediaQuery.of(context).size.width * 0.9;
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: width,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset(imagePath, width: 120, height: 120, fit: BoxFit.cover),
            const SizedBox(height: 10),
            Text(
              name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xff04454e),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMentorSectionNoImage(
      BuildContext context, String name, String description) {
    final double width = MediaQuery.of(context).size.width * 0.9;
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: width,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xff04454e),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTeacherCard(
      BuildContext context, String name, String description) {
    final double width = MediaQuery.of(context).size.width < 400
        ? MediaQuery.of(context).size.width * 0.8
        : 180;
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: width,
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              name,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff04454e)),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(fontSize: 12, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildProjectSection(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.9;
    List<String> projectLines = [
      "We have developed a comprehensive mental health platform designed to support individuals on their wellness journey and provide essential mental health resources.",
      "Our application features an intuitive notes section for personal reflection, a post data section for sharing experiences and insights with the community.",
      "The platform includes an intelligent recommendation system that provides personalized mental health resources and suggestions based on user needs and preferences.",
      "Through this project, we aim to create a safe, supportive digital space where users can track their mental health progress and connect with helpful resources."
    ];

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: const Color(0xffe0e7ff),
      child: Container(
        width: width,
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Our Project",
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff04454e)),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Column(
              children: projectLines
                  .map((line) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          line,
                          style: const TextStyle(
                              fontSize: 14, color: Colors.black87),
                          textAlign: TextAlign.center,
                        ),
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTeamSection(BuildContext context) {
    List<Map<String, String>> members = [
      {"name": "Riya Metkar", "role": "Leader", "dept": "Computer Department", "year": "4th Year"},
      {"name": "Mayuri Jadhav", "role": "Team Member", "dept": "Computer Department", "year": "4th Year"},
      {"name": "Anjali Bhatade", "role": "Team Member", "dept": "Computer Department", "year": "4th Year"},
      {"name": "Nandini Doke", "role": "Team Member", "dept": "Computer Department", "year": "4th Year"},
    ];

    return Column(
      children: [
        const Text(
          "Our Team",
          style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xff04454e)),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: WrapAlignment.center,
          children: members.map((member) {
            final double cardWidth = MediaQuery.of(context).size.width < 200
                ? MediaQuery.of(context).size.width * 0.45
                : 160;

            return Card(
              elevation: 3,
              shape:
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Container(
                width: cardWidth,
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(member["name"]!,
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff04454e)),
                        textAlign: TextAlign.center),
                    Text(member["role"]!,
                        style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff04454e)),
                        textAlign: TextAlign.center),
                    Text(member["dept"]!,
                        style: const TextStyle(
                            fontSize: 10, color: Colors.black87),
                        textAlign: TextAlign.center),
                    Text(member["year"]!,
                        style: const TextStyle(
                            fontSize: 10, color: Colors.black87),
                        textAlign: TextAlign.center),
                  ],
                ),
              ),
            );
          }).toList(),
        )
      ],
    );
  }
}