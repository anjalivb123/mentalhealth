import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class AffirmationPage extends StatefulWidget {
  const AffirmationPage({super.key});

  @override
  State<AffirmationPage> createState() => _AffirmationPageState();
}

class _AffirmationPageState extends State<AffirmationPage> {
  // List of affirmations with YouTube video IDs
  final List<Map<String, String>> _affirmations = [
    {"title": "Affirmation 1", "videoId": "inpok4MKVLM"},
    {"title": "Affirmation 2", "videoId": "cS9XnNI3kHk"},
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

  Widget _buildAffirmationCard(Map<String, String> affirmation, int index) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF04454E),
          child: Text('${index + 1}', style: const TextStyle(color: Colors.white)),
        ),
        title: Text(
          affirmation['title']!,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF04454E),
          ),
        ),
        trailing: ElevatedButton.icon(
          onPressed: () => _playVideo(affirmation['videoId']!),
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
      backgroundColor: const Color(0xFFE9F5E1),
      appBar: AppBar(
        title: const Text('Affirmations'),
        backgroundColor: const Color(0xFF04454E),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Custom Back button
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

            // Affirmation list + embedded player
            Expanded(
              child: ListView(
                children: [
                  ..._affirmations.asMap().entries.map((entry) {
                    final index = entry.key;
                    final affirmation = entry.value;
                    return _buildAffirmationCard(affirmation, index);
                  }).toList(),
                  const SizedBox(height: 20),

                  // Embedded YouTube player (fixed height)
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
