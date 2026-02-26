import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  final List<Map<String, dynamic>> emergencyContacts = const [
    {
      "service": "Police",
      "contact": "100",
      "emoji": "👮‍♂",
      "color": Colors.redAccent
    },
    {
      "service": "Ambulance",
      "contact": "102",
      "emoji": "🚑",
      "color": Colors.green
    },
    {
      "service": "Fire Brigade",
      "contact": "101",
      "emoji": "🚒",
      "color": Colors.orange
    },
    {
      "service": "Mental Health Helpline",
      "contact": "1800-599-0019",
      "emoji": "🧠",
      "color": Colors.purple
    },
  ];

  Future<void> _callNumber(String number) async {
    final Uri launchUri = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      throw 'Could not launch $number';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🚨 Emergency Contacts"),
        backgroundColor: const Color(0xFFE7F4EC),
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const Text(
              "In case of an emergency, please contact the following services immediately:",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: ListView.builder(
                itemCount: emergencyContacts.length,
                itemBuilder: (context, index) {
                  final contact = emergencyContacts[index];
                  return EmergencyCard(
                    emoji: contact["emoji"],
                    service: contact["service"],
                    number: contact["contact"],
                    color: contact["color"],
                    onTap: () => _callNumber(contact["contact"]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EmergencyCard extends StatefulWidget {
  final String emoji;
  final String service;
  final String number;
  final Color color;
  final VoidCallback onTap;

  const EmergencyCard(
      {super.key,
      required this.emoji,
      required this.service,
      required this.number,
      required this.color,
      required this.onTap});

  @override
  State<EmergencyCard> createState() => _EmergencyCardState();
}

class _EmergencyCardState extends State<EmergencyCard>
    with SingleTickerProviderStateMixin {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _scale = 0.95),
      onTapUp: (_) {
        setState(() => _scale = 1.0);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _scale = 1.0),
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 100),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 12),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: Offset(0, 3),
              )
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(widget.emoji, style: const TextStyle(fontSize: 32)),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.service,
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: widget.color)),
                      const SizedBox(height: 5),
                      Text("📞 ${widget.number}",
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  )
                ],
              ),
              ElevatedButton(
                onPressed: widget.onTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.color,
                  padding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25)),
                ),
                child: const Text("📞 Call Now"),
              )
            ],
          ),
        ),
      ),
    );
  }
}