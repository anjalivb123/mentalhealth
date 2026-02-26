import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ---------------- Mood Model ----------------
class Mood {
  String name;
  String emoji;
  double intensity; // 0.0 - 1.0
  DateTime date;

  Mood({
    required this.name,
    required this.emoji,
    required this.intensity,
    required this.date,
  });
}

// ---------------- Main App ----------------
void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MoodSelectionScreen(),
  ));
}

// ---------------- Mood Selection Screen ----------------
class MoodSelectionScreen extends StatefulWidget {
  const MoodSelectionScreen({super.key});

  @override
  State<MoodSelectionScreen> createState() => _MoodSelectionScreenState();
}

class _MoodSelectionScreenState extends State<MoodSelectionScreen> {
  List<Mood> moods = []; // store daily moods

  final List<Map<String, String>> moodList = const [
    {"name": "Happy", "emoji": "😊"},
    {"name": "Sad", "emoji": "😢"},
    {"name": "Excited", "emoji": "😃"},
    {"name": "Angry", "emoji": "😡"},
    {"name": "Calm", "emoji": "😌"},
    {"name": "Stressed", "emoji": "😰"},
    {"name": "Confident", "emoji": "😎"},
    {"name": "Tired", "emoji": "😴"},
  ];

  @override
  void initState() {
    super.initState();
    _loadMoods(); // load saved moods on startup
  }

  // ---------- Load moods from SharedPreferences ----------
  Future<void> _loadMoods() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? moodStrings = prefs.getStringList('mood_history');

    if (moodStrings != null) {
      setState(() {
        moods = moodStrings.map((moodJson) {
          final data = json.decode(moodJson);
          return Mood(
            name: data['name'],
            emoji: data['emoji'],
            intensity: data['intensity'],
            date: DateTime.parse(data['date']),
          );
        }).toList();
      });
    }
  }

  // ---------- Save moods to SharedPreferences ----------
  Future<void> _saveMoods() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> moodStrings = moods.map((mood) {
      return json.encode({
        'name': mood.name,
        'emoji': mood.emoji,
        'intensity': mood.intensity,
        'date': mood.date.toIso8601String(),
      });
    }).toList();

    await prefs.setStringList('mood_history', moodStrings);
  }

  // ---------- Add new mood ----------
  void _addMood(Mood mood) {
    setState(() {
      moods.add(mood);
    });
    _saveMoods();
  }

  // ---------- Clear all saved moods ----------
  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('mood_history');
    setState(() {
      moods.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("How are you feeling?"),
        backgroundColor: const Color.fromRGBO(255, 178, 233, 219),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: moodList.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemBuilder: (context, index) {
          final mood = moodList[index];
          return GestureDetector(
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => IntensityScreen(
                    moodName: mood["name"]!,
                    emoji: mood["emoji"]!,
                  ),
                ),
              );

              if (result != null && result is double) {
                _addMood(Mood(
                  name: mood["name"]!,
                  emoji: mood["emoji"]!,
                  intensity: result,
                  date: DateTime.now(),
                ));
              }
            },
            child: Container(
              decoration: BoxDecoration(
                color: const Color.fromRGBO(255, 178, 233, 219),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 159, 165, 237).withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(2, 2),
                  ),
                ],
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(mood["emoji"]!, style: const TextStyle(fontSize: 36)),
                    const SizedBox(height: 8),
                    Text(
                      mood["name"]!,
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromRGBO(255, 178, 233, 219),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => MoodHistoryScreen(
                moods: moods,
                onClear: _clearHistory,
              ),
            ),
          );
        },
        child: const Icon(Icons.history),
      ),
    );
  }
}

// ---------------- Intensity Screen ----------------
class IntensityScreen extends StatefulWidget {
  final String moodName;
  final String emoji;

  const IntensityScreen({
    super.key,
    required this.moodName,
    required this.emoji,
  });

  @override
  State<IntensityScreen> createState() => _IntensityScreenState();
}

class _IntensityScreenState extends State<IntensityScreen> {
  double intensity = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mood Intensity"),
        backgroundColor: const Color.fromRGBO(255, 178, 233, 219),
      ),
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(widget.emoji, style: const TextStyle(fontSize: 80)),
            const SizedBox(height: 16),
            Text(
              "I’m feeling ${widget.moodName}",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            Slider(
              value: intensity,
              min: 0,
              max: 1,
              divisions: 4,
              label: "${(intensity * 100).toInt()}%",
              onChanged: (value) {
                setState(() {
                  intensity = value;
                });
              },
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromRGBO(255, 178, 233, 219),
                padding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 40),
              ),
              onPressed: () {
                Navigator.pop(context, intensity);
              },
              child: const Text("Save Mood"),
            )
          ],
        ),
      ),
    );
  }
}

// ---------------- Mood History Screen ----------------
class MoodHistoryScreen extends StatelessWidget {
  final List<Mood> moods;
  final Future<void> Function() onClear; // <-- fixed async callback

  const MoodHistoryScreen({
    super.key,
    required this.moods,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mood History"),
        backgroundColor: const Color.fromRGBO(255, 178, 233, 219),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              await onClear();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Mood history cleared")),
              );
              Navigator.pop(context);
            },
          )
        ],
      ),
      body: moods.isEmpty
          ? const Center(
              child: Text(
                "No mood history yet!",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: moods.length,
              itemBuilder: (context, index) {
                final mood = moods[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading:
                        Text(mood.emoji, style: const TextStyle(fontSize: 32)),
                    title: Text(mood.name),
                    subtitle: Text(DateFormat.yMMMEd().format(mood.date)),
                    trailing: Text("${(mood.intensity * 100).toInt()}%"),
                  ),
                );
              },
            ),
    );
  }
}
