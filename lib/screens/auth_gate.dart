import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:learn_flutter_with_ai/screens/homepage.dart';
import 'package:learn_flutter_with_ai/screens/login_page.dart';
import 'package:learn_flutter_with_ai/screens/profile_setup_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const LoginPage(); // Not logged in
        }

        final uid = snapshot.data!.uid;
        final userDoc = FirebaseFirestore.instance.collection("users").doc(uid);

        return FutureBuilder(
          future: userDoc.get(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }

            if (!snapshot.data!.exists) {
              return const ProfileSetupPage(); // Logged in but no profile
            }

            return const Homepage(); // Logged in + profile exists
          },
        );
      },
    );
  }
}
