import 'package:flutter/material.dart';
import 'package:authentication/gemini.dart';

class AiPage extends StatefulWidget {
  const AiPage({super.key});

  @override
  State<AiPage> createState() => _AiPageState();
}

class _AiPageState extends State<AiPage> {
  final TextEditingController _controller = TextEditingController();
  String _response = "";
  bool _loading = false;

  void _askGemini() async {
    final input = _controller.text.trim();
    if (input.isEmpty) return;

    setState(() {
      _loading = true;
      _response = "";
    });

    final reply = await GeminiAI.getResponse(input);

    setState(() {
      _response = reply;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Anudvega AI Assistant"),
        backgroundColor: const Color(0xff04454e),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Ask me anything...",
                filled: true,
                fillColor: Colors.white,
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _loading ? null : _askGemini,
              icon: const Icon(Icons.send, color: Colors.white),
              label: const Text(
                "Ask AI",
                style:
                    TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff04454e),
                padding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 28),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: _loading
                    ? const Center(child: CircularProgressIndicator())
                    : Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.teal.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _response.isEmpty
                              ? "AI response will appear here..."
                              : _response,
                          style: const TextStyle(fontSize: 15),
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