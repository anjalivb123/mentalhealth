
import 'package:flutter/material.dart';

// ====================== DOCTOR PROFILE PAGE ======================
class DoctorProfilePage extends StatefulWidget {
  const DoctorProfilePage({super.key});

  @override
  State<DoctorProfilePage> createState() => _DoctorProfilePageState();
}

class _DoctorProfilePageState extends State<DoctorProfilePage> {
  String name = "Dr. Anugveda Sharma";
  String contact = "9876543210";
  String email = "dr.anugveda@example.com";
  String specialization = "Psychiatrist";
  String experience = "10 Years";
  String qualification = "M.D. (Psychiatry)";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FB),
      appBar: AppBar(
        title: const Text(
          "Doctor Profile",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.white,
          ),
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
              builder: (context) => EditDoctorProfilePage(
                name: name,
                contact: contact,
                email: email,
                specialization: specialization,
                experience: experience,
                qualification: qualification,
              ),
            ),
          );
          if (updatedData != null) {
            setState(() {
              name = updatedData['name'];
              contact = updatedData['contact'];
              email = updatedData['email'];
              specialization = updatedData['specialization'];
              experience = updatedData['experience'];
              qualification = updatedData['qualification'];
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
                    backgroundImage: AssetImage('assets/doctor_profile.png'),
                    backgroundColor: Colors.grey,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "View and edit your profile details",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.teal,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Profile Info Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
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
                    _buildTextRow("Specialization", specialization),
                    const Divider(),
                    _buildTextRow("Experience", experience),
                    const Divider(),
                    _buildTextRow("Qualification", qualification),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Profile Completed 100%",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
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
          Text(
            label,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.black54,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

// ====================== EDIT DOCTOR PROFILE PAGE ======================
class EditDoctorProfilePage extends StatefulWidget {
  final String name, contact, email, specialization, experience, qualification;

  const EditDoctorProfilePage({
    super.key,
    required this.name,
    required this.contact,
    required this.email,
    required this.specialization,
    required this.experience,
    required this.qualification,
  });

  @override
  State<EditDoctorProfilePage> createState() => _EditDoctorProfilePageState();
}

class _EditDoctorProfilePageState extends State<EditDoctorProfilePage> {
  late TextEditingController nameController;
  late TextEditingController contactController;
  late TextEditingController emailController;
  late TextEditingController specializationController;
  late TextEditingController experienceController;
  late TextEditingController qualificationController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    contactController = TextEditingController(text: widget.contact);
    emailController = TextEditingController(text: widget.email);
    specializationController =
        TextEditingController(text: widget.specialization);
    experienceController = TextEditingController(text: widget.experience);
    qualificationController = TextEditingController(text: widget.qualification);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FB),
      appBar: AppBar(
        title: const Text(
          "Edit Doctor Profile",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.white,
          ),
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
            _buildTextField("Specialization", specializationController),
            const SizedBox(height: 15),
            _buildTextField("Experience", experienceController),
            const SizedBox(height: 15),
            _buildTextField("Qualification", qualificationController),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF004c4c),
                padding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                Navigator.pop(context, {
                  'name': nameController.text,
                  'contact': contactController.text,
                  'email': emailController.text,
                  'specialization': specializationController.text,
                  'experience': experienceController.text,
                  'qualification': qualificationController.text,
                });
              },
              child: const Text(
                "Save Changes",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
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
        labelStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          color: Colors.black54,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}