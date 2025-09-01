import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'homepage.dart'; // Make sure you have this import

class ProfileSetupPage extends StatefulWidget {
  const ProfileSetupPage({super.key});

  @override
  State<ProfileSetupPage> createState() => _ProfileSetupPageState();
}

class _ProfileSetupPageState extends State<ProfileSetupPage> {
  final _nameController = TextEditingController();
  String? _gender;
  String? _occupation;

  Future<void> _saveProfile() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    await FirebaseFirestore.instance.collection("users").doc(uid).set({
      "name": _nameController.text.trim(),
      "gender": _gender,
      "occupation": _occupation,
    });

    // Navigate to Homepage after saving
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const Homepage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkTheme = Theme.of(context).brightness == Brightness.dark;

    final Color backgroundColor = isDarkTheme
        ? const Color.fromARGB(255, 35, 27, 45)
        : const Color.fromARGB(255, 220, 192, 249);

    final List<Color> backgroundGradientColors = isDarkTheme
        ? [backgroundColor, const Color(0xFF3E2C59)]
        : [backgroundColor, const Color.fromARGB(255, 220, 192, 249)];

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          "Setup Profile",
          style: TextStyle(
            color: isDarkTheme ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(
          color: isDarkTheme ? Colors.white : Colors.black,
        ),
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: backgroundGradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name
                      TextField(
                        controller: _nameController,
                        style: TextStyle(
                          color: isDarkTheme ? Colors.white : Colors.black,
                        ),
                        decoration: InputDecoration(
                          labelText: "Name",
                          labelStyle: TextStyle(
                            color: isDarkTheme
                                ? Colors.white70
                                : Colors.grey[700],
                          ),
                          prefixIcon: Icon(
                            Icons.person,
                            color: isDarkTheme ? Colors.white : Colors.black,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: isDarkTheme
                                  ? Colors.white70
                                  : Colors.deepPurple.shade200,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: isDarkTheme
                                  ? Colors.white
                                  : Colors.deepPurple.shade700,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 25),

                      // Gender
                      Text(
                        "Gender",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isDarkTheme ? Colors.white : Colors.black,
                        ),
                      ),
                      RadioListTile(
                        value: "Male",
                        groupValue: _gender,
                        onChanged: (val) =>
                            setState(() => _gender = val.toString()),
                        title: Text(
                          "Male",
                          style: TextStyle(
                            color: isDarkTheme
                                ? Colors.white70
                                : Colors.black87,
                          ),
                        ),
                      ),
                      RadioListTile(
                        value: "Female",
                        groupValue: _gender,
                        onChanged: (val) =>
                            setState(() => _gender = val.toString()),
                        title: Text(
                          "Female",
                          style: TextStyle(
                            color: isDarkTheme
                                ? Colors.white70
                                : Colors.black87,
                          ),
                        ),
                      ),
                      RadioListTile(
                        value: "Other",
                        groupValue: _gender,
                        onChanged: (val) =>
                            setState(() => _gender = val.toString()),
                        title: Text(
                          "Other",
                          style: TextStyle(
                            color: isDarkTheme
                                ? Colors.white70
                                : Colors.black87,
                          ),
                        ),
                      ),
                      const SizedBox(height: 25),

                      // Occupation
                      Text(
                        "Occupation",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isDarkTheme ? Colors.white : Colors.black,
                        ),
                      ),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<String>(
                        value: _occupation,
                        dropdownColor: isDarkTheme
                            ? const Color(0xFF2A1F3D)
                            : Colors.white,
                        style: TextStyle(
                          color: isDarkTheme ? Colors.white : Colors.black87,
                        ),
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          prefixIcon: Icon(
                            Icons.work,
                            color: isDarkTheme ? Colors.white : Colors.black,
                          ),
                        ),
                        hint: Text(
                          "Select Occupation",
                          style: TextStyle(
                            color: isDarkTheme
                                ? Colors.white70
                                : Colors.black54,
                          ),
                        ),
                        items: ["Student", "Working", "Others"]
                            .map(
                              (occ) => DropdownMenuItem(
                                value: occ,
                                child: Text(occ),
                              ),
                            )
                            .toList(),
                        onChanged: (val) {
                          setState(() => _occupation = val);
                        },
                      ),

                      const SizedBox(height: 30),
                      Center(
                        child: SizedBox(
                          width: 180,
                          child: ElevatedButton(
                            onPressed: _saveProfile,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isDarkTheme
                                  ? Colors.deepPurple.shade700
                                  : const Color(0xFF8E24AA),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 20,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Text(
                              "Save Profile",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
