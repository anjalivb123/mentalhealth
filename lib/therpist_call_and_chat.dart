import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TherapistPage extends StatelessWidget {
  const TherapistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Therapists"),
        backgroundColor: const Color(0xFF6C63FF),
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: const [
          TherapistCard(
            name: "Anjali",
            qualification: "MBBS",
            patientsTreated: 20,
            imageUrl: "https://example.com/image1.jpg",
          ),
          TherapistCard(
            name: "Rahul",
            qualification: "MD Psychology",
            patientsTreated: 35,
            imageUrl: "https://example.com/image2.jpg",
          ),
        ],
      ),
    );
  }
}

class TherapistCard extends StatelessWidget {
  final String name;
  final String qualification;
  final int patientsTreated;
  final String imageUrl;

  const TherapistCard({
    super.key,
    required this.name,
    required this.qualification,
    required this.patientsTreated,
    required this.imageUrl,
  });

  Future<void> _bookAppointment(BuildContext context) async {
    try {
      // Firestore मध्ये appointment data जतन करा
      await FirebaseFirestore.instance.collection('appointments').add({
        'therapistName': name,
        'qualification': qualification,
        'patientsTreated': patientsTreated,
        'timestamp': FieldValue.serverTimestamp(),
      });

      // Success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Appointment booked successfully with $name!'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      // Error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error booking appointment: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(imageUrl),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        qualification,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Patients Treated: $patientsTreated',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // Call functionality
                  },
                  icon: const Icon(Icons.call),
                  label: const Text("Call"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: () => _bookAppointment(context),
                  icon: const Icon(Icons.chat),
                  label: const Text("Book Appointment"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purpleAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
