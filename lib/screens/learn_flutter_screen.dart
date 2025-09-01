import 'package:flutter/material.dart';
import 'package:learn_flutter_with_ai/screens/homepage.dart';
import 'package:learn_flutter_with_ai/screens/modulescreen.dart';
import '../data/modules.dart';

class LearnFlutterScreen extends StatelessWidget {
  const LearnFlutterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    // Gradient colors for app bar
    final List<Color> appBarGradientColors = isDarkTheme
        ? [const Color(0xFF7B61AF), const Color(0xFF4B2C6B)]
        : [const Color(0xFFAD8FE8), const Color(0xFFD6B4FE)];
    // Gradient colors for background
    final List<Color> backgroundGradientColors = isDarkTheme
        ? [const Color(0xFF231B2D), const Color(0xFF3B2C4A)]
        : [const Color(0xFFDCC0F9), const Color(0xFFF3E6FF)];
    // Gradient colors for cards
    final List<Color> cardGradientColors = isDarkTheme
        ? [const Color(0xFF5B247A), const Color(0xFF1B1A4B)]
        : [Colors.deepPurple, Colors.purpleAccent.shade100];
    final Color inputBgColor = isDarkTheme
        ? const Color.fromARGB(255, 45, 35, 60)
        : Colors.black;

    return Scaffold(
      // Gradient background
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: backgroundGradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Gradient AppBar
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: appBarGradientColors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.withOpacity(0.18),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => Homepage(),
                            ),
                          );
                      },
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      "Learn Flutter",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ],
                ),
              ),
              // Expanded ListView with gradient cards
              Expanded(
                child: ListView.builder(
                  itemCount: flutterModules.length,
                  itemBuilder: (context, index) {
                    final module = flutterModules[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: cardGradientColors,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.deepPurple.withOpacity(0.10),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ListTile(
                        title: Text(
                          module.title,
                          style: TextStyle(
                            color: inputBgColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.black,
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ModuleScreen(module: module),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
