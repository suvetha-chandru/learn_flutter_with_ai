import 'package:flutter/material.dart';
import 'package:learn_flutter_with_ai/models/quiz_modle.dart';

class ResultScreen extends StatelessWidget {
  final List<QuizQuestion> questions;
  final Map<int, String> selectedAnswers;

  const ResultScreen({
    super.key,
    required this.questions,
    required this.selectedAnswers,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    final Color backgroundColor = isDarkTheme
        ? const Color.fromARGB(255, 35, 27, 45)
        : const Color.fromARGB(255, 220, 192, 249);

    int correctCount = 0;
    for (int i = 0; i < questions.length; i++) {
      if (selectedAnswers[i] == questions[i].options[0]) {
        correctCount++;
      }
    }

    double percentage = (correctCount / questions.length) * 100;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          "Results",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: backgroundColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Score Card
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 6,
                color: Colors.deepPurple.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 100,
                        width: 100,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CircularProgressIndicator(
                              value: correctCount / questions.length,
                              color: Colors.deepPurple,
                              backgroundColor: Colors.deepPurple.shade100,
                              strokeWidth: 8,
                            ),
                            Center(
                              child: Text(
                                "${percentage.toStringAsFixed(0)}%",
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepPurple,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "You got $correctCount / ${questions.length} correct!",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Question Breakdown
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: questions.length,
                itemBuilder: (context, index) {
                  final question = questions[index];
                  final userAnswer = selectedAnswers[index];
                  final correctAnswer = question.options[0];
                  final isCorrect = userAnswer == correctAnswer;

                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Question text (wraps automatically)
                          Text(
                            "Q${index + 1}. ${question.question}",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            softWrap: true,
                            overflow: TextOverflow.visible,
                          ),
                          const SizedBox(height: 10),

                          // Options with status icons
                          ...question.options.map((opt) {
                            bool isUserAnswer = opt == userAnswer;
                            bool isCorrectAnswer = opt == correctAnswer;

                            Color? textColor;
                            IconData? icon;

                            if (isUserAnswer) {
                              if (isCorrect) {
                                textColor = Colors.green;
                                icon = Icons.check_circle;
                              } else {
                                textColor = Colors.red;
                                icon = Icons.cancel;
                              }
                            } else if (!isCorrect && isCorrectAnswer) {
                              textColor = Colors.green;
                              icon = Icons.check_circle;
                            }

                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(icon, color: textColor, size: 20),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      opt,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: textColor ?? Colors.black87,
                                      ),
                                      softWrap: true,
                                      overflow: TextOverflow.visible,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pop(context),
        backgroundColor: Colors.deepPurple,
        icon: const Icon(Icons.refresh, color: Colors.white),
        label: const Text(
          "Back to Quiz",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
