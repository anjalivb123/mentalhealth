import 'package:flutter/material.dart';

class DoDontPage extends StatefulWidget {
  final VoidCallback? onBack;

  const DoDontPage({Key? key, this.onBack}) : super(key: key);

  @override
  _DoDontPageState createState() => _DoDontPageState();
}

class _DoDontPageState extends State<DoDontPage> with TickerProviderStateMixin {
  late final AnimationController _dosController;
  late final AnimationController _dontsController;
  late final AnimationController _backButtonController;

  @override
  void initState() {
    super.initState();
    _dosController = AnimationController(vsync: this, duration: Duration(milliseconds: 600));
    _dontsController = AnimationController(vsync: this, duration: Duration(milliseconds: 600));
    _backButtonController = AnimationController(vsync: this, duration: Duration(milliseconds: 600));

    // Play entrance animations
    _dosController.forward();
    _dontsController.forward();
    _backButtonController.forward();
  }

  @override
  void dispose() {
    _dosController.dispose();
    _dontsController.dispose();
    _backButtonController.dispose();
    super.dispose();
  }

  Widget _buildDoItem(String text) {
    return FadeTransition(
      opacity: _dosController,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Image.asset("assets/check.png", width: 24, height: 24),
            SizedBox(width: 10),
            Expanded(child: Text(text, style: TextStyle(fontSize: 16))),
          ],
        ),
      ),
    );
  }

  Widget _buildDontItem(String text) {
    return FadeTransition(
      opacity: _dontsController,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Image.asset("assets/cross.png", width: 24, height: 24),
            SizedBox(width: 10),
            Expanded(child: Text(text, style: TextStyle(fontSize: 16))),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffe9f5e1),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back button
              FadeTransition(
                opacity: _backButtonController,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff04454e),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: widget.onBack,
                  child: Text("Back"),
                ),
              ),
              SizedBox(height: 20),
              // Title
              Text(
                "Do's and Don'ts",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              // Do's and Don'ts
              Expanded(
                child: SingleChildScrollView(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Dos Box
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 1),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildDoItem("Do: Talk to someone you trust."),
                              _buildDoItem("Do: Maintain a healthy sleep schedule."),
                              _buildDoItem("Do: Practice mindfulness and meditation."),
                              _buildDoItem("Do: Stay connected with friends."),
                              _buildDoItem("Do: Exercise regularly."),
                              _buildDoItem("Do: Eat balanced meals."),
                              _buildDoItem("Do: Take regular breaks during work."),
                              _buildDoItem("Do: Seek professional help when needed."),
                              _buildDoItem("Do: Keep a daily journal."),
                              _buildDoItem("Do: Practice gratitude each day."),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 20),
                      // Donts Box
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 1),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildDontItem("Don't: Isolate yourself."),
                              _buildDontItem("Don't: Overuse social media."),
                              _buildDontItem("Don't: Pretend to be okay when you're not."),
                              _buildDontItem("Don't: Be afraid to seek help."),
                              _buildDontItem("Don't: Skip meals."),
                              _buildDontItem("Don't: Overwork without rest."),
                              _buildDontItem("Don't: Neglect your hobbies."),
                              _buildDontItem("Don't: Delay seeking professional support when needed."),
                              _buildDontItem("Don't: Compare yourself to others."),
                              _buildDontItem("Don't: Bottle up your feelings."),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
