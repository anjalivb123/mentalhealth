import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class NotesWritingScreen extends StatefulWidget {
  final Map<String, dynamic>? existingNote;
  final DateTime selectedDate;

  const NotesWritingScreen(
      {super.key, this.existingNote, required this.selectedDate});

  @override
  State<NotesWritingScreen> createState() => _NotesWritingScreenState();
}

class _NotesWritingScreenState extends State<NotesWritingScreen> {
  late TextEditingController titleController;
  late TextEditingController contentController;
  late String noteDate;

  @override
  void initState() {
    super.initState();
    titleController =
        TextEditingController(text: widget.existingNote?['title']);
    contentController =
        TextEditingController(text: widget.existingNote?['content']);
    noteDate = widget.existingNote?['date'] ??
        DateFormat('MMM d, yyyy').format(widget.selectedDate);
  }

  void _saveNote() {
    String title = titleController.text.trim();
    String content = contentController.text.trim();

    if (title.isEmpty && content.isEmpty) return;

    final newNote = {
      'title': title,
      'content': content,
      'date': noteDate,
      'emoji': widget.existingNote?['emoji'] ?? '📝',
    };

    Navigator.pop(context, newNote);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF2F2),
      appBar: AppBar(
        title: const Text(
          'Write Note',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF04454E),
        elevation: 2,
        iconTheme: const IconThemeData(color: Colors.white),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(0)),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _saveNote,
            tooltip: 'Save',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                noteDate,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 5,
                    offset: Offset(0, 2),
                  )
                ],
              ),
              child: TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  hintText: "Title...",
                  border: InputBorder.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 5,
                      offset: Offset(0, 2),
                    )
                  ],
                ),
                child: TextField(
                  controller: contentController,
                  maxLines: null,
                  expands: true,
                  keyboardType: TextInputType.multiline,
                  decoration: const InputDecoration(
                    hintText: "Write your thoughts here...",
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}