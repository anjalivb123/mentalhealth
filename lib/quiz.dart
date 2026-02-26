// ignore: depend_on_referenced_packages
//import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
//import 'result_page.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> with TickerProviderStateMixin {
  final List<String> _questions = [
    "Do you often feel restless or on edge?",
    "Do you experience sudden feelings of terror for no reason?",
    "Do you feel down, depressed, or hopeless often?",
    "Is it hard to control worrying once it starts?",
    "Do you experience physical symptoms like a racing heart or sweating during attacks?",
    "Do you struggle with sleep or feel tired all the time?",
    "Do you avoid social situations due to anxiety?",
    "Do you fear losing control or dying during panic episodes?",
    "Have you lost interest in things you once enjoyed?",
    "Do you often feel overwhelmed or like giving up?"
  ];

  final List<String> _options = [
    "Agree",
    "Strongly Agree",
    "Disagree",
    "Strongly Disagree"
  ];

  final Map<int, String> _answers = {};
  final List<bool> _visible = [];
  late final AnimationController _submitScaleController;

  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _visible.addAll(List<bool>.filled(_questions.length + 2, false));
    _staggerAppear();
    _submitScaleController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 150));
  }

  @override
  void dispose() {
    _submitScaleController.dispose();
    super.dispose();
  }

  void _staggerAppear() {
    for (int i = 0; i < _visible.length; i++) {
      Future.delayed(Duration(milliseconds: 200 + i * 120), () {
        if (mounted) {
          setState(() {
            _visible[i] = true;
          });
        }
      });
    }
  }

  String _calculateDiagnosis() {
    int anxiety = 0, panic = 0, depression = 0;

    _answers.forEach((index, response) {
      if (response.contains("Agree")) {
        if (index == 0 || index == 3 || index == 6) anxiety++;
        else if (index == 1 || index == 4 || index == 7) panic++;
        else if (index == 2 || index == 5 || index == 8) depression++;
        else depression++;
      }
    });

    if (anxiety >= panic && anxiety >= depression) return "Anxiety";
    else if (panic >= anxiety && panic >= depression) return "Panic Disorder";
    else return "Depression";
  }

  Future<void> _saveResultToFirebase(String result) async {
    setState(() {
      _saving = true;
    });

    //final firestore = FirebaseFirestore.instance;
    final Map<String, dynamic> answersForDb = {};
    for (var entry in _answers.entries) {
      answersForDb['Question ${entry.key + 1}'] = entry.value;
    }

    final data = {
      'answers': answersForDb,
      'result': result,
      //'timestamp': FieldValue.serverTimestamp(),
    };

    try {
      //await firestore.collection('quiz_results').add(data);
    } catch (e) {
      debugPrint('Error saving to Firestore: $e');
    } finally {
      if (mounted) {
        setState(() {
          _saving = false;
        });
      }
    }
  }

  Future<void> _onSubmit() async {
    await _submitScaleController.forward();
    await _submitScaleController.reverse();

    if (_answers.length < _questions.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please answer all questions before submitting."),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    final result = _calculateDiagnosis();
    await _saveResultToFirebase(result);

    // if (!mounted) return;
    // Navigator.of(context).push(
    //   PageRouteBuilder(
    //     pageBuilder: (_, __, ___) => ResultPage(result: result),
    //     transitionsBuilder: (_, anim, __, child) =>
    //         FadeTransition(opacity: anim, child: child),
    //   ),
    // );
  }

  Widget _buildTitle() {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 600),
      opacity: _visible[0] ? 1 : 0,
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 600),
        offset: _visible[0] ? Offset.zero : const Offset(0, -0.1),
        child: const Text(
          'Mental Health Assessment Quiz',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF04454E),
          ),
        ),
      ),
    );
  }

  Widget _buildSubtitle() {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 600),
      opacity: _visible[1] ? 1 : 0,
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Text(
          'Please answer the following questions honestly to help us understand your current state.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, color: Color(0xFF6C757D)),
        ),
      ),
    );
  }

  Widget _buildQuestionCard(int index) {
    final question = _questions[index];
    final selected = _answers[index];

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 500),
      opacity: _visible[index + 2] ? 1 : 0,
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 500),
        offset: _visible[index + 2] ? Offset.zero : const Offset(-0.05, 0),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          padding: const EdgeInsets.all(20),
          constraints: const BoxConstraints(maxWidth: 900),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFDEE2E6)),
            boxShadow: const [
              BoxShadow(
                  color: Color.fromRGBO(0, 0, 0, 0.06),
                  blurRadius: 8,
                  offset: Offset(0, 2))
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Question ${index + 1}',
                style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF04454E)),
              ),
              const SizedBox(height: 8),
              Text(
                question,
                style:
                    const TextStyle(fontSize: 16, color: Color(0xFF495057)),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 12,
                runSpacing: 10,
                children: _options.map((opt) {
                  final isSelected = selected == opt;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _answers[index] = opt;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      curve: Curves.easeOut,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18.0, vertical: 12.0),
                      width: 280,
                      height: 48,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF04454E)
                            : const Color(0xFFF8F9FA),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: isSelected
                                ? const Color(0xFF04454E)
                                : const Color(0xFFDEE2E6),
                            width: isSelected ? 2 : 1),
                        boxShadow: isSelected
                            ? [
                                const BoxShadow(
                                    color: Color.fromRGBO(4, 69, 78, 0.16),
                                    blurRadius: 8,
                                    offset: Offset(0, 3))
                              ]
                            : null,
                      ),
                      child: Text(
                        opt,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF212529),
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    final idx = _questions.length + 1;
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 600),
      opacity: _visible[idx] ? 1 : 0,
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 600),
        offset: _visible[idx] ? Offset.zero : const Offset(0, 0.05),
        child: ScaleTransition(
          scale: Tween(begin: 1.0, end: 0.95).animate(_submitScaleController),
          child: ElevatedButton(
            onPressed: _saving ? null : _onSubmit,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF04454E),
              padding:
                  const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25)),
              elevation: 10,
            ),
            child: _saving
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white))
                : const Text('Submit Quiz',
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildTitle(),
              const SizedBox(height: 12),
              _buildSubtitle(),
              const SizedBox(height: 18),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1000),
                child: Column(
                  children: List.generate(
                      _questions.length, (i) => _buildQuestionCard(i)),
                ),
              ),
              const SizedBox(height: 24),
              _buildSubmitButton(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
