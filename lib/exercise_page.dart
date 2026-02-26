import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class ExercisePage extends StatefulWidget {
  const ExercisePage({super.key});

  @override
  State<ExercisePage> createState() => _ExercisePageState();
}

class _ExercisePageState extends State<ExercisePage> {
  // List of exercises with YouTube video IDs
  final List<Map<String, String>> _exercises = [
    {
      "title": "Morning Yoga Flow",
      "videoId": "C_MFrCwVD34",
      "subtitle": "20 min • Beginner friendly"
    },
    {
      "title": "Full Body Stretch",
      "videoId": "4pKly2JojMw",
      "subtitle": "15 min • Gentle"
    },
  ];

  YoutubePlayerController? _controller;

  // Play selected video
  void _playVideo(String videoId) {
    _controller?.pause(); // stop previous video
    _controller = YoutubePlayerController(
      initialVideoId: videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
      ),
    );
    setState(() {}); // rebuild to show the player
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Widget _buildExerciseCard(Map<String, String> exercise, int index) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF04454E),
          child: Text('${index + 1}', style: const TextStyle(color: Colors.white)),
        ),
        title: Text(
          exercise['title']!,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF04454E),
          ),
        ),
        subtitle: Text(exercise['subtitle']!),
        trailing: ElevatedButton.icon(
          onPressed: () => _playVideo(exercise['videoId']!),
          icon: const Icon(Icons.play_arrow, color: Colors.white),
          label: const Text('Play', style: TextStyle(color: Colors.white)),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF04454E),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE9F5E1), // Updated background color
      appBar: AppBar(
        title: const Text('Exercise'),
        backgroundColor: const Color(0xFF04454E),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // ✅ Custom Back button
            Align(
              alignment: Alignment.centerLeft,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                label: const Text('Back', style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF04454E),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ✅ Exercise List + embedded player
            Expanded(
              child: ListView(
                children: [
                  ..._exercises.asMap().entries.map((entry) {
                    final index = entry.key;
                    final exercise = entry.value;
                    return _buildExerciseCard(exercise, index);
                  }).toList(),
                  const SizedBox(height: 20),

                  // Embedded YouTube player
                  if (_controller != null)
                    SizedBox(
                      height: 230,
                      child: YoutubePlayer(
                        controller: _controller!,
                        showVideoProgressIndicator: true,
                        progressIndicatorColor: Colors.blueAccent,
                      ),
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
