import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:authentication/notes.dart'; // your writing screen

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<Map<String, dynamic>> notes = [];
  String searchQuery = '';
  DateTime? selectedDate;
  bool isLoading = true; // 👈 added flag

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString('myNotes');

    await Future.delayed(const Duration(milliseconds: 500)); // छोटासा delay

    if (data != null) {
      setState(() {
        notes = List<Map<String, dynamic>>.from(jsonDecode(data));
        isLoading = false;
      });
    } else {
      notes = [
        {
          'title': 'Morning Routine',
          'content': 'Wake up early, exercise, and meditate for 20 minutes.',
          'date': 'Oct 9, 2025',
          'emoji': '🌞',
        },
        {
          'title': 'Meeting Notes',
          'content': 'Discussed project roadmap and next sprint tasks.',
          'date': 'Oct 8, 2025',
          'emoji': '💼',
        },
        {
          'title': 'Happy Thoughts',
          'content': 'Enjoyed a walk in the park and had coffee with a friend.',
          'date': 'Oct 7, 2025',
          'emoji': '😊',
        },
      ];
      await _saveNotes();
      setState(() => isLoading = false);
    }
  }

  Future<void> _saveNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = jsonEncode(notes);
    await prefs.setString('myNotes', encodedData);
  }

  void _openWritingScreen({Map<String, dynamic>? existingNote}) async {
    final newNote = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NotesWritingScreen(
          existingNote: existingNote,
          selectedDate: selectedDate ?? DateTime.now(),
        ),
      ),
    );

    if (newNote != null) {
      setState(() {
        if (existingNote != null) {
          int index = notes.indexOf(existingNote);
          notes[index] = newNote;
        } else {
          notes.add(newNote);
        }
      });
      _saveNotes();
    }
  }

  void _deleteNote(Map<String, dynamic> note) async {
    setState(() {
      notes.remove(note);
    });
    await _saveNotes();
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Note Deleted!')));
  }

  List<Map<String, dynamic>> get filteredNotes {
    return notes.where((note) {
      final matchesSearch =
          note['title'].toLowerCase().contains(searchQuery.toLowerCase());
      final matchesDate = selectedDate == null ||
          note['date'] == DateFormat('MMM d, yyyy').format(selectedDate!);
      return matchesSearch && matchesDate;
    }).toList();
  }

  void _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  void _clearDateFilter() {
    setState(() {
      selectedDate = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF2F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF04454E),
        title: const Text(
          'MY NOTES',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator()) // 👈 Loading
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Search Bar
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: const [
                        BoxShadow(
                            color: Colors.black12,
                            blurRadius: 5,
                            offset: Offset(0, 2))
                      ],
                    ),
                    child: TextField(
                      decoration: const InputDecoration(
                        hintText: 'Search notes...',
                        prefixIcon: Icon(Icons.search),
                        border: InputBorder.none,
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Calendar Filter
                  Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: _pickDate,
                        icon: const Icon(Icons.calendar_today),
                        label: Text(selectedDate != null
                            ? DateFormat('MMM d, yyyy').format(selectedDate!)
                            : 'Select Date'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orangeAccent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      if (selectedDate != null)
                        IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: _clearDateFilter,
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Notes List
                  Expanded(
                    child: filteredNotes.isEmpty
                        ? const Center(child: Text('No notes found'))
                        : ListView.builder(
                            itemCount: filteredNotes.length,
                            itemBuilder: (context, index) {
                              final note = filteredNotes[index];
                              return GestureDetector(
                                onTap: () =>
                                    _openWritingScreen(existingNote: note),
                                child: Card(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  elevation: 4,
                                  shadowColor: Colors.black26,
                                  child: Container(
                                    padding: const EdgeInsets.all(16),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Text(
                                                  note['emoji'] ?? '📝',
                                                  style: const TextStyle(
                                                      fontSize: 28),
                                                ),
                                                const SizedBox(width: 10),
                                                Text(
                                                  note['title']!,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 18,
                                                    color: Color(0xFF04454E),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            IconButton(
                                              icon: const Icon(Icons.delete,
                                                  color: Colors.red),
                                              onPressed: () =>
                                                  _deleteNote(note),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          note['content']!,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style:
                                              const TextStyle(fontSize: 14),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          note['date']!,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openWritingScreen,
        label: const Text(
          'Write Notes ✏',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF04454E),
      ),
    );
  }
}
