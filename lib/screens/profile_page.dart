import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:learn_flutter_with_ai/screens/edit_profile_page.dart';


class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final userDoc = FirebaseFirestore.instance.collection("users").doc(uid);
    final bool isDarkTheme = Theme.of(context).brightness == Brightness.dark;

    // ✅ Updated background color
    final Color backgroundColor = isDarkTheme
        ? const Color.fromARGB(255, 35, 27, 45) // deep muted purple background
        : const Color.fromARGB(255, 220, 192, 249); // soft pastel lavender

    // ✅ Use backgroundColor as the first gradient color
    final List<Color> backgroundGradientColors = isDarkTheme
        ? [backgroundColor, const Color(0xFF3E2C59)]
        : [backgroundColor, const Color.fromARGB(255, 220, 192, 249)];

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          "My Profile",
          style: TextStyle(
            color: isDarkTheme ? Colors.white : const Color.fromARGB(255, 0, 0, 0),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: "Edit Profile",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const EditProfilePage()),
              );
            },
            icon: Icon(Icons.edit,
                color: isDarkTheme ? Colors.white : const Color.fromARGB(255, 0, 0, 0)),
          ),
          SizedBox(width: 8), // Small space between icons
          IconButton(
            tooltip: "Logout",
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
            },
            icon: Icon(Icons.logout,
                color: isDarkTheme ? Colors.white : const Color.fromARGB(255, 0, 0, 0)),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: backgroundGradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: FutureBuilder<DocumentSnapshot>(
          future: userDoc.get(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.data?.data() == null) {
              return const Center(child: Text("Profile not found."));
            }

            var data = snapshot.data!.data() as Map<String, dynamic>;

            return Center(
              child: SingleChildScrollView(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor:
                            Colors.deepPurple.shade100.withOpacity(0.7),
                        child: Icon(Icons.person,
                            size: 55, color: Colors.deepPurple.shade800),
                      ),
                      const SizedBox(height: 20),

                      _infoRow("Name", data['name'], isDarkTheme),
                      const Divider(height: 25, thickness: 0.7),
                      _infoRow("Gender", data['gender'], isDarkTheme),
                      const Divider(height: 25, thickness: 0.7),
                      _infoRow("Occupation", data['occupation'], isDarkTheme),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _infoRow(String title, dynamic value, bool isDarkTheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isDarkTheme ? Colors.white : const Color.fromARGB(255, 0, 0, 0),
          ),
        ),
        Flexible(
          child: Text(
            value.toString(),
            style: TextStyle(
              fontSize: 16,
              color: isDarkTheme ? Colors.white70 : Colors.black,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}
