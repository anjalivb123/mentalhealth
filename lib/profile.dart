import 'package:authentication/about_us.dart';
//import 'package:authentication/about_us.dart';
import 'package:flutter/material.dart';

// ====================== VIEW PROFILE PAGE ======================
class ViewProfilePage extends StatefulWidget {
  const ViewProfilePage({super.key});

  @override
  State<ViewProfilePage> createState() => _ViewProfilePageState();
}

class _ViewProfilePageState extends State<ViewProfilePage> {
  String name = "Nandini Doke";
  String contact = "9876543210";
  String email = "nandini@example.com";
  String gender = "Female";
  String age = "22";
  String occupation = "Software Engineer";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FB),
      appBar: AppBar(
        title: const Text(
          "My Profile",
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 22, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF004c4c),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF004c4c),
        onPressed: () async {
          final updatedData = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EditProfilePage(
                name: name,
                contact: contact,
                email: email,
                gender: gender,
                age: age,
                occupation: occupation,
              ),
            ),
          );
          if (updatedData != null) {
            setState(() {
              name = updatedData['name'];
              contact = updatedData['contact'];
              email = updatedData['email'];
              gender = updatedData['gender'];
              age = updatedData['age'];
              occupation = updatedData['occupation'];
            });
          }
        },
        child: const Icon(Icons.edit, color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Image
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 60,
                    backgroundImage: AssetImage('assets/profile.jpeg'),
                    backgroundColor: Colors.grey,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    name,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "View and edit profile",
                    style: TextStyle(
                        fontSize: 14,
                        color: Colors.teal,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Profile Info Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTextRow("Contact No", contact),
                    const Divider(),
                    _buildTextRow("Email", email),
                    const Divider(),
                    _buildTextRow("Gender", gender),
                    const Divider(),
                    _buildTextRow("Age", age),
                    const Divider(),
                    _buildTextRow("Occupation", occupation),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // About Us Button
            ElevatedButton.icon(
              icon: const Icon(Icons.info_outline, color: Colors.white),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF004c4c),
                padding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 30),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutUsPage()),
                );
              },
              label: const Text(
                "About Us",
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              "Profile Completed 100%",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black54)),
          Text(value,
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87)),
        ],
      ),
    );
  }
}

// ====================== EDIT PROFILE PAGE ======================
class EditProfilePage extends StatefulWidget {
  final String name, contact, email, gender, age, occupation;

  const EditProfilePage({
    super.key,
    required this.name,
    required this.contact,
    required this.email,
    required this.gender,
    required this.age,
    required this.occupation,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController nameController;
  late TextEditingController contactController;
  late TextEditingController emailController;
  late TextEditingController genderController;
  late TextEditingController ageController;
  late TextEditingController occupationController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    contactController = TextEditingController(text: widget.contact);
    emailController = TextEditingController(text: widget.email);
    genderController = TextEditingController(text: widget.gender);
    ageController = TextEditingController(text: widget.age);
    occupationController = TextEditingController(text: widget.occupation);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FB),
      appBar: AppBar(
        title: const Text(
          "Edit Profile",
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 22, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF004c4c),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            _buildTextField("Name", nameController),
            const SizedBox(height: 15),
            _buildTextField("Contact No", contactController),
            const SizedBox(height: 15),
            _buildTextField("Email", emailController),
            const SizedBox(height: 15),
            _buildTextField("Gender", genderController),
            const SizedBox(height: 15),
            _buildTextField("Age", ageController),
            const SizedBox(height: 15),
            _buildTextField("Occupation", occupationController),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF004c4c),
                padding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {
                Navigator.pop(context, {
                  'name': nameController.text,
                  'contact': contactController.text,
                  'email': emailController.text,
                  'gender': genderController.text,
                  'age': ageController.text,
                  'occupation': occupationController.text,
                });
              },
              child: const Text(
                "Save Changes",
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        labelStyle:
            const TextStyle(fontWeight: FontWeight.w600, color: Colors.black54),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

// ====================== ABOUT US PAGE ======================