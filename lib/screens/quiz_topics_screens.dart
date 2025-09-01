import 'package:flutter/material.dart';
import 'quiz_screen.dart';

class QuizTopicScreen extends StatelessWidget {
  const QuizTopicScreen({super.key});

  final List<String> topics = const ["Dart", "Flutter", "Firebase"];
  final Map<int, String> levels = const {
    1: "Easy",
    2: "Intermediate",
    3: "Hard",
    4: "AI Generated Quiz", // Added 4th option
  };

  @override
  Widget build(BuildContext context) {
    final bool isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    final List<Color> backgroundGradientColors = isDarkTheme
        ? [const Color(0xFF231B2D), const Color(0xFF3B2C4A)]
        : [const Color(0xFFDCC0F9), const Color(0xFFF3E6FF)];
    final List<Color> cardGradientColors = isDarkTheme
        ? [const Color(0xFF5B247A), const Color(0xFF1B1A4B)]
        : [Colors.deepPurple, Colors.purpleAccent.shade100];

    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        title: Text(
          "Choose a Quiz",
          style: TextStyle(
            color: isDarkTheme ? Colors.white : Colors.deepPurple.shade900,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 220, 192, 249),
        elevation: 0,
        iconTheme: IconThemeData(
          color: isDarkTheme ? Colors.white : Colors.deepPurple.shade900,
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: backgroundGradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          itemCount: topics.length,
          itemBuilder: (context, topicIndex) {
            final topic = topics[topicIndex];
            return Container(
              margin: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: cardGradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepPurple.withOpacity(0.2),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      topic,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: isDarkTheme ? Colors.white : const Color.fromARGB(255, 3, 0, 14),
                        letterSpacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: levels.entries.map((entry) {
                        // unified button tones → shades of purple
                        final Color btnColor = entry.key == 1
                            ? Colors.deepPurple.shade200
                            : entry.key == 2
                                ? Colors.deepPurple.shade400
                                : entry.key == 3
                                    ? Colors.deepPurple.shade700
                                    : Colors.deepPurple.shade800; // Color for AI option

                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: btnColor,
                            foregroundColor: const Color.fromARGB(255, 0, 0, 0),
                            elevation: 3,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            textStyle: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => QuizScreen(
                                  topic: topic,
                                  level: entry.key,
                                ),
                              ),
                            );
                          },
                          child: Text(entry.value),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}