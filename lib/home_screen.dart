// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:authentication/community_support.dart';
// import 'package:authentication/mood_tracker.dart';
// import 'package:authentication/personal_journal.dart';
// import 'package:authentication/profile.dart';
// import 'package:authentication/notification.dart';
// import 'package:authentication/emergency.dart';
// import 'package:authentication/recommendation.dart';
// import 'package:authentication/therpist_call_and_chat.dart';
// import 'package:authentication/progress.dart';
// import 'package:authentication/ai.dart';



// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
//   int _selectedIndex = 0;
//   final List<String> moods = ['😔', '🙂', '😄', '🤩', '😍', '🥳', '😎', '🤗'];
//   int selectedMood = -1;

//   late AnimationController _notificationSwingController;
//   late AnimationController _profilePulseController;
//   late AnimationController _emojiRotateController;
//   late AnimationController _slideController;

//   late Animation<double> _notificationSwingAnimation;
//   late Animation<double> _profilePulseAnimation;
//   late Animation<double> _emojiRotationAnimation;
//   late Animation<Offset> _slideAnimation;

//   @override
//   void initState() {
//     super.initState();

//     _notificationSwingController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1500),
//     )..repeat(reverse: true);

//     _notificationSwingAnimation = Tween<double>(
//       begin: -pi / 12,
//       end: pi / 12,
//     ).animate(CurvedAnimation(
//       parent: _notificationSwingController,
//       curve: Curves.easeInOutSine,
//     ));

//     _profilePulseController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1500),
//     )..repeat(reverse: true);

//     _profilePulseAnimation = Tween<double>(begin: 0.9, end: 1.1).animate(
//       CurvedAnimation(parent: _profilePulseController, curve: Curves.easeInOut),
//     );

//     _emojiRotateController = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 6),
//     )..repeat();

//     _emojiRotationAnimation = Tween<double>(
//       begin: 0.0,
//       end: 2 * pi,
//     ).animate(CurvedAnimation(
//       parent: _emojiRotateController,
//       curve: Curves.linear,
//     ));

//     _slideController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 700),
//     );

//     _slideAnimation = Tween<Offset>(
//       begin: const Offset(0, 0.3),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));

//     _slideController.forward();
//   }

//   @override
//   void dispose() {
//     _notificationSwingController.dispose();
//     _profilePulseController.dispose();
//     _emojiRotateController.dispose();
//     _slideController.dispose();
//     super.dispose();
//   }

//   Widget _rotatingEmoji(String emoji, bool isSelected) {
//     return AnimatedBuilder(
//       animation: _emojiRotationAnimation,
//       builder: (context, child) {
//         double rotation = _emojiRotationAnimation.value;
//         return Transform.rotate(
//           angle: rotation,
//           child: AnimatedScale(
//             duration: const Duration(milliseconds: 400),
//             scale: isSelected ? 1.4 : 1.0,
//             child: child,
//           ),
//         );
//       },
//       child: Text(
//         emoji,
//         style: const TextStyle(fontSize: 30),
//       ),
//     );
//   }

//   Widget _buildMoodSelector() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'How do you feel today?',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 18,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 12),
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               children: List.generate(moods.length, (i) {
//                 final mood = moods[i];
//                 final isSelected = i == selectedMood;
//                 return GestureDetector(
//                   onTap: () => setState(() => selectedMood = i),
//                   child: AnimatedContainer(
//                     duration: const Duration(milliseconds: 300),
//                     curve: Curves.easeInOut,
//                     margin: const EdgeInsets.symmetric(horizontal: 8),
//                     padding: const EdgeInsets.all(10),
//                     decoration: BoxDecoration(
//                       color: isSelected ? Colors.white : const Color(0x22FFFFFF),
//                       borderRadius: BorderRadius.circular(14),
//                       boxShadow: isSelected
//                           ? [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.15),
//                                 blurRadius: 6,
//                                 offset: const Offset(0, 3),
//                               ),
//                             ]
//                           : null,
//                     ),
//                     width: 75,
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         _rotatingEmoji(mood, isSelected),
//                         const SizedBox(height: 6),
//                         Text(
//                           i == 0
//                               ? 'Sad'
//                               : i == 1
//                                   ? 'Fine'
//                                   : i == 2
//                                       ? 'Good'
//                                       : i == 3
//                                           ? 'Happy'
//                                           : i == 4
//                                               ? 'Love'
//                                               : i == 5
//                                                   ? 'Party'
//                                                   : i == 6
//                                                       ? 'Cool'
//                                                       : 'Hug',
//                           style: TextStyle(
//                             color: isSelected ? Colors.black87 : Colors.white70,
//                             fontSize: 12,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               }),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Updated _glassCard with white background
//   Widget _glassCard({
//     required IconData icon,
//     required Color iconColor,
//     required String title,
//     required String subtitle,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.symmetric(vertical: 10),
//         decoration: BoxDecoration(
//           color: Colors.white, // Changed to solid white
//           borderRadius: BorderRadius.circular(20),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.1),
//               blurRadius: 8,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: ListTile(
//           contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           leading: CircleAvatar(
//             backgroundColor: iconColor,
//             child: Icon(icon, color: Colors.white),
//           ),
//           title: Text(title,
//               style: const TextStyle(
//                   fontWeight: FontWeight.bold, color: Colors.black87)),
//           subtitle: Text(subtitle, style: const TextStyle(color: Colors.black54)),
//           trailing: const Icon(Icons.arrow_forward_ios, color: Colors.black54, size: 16),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color.fromARGB(255, 230, 214, 243),
//       body: SafeArea(
//         child: Column(
//           children: [
//             // 🔹 Top Header
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(18),
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [Color.fromARGB(255, 251, 109, 230), Color.fromRGBO(151, 96, 244, 1)],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (_) => const ViewProfilePage()),
//                           );
//                         },
//                         child: Row(
//                           children: [
//                             ScaleTransition(
//                               scale: _profilePulseAnimation,
//                               child: const CircleAvatar(
//                                 radius: 24,
//                                 backgroundColor: Colors.white,
//                                 backgroundImage: AssetImage('assets/logo.png'),
//                               ),
//                             ),
//                             const SizedBox(width: 12),
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: const [
//                                 Text(
//                                   "Welcome Back, Nandini",
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 20,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 SizedBox(height: 4),
//                                 Text(
//                                   "Stay positive & strong 💪",
//                                   style: TextStyle(
//                                       color: Colors.white70, fontSize: 13),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (_) => const NotificationScreen()),
//                           );
//                         },
//                         child: AnimatedBuilder(
//                           animation: _notificationSwingAnimation,
//                           builder: (context, child) {
//                             return Transform.rotate(
//                               angle: _notificationSwingAnimation.value,
//                               alignment: Alignment.topCenter,
//                               child: child,
//                             );
//                           },
//                           child: Container(
//                             padding: const EdgeInsets.all(10),
//                             decoration: BoxDecoration(
//                               color: Colors.white.withOpacity(0.15),
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             child: const Icon(
//                               Icons.notifications_active,
//                               color: Colors.white,
//                               size: 26,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 20),
//                   _buildMoodSelector(),
//                 ],
//               ),
//             ),
//             // 🔹 Glass Cards
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
//                 child: ListView(
//                   children: [
//                     _glassCard(
//                       icon: Icons.favorite,
//                       iconColor: Colors.orange.shade400,
//                       title: 'Community Support',
//                       subtitle: 'Add Experience, Like, Comment',
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => CommunityPage(),
//                           ),
//                         );
//                       },
//                     ),
//                     _glassCard(
//                       icon: Icons.chat_bubble,
//                       iconColor: Colors.blue.shade400,
//                       title: 'Talk with Me',
//                       subtitle:
//                           'I am here whenever you\'re ready to share',
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => AiPage(),
//                           ),
//                         );
//                       },
//                     ),
//                     _glassCard(
//                       icon: Icons.note,
//                       iconColor: Colors.pink.shade400,
//                       title: 'Personal Journal',
//                       subtitle:
//                           'Write down your thoughts or moments that matter',
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => NotesScreen(),
//                           ),
//                         );
//                       },
//                     ),
//                     _glassCard(
//                       icon: Icons.mood,
//                       iconColor: Colors.green.shade400,
//                       title: 'Mood Tracker',
//                       subtitle:
//                           'Track your daily emotions and wellbeing',
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => MoodSelectionScreen(),
//                           ),
//                         );
//                       },
//                     ),
//                     const SizedBox(height: 30),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//       // 🔹 Bottom Navigation
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _selectedIndex,
//         onTap: (i) {
//           setState(() => _selectedIndex = i);

//           if (i == 1) {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                   builder: (_) => const RecommendationPage()),
//             );
//           } 
//           else if (i == 2) {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                   builder: (_) => const ProgressPage(),
//               ),
//             );
//           }
//           else if (i == 3) {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                   builder: (_) => const TherapistPage() ,
//               ),
//             );
//           }
//           else if (i == 4) {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                   builder: (_) => const EmergencyScreen(),
//               ),
//             );
//           }
//         },
//         selectedItemColor: const Color(0xFF0578D6),
//         unselectedItemColor: Colors.grey,
//         showSelectedLabels: false,
//         showUnselectedLabels: false,
//         type: BottomNavigationBarType.fixed,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.lightbulb), label: 'Recommendations'),
//           BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'Progress'),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.health_and_safety), label: 'Therapist'),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.emergency), label: 'Emergency'),
//         ],
//       ),
//     );
//   }
// }
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:authentication/community_support.dart';
import 'package:authentication/mood_tracker.dart';
import 'package:authentication/personal_journal.dart';
import 'package:authentication/profile.dart';
import 'package:authentication/notification.dart';
import 'package:authentication/emergency.dart';
import 'package:authentication/recommendation.dart';
import 'package:authentication/therpist_call_and_chat.dart';
import 'package:authentication/progress.dart';
import 'package:authentication/ai.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int _selectedIndex = 0;
  final List<String> moods = ['😔', '🙂', '😄', '🤩', '😍', '🥳', '😎', '🤗'];
  int selectedMood = -1;

  late AnimationController _notificationSwingController;
  late AnimationController _profilePulseController;
  late AnimationController _emojiRotateController;
  late AnimationController _slideController;
  late AnimationController _fadeController;
  late AnimationController _cardStaggerController;

  late Animation<double> _notificationSwingAnimation;
  late Animation<double> _profilePulseAnimation;
  late Animation<double> _emojiRotationAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _cardStaggerAnimation;

  // Professional color palette for mental health app
  final Color _primaryColor = const Color(0xFF6C63FF);
  final Color _secondaryColor = const Color(0xFF4A90E2);
  final Color _accentColor = const Color(0xFF36D1DC);
  final Color _backgroundColor = const Color(0xFFF8FAFC);
  final Color _surfaceColor = const Color(0xFFFFFFFF);
  final Color _textPrimary = const Color(0xFF2D3748);
  final Color _textSecondary = const Color(0xFF718096);

  @override
  void initState() {
    super.initState();

    _notificationSwingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _notificationSwingAnimation = Tween<double>(
      begin: -pi / 16,
      end: pi / 16,
    ).animate(CurvedAnimation(
      parent: _notificationSwingController,
      curve: Curves.easeInOutSine,
    ));

    _profilePulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _profilePulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _profilePulseController, curve: Curves.easeInOut),
    );

    _emojiRotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    _emojiRotationAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * pi,
    ).animate(CurvedAnimation(
      parent: _emojiRotateController,
      curve: Curves.linear,
    ));

    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeIn));

    _cardStaggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _cardStaggerAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _cardStaggerController,
      curve: Curves.easeInOutQuart,
    ));

    // Start animations in sequence
    _slideController.forward();
    _fadeController.forward();
    Future.delayed(const Duration(milliseconds: 300), () {
      _cardStaggerController.forward();
    });
  }

  @override
  void dispose() {
    _notificationSwingController.dispose();
    _profilePulseController.dispose();
    _emojiRotateController.dispose();
    _slideController.dispose();
    _fadeController.dispose();
    _cardStaggerController.dispose();
    super.dispose();
  }

  Widget _buildAnimatedEmoji(String emoji, bool isSelected, int index) {
    return AnimatedBuilder(
      animation: _emojiRotationAnimation,
      builder: (context, child) {
        double rotation = isSelected ? _emojiRotationAnimation.value : 0;
        return Transform.rotate(
          angle: rotation,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            curve: Curves.elasticOut,
            transform: Matrix4.identity()..scale(isSelected ? 1.3 : 1.0),
            child: Text(
              emoji,
              style: TextStyle(
                fontSize: isSelected ? 32 : 28,
                shadows: isSelected ? [
                  BoxShadow(
                    color: _primaryColor.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  )
                ] : null,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMoodSelector() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'How are you feeling today?',
                style: TextStyle(
                  color: _surfaceColor,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(moods.length, (i) {
                    final mood = moods[i];
                    final isSelected = i == selectedMood;
                    return GestureDetector(
                      onTap: () => setState(() => selectedMood = i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOutBack,
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isSelected ? _surfaceColor : _surfaceColor.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                          border: isSelected ? Border.all(
                            color: _accentColor,
                            width: 2,
                          ) : null,
                          boxShadow: isSelected ? [
                            BoxShadow(
                              color: _accentColor.withOpacity(0.3),
                              blurRadius: 15,
                              offset: const Offset(0, 6),
                            ),
                          ] : [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        width: 85,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildAnimatedEmoji(mood, isSelected, i),
                            const SizedBox(height: 8),
                            Text(
                              _getMoodLabel(i),
                              style: TextStyle(
                                color: isSelected ? _textPrimary : _surfaceColor.withOpacity(0.9),
                                fontSize: 12,
                                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getMoodLabel(int index) {
    switch (index) {
      case 0: return 'Sad';
      case 1: return 'Fine';
      case 2: return 'Good';
      case 3: return 'Happy';
      case 4: return 'Love';
      case 5: return 'Party';
      case 6: return 'Cool';
      case 7: return 'Hug';
      default: return '';
    }
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required int index,
  }) {
    final double delay = index * 0.15;
    final double animationValue = max(0.0, _cardStaggerAnimation.value - delay);

    return AnimatedBuilder(
      animation: _cardStaggerController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, (1 - animationValue) * 50),
          child: Opacity(
            opacity: animationValue,
            child: Transform.scale(
              scale: 0.95 + (animationValue * 0.05),
              child: child,
            ),
          ),
        );
      },
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: _surfaceColor,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: onTap,
              splashColor: iconColor.withOpacity(0.1),
              highlightColor: iconColor.withOpacity(0.05),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            iconColor.withOpacity(0.9),
                            iconColor.withOpacity(0.7),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: iconColor.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        icon,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              color: _textPrimary,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            subtitle,
                            style: TextStyle(
                              color: _textSecondary,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: _backgroundColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: _primaryColor,
                        size: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ViewProfilePage()),
                );
              },
              child: Row(
                children: [
                  ScaleTransition(
                    scale: _profilePulseAnimation,
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [_primaryColor, _secondaryColor],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _primaryColor.withOpacity(0.3),
                            blurRadius: 15,
                            offset: const Offset(0, 4),
                          ),
                        ],
                        border: Border.all(
                          color: _surfaceColor,
                          width: 3,
                        ),
                      ),
                      child: const CircleAvatar(
                        backgroundColor: Colors.transparent,
                        backgroundImage: AssetImage('assets/logo.png'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Welcome Back, Nandini",
                        style: TextStyle(
                          color: _surfaceColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Your mental health matters 💫",
                        style: TextStyle(
                          color: _surfaceColor.withOpacity(0.9),
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const NotificationScreen()),
                );
              },
              child: AnimatedBuilder(
                animation: _notificationSwingAnimation,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: _notificationSwingAnimation.value,
                    alignment: Alignment.center,
                    child: child,
                  );
                },
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: _surfaceColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: _surfaceColor.withOpacity(0.3),
                    ),
                  ),
                  child: Icon(
                    Icons.notifications_active_rounded,
                    color: _surfaceColor,
                    size: 24,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // 🔹 Enhanced Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [_primaryColor, _secondaryColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  stops: const [0.0, 0.8],
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
                boxShadow: [
                  BoxShadow(
                    color: _primaryColor.withOpacity(0.4),
                    blurRadius: 25,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildWelcomeSection(),
                  const SizedBox(height: 24),
                  _buildMoodSelector(),
                ],
              ),
            ),

            // 🔹 Features Grid Section
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _buildFeatureCard(
                      icon: Icons.people_alt_rounded,
                      iconColor: const Color(0xFF6C63FF),
                      title: 'Community Support',
                      subtitle: 'Connect with others, share experiences and find support',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CommunityPage())),
                      index: 0,
                    ),
                    _buildFeatureCard(
                      icon: Icons.chat_bubble_outline_rounded,
                      iconColor: const Color(0xFF4A90E2),
                      title: 'Talk with Me',
                      subtitle: 'I\'m here to listen whenever you need someone to talk to',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AiPage())),
                      index: 1,
                    ),
                    _buildFeatureCard(
                      icon: Icons.book_rounded,
                      iconColor: const Color(0xFF36D1DC),
                      title: 'Personal Journal',
                      subtitle: 'Write down your thoughts and reflect on your journey',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => NotesScreen())),
                      index: 2,
                    ),
                    _buildFeatureCard(
                      icon: Icons.psychology_rounded,
                      iconColor: const Color(0xFF8A4FFF),
                      title: 'Mood Tracker',
                      subtitle: 'Track your emotions and understand your patterns',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MoodSelectionScreen())),
                      index: 3,
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // 🔹 Enhanced Bottom Navigation
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: _surfaceColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: (i) {
              setState(() => _selectedIndex = i);
              if (i == 1) {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const RecommendationPage()));
              } else if (i == 2) {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const ProgressPage()));
              } else if (i == 3) {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const TherapistPage()));
              } else if (i == 4) {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const EmergencyScreen()));
              }
            },
            backgroundColor: _surfaceColor,
            selectedItemColor: _primaryColor,
            unselectedItemColor: _textSecondary,
            selectedLabelStyle: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: _primaryColor,
            ),
            unselectedLabelStyle: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: _textSecondary,
            ),
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            items: [
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: _selectedIndex == 0 ? _primaryColor.withOpacity(0.1) : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.home_rounded, size: 24),
                ),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: _selectedIndex == 1 ? _primaryColor.withOpacity(0.1) : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.lightbulb_outline_rounded, size: 24),
                ),
                label: 'Tips',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: _selectedIndex == 2 ? _primaryColor.withOpacity(0.1) : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.insights_rounded, size: 24),
                ),
                label: 'Progress',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: _selectedIndex == 3 ? _primaryColor.withOpacity(0.1) : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.health_and_safety_rounded, size: 24),
                ),
                label: 'Therapist',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: _selectedIndex == 4 ? _primaryColor.withOpacity(0.1) : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.emergency_rounded, size: 24),
                ),
                label: 'Emergency',
              ),
            ],
          ),
        ),
      ),
    );
  }
}