import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  // Sample notification data
  final List<Map<String, String>> notifications = const [
    {
      "title": "Appointment Reminder",
      "message": "Your session with Dr. Aarohi Sharma is tomorrow at 10:00 AM.",
      "time": "2 hours ago",
    },
    {
      "title": "New Tip for You",
      "message": "Remember to practice deep breathing for 5 minutes today.",
      "time": "1 day ago",
    },
    {
      "title": "Mood Check",
      "message": "How are you feeling today? Don't forget to log your mood.",
      "time": "2 days ago",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        itemCount: notifications.length,
        padding: const EdgeInsets.all(12),
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 3,
            child: ListTile(
              leading: const Icon(Icons.notifications, color: Colors.teal),
              title: Text(
                notification["title"]!,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(notification["message"]!),
                  const SizedBox(height: 4),
                  Text(
                    notification["time"]!,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              isThreeLine: true,
              onTap: () {
                // Optional: Navigate to related screen
              },
            ),
          );
        },
      ),
    );
  }
}