import 'package:flutter/material.dart';

class DoctorHistoryScreen extends StatelessWidget {
  const DoctorHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> history = [
      {
        'name': 'Sneha Rao',
        'status': 'Therapy Completed',
        'image': 'https://i.pravatar.cc/150?img=19'
      },
      {
        'name': 'Karan Patel',
        'status': 'Completed - Anxiety Program',
        'image': 'https://i.pravatar.cc/150?img=23'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Patient History"),
        backgroundColor: const Color.fromRGBO(210, 245, 210, 1),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: history.length,
        itemBuilder: (context, index) {
          final patient = history[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(patient['image']!),
              ),
              title: Text(patient['name']!),
              subtitle: Text(patient['status']!,
                  style: const TextStyle(color: Colors.grey)),
              trailing: const Icon(Icons.done_all, color: Colors.green),
            ),
          );
        },
      ),
    );
  }
}
