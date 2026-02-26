import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class MeditationPage extends StatefulWidget {
  const MeditationPage({super.key});

  @override
  State<MeditationPage> createState() => _MeditationPageState();
}

class _MeditationPageState extends State<MeditationPage> {
  // List of meditation videos
  final List<Map<String, String>> _meditations = [
    {
      "title": "Meditation 1",
      "url": "https://www.youtube.com/watch?v=XW-_MwKZQpk",
      "subtitle": "10 min • Relaxing"
    },
    {
      "title": "Meditation 2",
      "url": "https://www.youtube.com/watch?v=OdV6SkGZb3g",
      "subtitle": "15 min • Mindfulness"
    },
  ];

  YoutubePlayerController? _controller;

  // Play selected video
  void _playVideo(String url) {
    _controller?.pause(); // stop previous video
    _controller = YoutubePlayerController(
      initialVideoId: YoutubePlayer.convertUrlToId(url)!,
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

  Widget _buildMeditationCard(Map<String, String> meditation, int index) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF04454E),
          child: Text('${index + 1}', style: const TextStyle(color: Colors.white)),
        ),
        title: Text(
          meditation['title']!,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF04454E),
          ),
        ),
        subtitle: Text(meditation['subtitle']!),
        trailing: ElevatedButton.icon(
          onPressed: () => _playVideo(meditation['url']!),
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
        title: const Text('Meditation'),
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

            // Meditation List + fixed-size embedded player
            Expanded(
              child: ListView(
                children: [
                  ..._meditations.asMap().entries.map((entry) {
                    final index = entry.key;
                    final meditation = entry.value;
                    return _buildMeditationCard(meditation, index);
                  }).toList(),
                  const SizedBox(height: 20),

                  // Embedded YouTube player (fixed size)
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