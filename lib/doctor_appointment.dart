// import 'package:authentication/doctor_homescreen.dart';
// import 'package:authentication/doctor_appointment.dart';
// import 'package:authentication/doctor_see_progress.dart'show PatientProgressCard;
// import 'package:flutter/material.dart';
// //import 'package:doctorhomepage/doctor_see_progress.dart';

// class DoctorAppointmentsScreen extends StatelessWidget {
//   const DoctorAppointmentsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final List<Map<String, dynamic>> patients = [
//       {
//         'name': 'Riya Sharma',
//         'progress': 0.7,
//         'sessions': 7,
//         'goal': 10,
//         'image': 'https://i.pravatar.cc/150?img=13',
//       },
//       {
//         'name': 'Aarav Mehta',
//         'progress': 0.4,
//         'sessions': 4,
//         'goal': 10,
//         'image': 'https://i.pravatar.cc/150?img=15',
//       },
//     ];

//     return Scaffold(
//       appBar: AppBar(
        
      
//            title: const Text("Current Appointments"),
//         backgroundColor: const Color.fromRGBO(210, 245, 210, 1),
       
       

//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: patients.length,
//         itemBuilder: (context, index) =>
//             PatientProgressCard(user: patients[index]),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class DoctorAppointmentsScreen extends StatelessWidget {
  const DoctorAppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 💾 Example accepted appointments (can later come from Firestore)
    final List<Map<String, dynamic>> acceptedAppointments = [
      {
        'name': 'Anjali Sharma',
        'age': 22,
        'issue': 'Anxiety & Stress',
        'date': '12 Oct 2025',
        'time': '5:30 PM',
        'mode': 'Online',
        'image': 'https://i.pravatar.cc/150?img=1',
      },
      {
        'name': 'Rahul Verma',
        'age': 27,
        'issue': 'Sleep Disorder',
        'date': '14 Oct 2025',
        'time': '3:00 PM',
        'mode': 'In-Person',
        'image': 'https://i.pravatar.cc/150?img=5',
      },
    ];

    return Scaffold(
      backgroundColor: const Color.fromRGBO(210, 245, 210, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(210, 245, 210, 1),
        elevation: 0,
        title: const Text(
          "Your Appointments 🗓",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: acceptedAppointments.isEmpty
          ? const Center(
              child: Text(
                "No confirmed appointments yet 😶",
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: acceptedAppointments.length,
              separatorBuilder: (context, index) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final appt = acceptedAppointments[index];
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(appt['image']),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(appt['name'],
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 17,
                                    color: Colors.black87)),
                            Text("Age: ${appt['age']} yrs",
                                style: const TextStyle(
                                    color: Colors.black54, fontSize: 13)),
                            Text("Issue: ${appt['issue']}",
                                style: const TextStyle(
                                    color: Colors.black54, fontSize: 13)),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(Icons.calendar_today,
                                    size: 16, color: Colors.green),
                                const SizedBox(width: 4),
                                Text(appt['date'],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w500)),
                                const SizedBox(width: 12),
                                const Icon(Icons.access_time,
                                    size: 16, color: Colors.green),
                                const SizedBox(width: 4),
                                Text(appt['time'],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w500)),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.video_call,
                                    size: 16, color: Colors.blue),
                                const SizedBox(width: 4),
                                Text(appt['mode'],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: Colors.blue)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.chat_bubble_outline_rounded,
                            color: Colors.green),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                  'Chat with ${appt['name']} will be available soon!'),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}