// import 'package:flutter/material.dart';


// class DoctorHomeScreen extends StatefulWidget {
//   const DoctorHomeScreen({super.key});

//   @override
//   State<DoctorHomeScreen> createState() => _DoctorHomeScreenState();
// }

// class _DoctorHomeScreenState extends State<DoctorHomeScreen> {
//   int _selectedIndex = 0;

//   // 👇 Define your different tab screens here
//   final List<Widget> _pages = [
//     const DoctorDashboardPage(), // Home Tab
//     const AppointmentsPage(), // Appointments Tab
//     const HistoryPage(), // History Tab
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color.fromRGBO(210, 245, 210, 1),
//       body: _pages[_selectedIndex],

//       // 🌿 Bottom Navigation Bar
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _selectedIndex,
//         onTap: (index) => setState(() => _selectedIndex = index),
//         backgroundColor: Colors.white,
//         selectedItemColor: Colors.green[700],
//         unselectedItemColor: Colors.grey,
//         type: BottomNavigationBarType.fixed,
//         items: const [
//           BottomNavigationBarItem(
//               icon: Icon(Icons.home_rounded), label: 'Home'),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.group_rounded), label: 'Appointments'),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.history_rounded), label: 'History'),
//         ],
//       ),
//     );
//   }
// }

// /// 🏠 Doctor Dashboard Page (Main Home)
// class DoctorDashboardPage extends StatelessWidget {
//   const DoctorDashboardPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final List<Map<String, dynamic>> progressList = [
//       {
//         'name': 'Neha Patel',
//         'progress': 0.85,
//         'sessions': 8,
//         'goal': 10,
//         'image': 'https://i.pravatar.cc/150?img=9',
//       },
//       {
//         'name': 'Amit Joshi',
//         'progress': 0.45,
//         'sessions': 4,
//         'goal': 9,
//         'image': 'https://i.pravatar.cc/150?img=12',
//       },
//     ];

//     return Scaffold(
//       backgroundColor: const Color.fromRGBO(210, 245, 210, 1),
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: const Color.fromRGBO(210, 245, 210, 1),
//         automaticallyImplyLeading: false,
//         title: Row(
//           children: [
//             // 👨‍⚕ Doctor profile icon (top-left)
//             GestureDetector(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                       builder: (context) => const DoctorProfileDashboard()),
//                 );
//               },
//               child: const CircleAvatar(
//                 radius: 22,
//                 backgroundImage: AssetImage('assets/img1.png'),
//               ),
//             ),
//             const SizedBox(width: 12),
//             const Text(
//               "Welcome, Dr. Anugveda 👨‍⚕",
//               style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
//             ),
//           ],
//         ),
//         actions: [
//           // 🔔 Notification Icon
//           Stack(
//             children: [
//               IconButton(
//                 icon: const Icon(Icons.notifications_none_rounded, size: 28),
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (_) => const NotificationScreen()),
//                   );
//                 },
//               ),
//               Positioned(
//                 right: 10,
//                 top: 10,
//                 child: Container(
//                   width: 10,
//                   height: 10,
//                   decoration: const BoxDecoration(
//                     color: Colors.red,
//                     shape: BoxShape.circle,
//                   ),
//                 ),
//               )
//             ],
//           ),
//         ],
//       ),

//       /// 🌿 Body content (Patient Progress)
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "Patient Progress Overview",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//             ),
//             const SizedBox(height: 12),
//             Expanded(
//               child: ListView.builder(
//                 itemCount: progressList.length,
//                 itemBuilder: (context, index) =>
//                     PatientProgressCard(user: progressList[index]),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// 📅 Dummy Appointments Page
// class AppointmentsPage extends StatelessWidget {
//   const AppointmentsPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Text(
//         "Appointments Page (Coming Soon)",
//         style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//       ),
//     );
//   }
// }

// /// 📜 Dummy History Page
// class HistoryPage extends StatelessWidget {
//   const HistoryPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Text(
//         "History Page (Coming Soon)",
//         style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//       ),
//     );
//   }
// }

// /// 🔔 Notification Screen (Incoming requests)
// class NotificationScreen extends StatelessWidget {
//   const NotificationScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final List<Map<String, dynamic>> requests = [
//       {
//         'name': 'Anjali Sharma',
//         'age': 22,
//         'issue': 'Anxiety & Stress',
//         'image': 'https://i.pravatar.cc/150?img=1'
//       },
//       {
//         'name': 'Rahul Verma',
//         'age': 27,
//         'issue': 'Sleep Disorder',
//         'image': 'https://i.pravatar.cc/150?img=5'
//       },
//     ];

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Incoming Requests"),
//         backgroundColor: const Color.fromRGBO(210, 245, 210, 1),
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: requests.length,
//         itemBuilder: (context, index) {
//           final user = requests[index];
//           return Card(
//             margin: const EdgeInsets.symmetric(vertical: 10),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(16),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(14.0),
//               child: Row(
//                 children: [
//                   CircleAvatar(
//                       radius: 26, backgroundImage: NetworkImage(user['image'])),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(user['name'],
//                             style: const TextStyle(
//                                 fontWeight: FontWeight.w600, fontSize: 16)),
//                         const SizedBox(height: 4),
//                         Text("Age: ${user['age']}",
//                             style: TextStyle(color: Colors.grey[600])),
//                         Text("Concern: ${user['issue']}",
//                             style: TextStyle(color: Colors.grey[700])),
//                         const SizedBox(height: 10),
//                         Row(
//                           children: [
//                             ElevatedButton.icon(
//                               onPressed: () {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   SnackBar(
//                                     content: Text(
//                                         "Accepted ${user['name']}'s request"),
//                                   ),
//                                 );
//                               },
//                               icon: const Icon(Icons.check_circle_outline),
//                               label: const Text("Accept"),
//                               style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.green[400],
//                                   foregroundColor: Colors.white),
//                             ),
//                             const SizedBox(width: 8),
//                             ElevatedButton.icon(
//                               onPressed: () {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   SnackBar(
//                                     content: Text(
//                                         "Rejected ${user['name']}'s request"),
//                                   ),
//                                 );
//                               },
//                               icon: const Icon(Icons.cancel_outlined),
//                               label: const Text("Reject"),
//                               style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.red[300],
//                                   foregroundColor: Colors.white),
//                             ),
//                           ],
//                         )
//                       ],
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// /// 👨‍⚕ Doctor Profile Dashboard
// class DoctorProfileDashboard extends StatelessWidget {
//   const DoctorProfileDashboard({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color.fromRGBO(210, 245, 210, 1),
//       appBar: AppBar(
//         title: const Text("Doctor Profile"),
//         backgroundColor: const Color.fromRGBO(210, 245, 210, 1),
//       ),
//       body: Center(
//         child: Card(
//           elevation: 4,
//           margin: const EdgeInsets.all(20),
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//           child: Padding(
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const CircleAvatar(
//                   radius: 50,
//                   backgroundImage:
//                       NetworkImage("https://i.pravatar.cc/150?img=30"),
//                 ),
//                 const SizedBox(height: 15),
//                 const Text(
//                   "Dr. Anugveda Sharma",
//                   style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87),
//                 ),
//                 const SizedBox(height: 10),
//                 _buildProfileDetail("Age", "35"),
//                 _buildProfileDetail("Qualification", "M.D. (Psychiatry)"),
//                 _buildProfileDetail("Experience", "10+ Years"),
//                 _buildProfileDetail("Patients Treated", "250+"),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildProfileDetail(String title, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(title,
//               style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w500,
//                   color: Colors.black54)),
//           Text(value,
//               style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87)),
//         ],
//       ),
//     );
//   }
// }

// /// 🧍 Patient Progress Card (you can customize)
// class PatientProgressCard extends StatelessWidget {
//   final Map<String, dynamic> user;
//   const PatientProgressCard({super.key, required this.user});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 10),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: ListTile(
//         leading: CircleAvatar(
//           backgroundImage: NetworkImage(user['image']),
//           radius: 26,
//         ),
//         title: Text(user['name'],
//             style: const TextStyle(fontWeight: FontWeight.w600)),
//         subtitle: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 6),
//             LinearProgressIndicator(
//               value: user['progress'],
//               backgroundColor: Colors.grey[300],
//               color: Colors.green[400],
//             ),
//             const SizedBox(height: 4),
//             Text(
//               "${user['sessions']} of ${user['goal']} sessions completed",
//               style: const TextStyle(fontSize: 13, color: Colors.black54),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:authentication/doctor_profile_page.dart';
import 'package:authentication/notification.dart';
import 'package:authentication/doctor_appointment.dart';
import 'package:authentication/doctor_history.dart';

class DoctorHomeScreen extends StatefulWidget {
  const DoctorHomeScreen({super.key});

  @override
  State<DoctorHomeScreen> createState() => _DoctorHomeScreenState();
}

class _DoctorHomeScreenState extends State<DoctorHomeScreen>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    // 🌟 Animation setup
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 800));

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DoctorHomeScreen()),
      );
    } else if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const DoctorAppointmentsScreen()),
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const DoctorHistoryScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> progressList = [
      {
        'name': 'Neha Patel',
        'progress': 0.85,
        'sessions': 8,
        'goal': 10,
        'image': 'https://i.pravatar.cc/150?img=9',
      },
      {
        'name': 'Amit Joshi',
        'progress': 0.45,
        'sessions': 4,
        'goal': 9,
        'image': 'https://i.pravatar.cc/150?img=12',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFD2F5D2),

      // 🌈 PROFESSIONAL GRADIENT APPBAR
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: AppBar(
          automaticallyImplyLeading: false,
          elevation: 6,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF43A047), Color(0xFF66BB6A)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          title: Row(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DoctorProfilePage()),
                  );
                },
                child: const Hero(
                  tag: 'doctorProfile',
                  child: CircleAvatar(
                    radius: 24,
                    backgroundImage: AssetImage('assets/img1.png'),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                "Dr. Anugveda's Dashboard",
                style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                    color: Colors.white),
              ),
            ],
          ),
          actions: [
            Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.notifications_none_rounded,
                      color: Colors.white, size: 28),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const NotificationScreen()),
                    );
                  },
                ),
                Positioned(
                  right: 10,
                  top: 10,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),

      // 🌿 ANIMATED BODY CONTENT
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Patient Progress Overview",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF2E7D32)),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    itemCount: progressList.length,
                    itemBuilder: (context, index) {
                      return AnimatedScale(
                        scale: 1.0,
                        duration: Duration(milliseconds: 500 + (index * 150)),
                        curve: Curves.easeOutBack,
                        child: PatientProgressCard(user: progressList[index]),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      // 🌍 BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF43A047),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today), label: 'Appointments'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        ],
      ),
    );
  }
}

/// 💚 PATIENT PROGRESS CARD WITH ELEGANT DESIGN
class PatientProgressCard extends StatelessWidget {
  final Map<String, dynamic> user;
  const PatientProgressCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      elevation: 6,
      shadowColor: Colors.green.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Hero(
              tag: user['image'],
              child: CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage(user['image']),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user['name'],
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: user['progress'],
                      color: const Color(0xFF43A047),
                      backgroundColor: Colors.grey[300],
                      minHeight: 8,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "${user['sessions']} of ${user['goal']} sessions completed",
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}