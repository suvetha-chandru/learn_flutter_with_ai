import 'package:flutter/material.dart';
import 'package:learn_flutter_with_ai/models/quiz_modle.dart';
import '../data/quiz_data.dart';
import 'result_screen.dart';
import 'chatpage.dart'; // Import for AI quiz generation

class QuizScreen extends StatefulWidget {
  final String topic; // e.g., "Dart", "Flutter", "Firebase"
  final int level; // 1 = Easy, 2 = Intermediate, 3 = Hard, 4 = AI Generated

  const QuizScreen({super.key, required this.topic, required this.level});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<QuizQuestion> filteredQuestions;
  int currentIndex = 0;
  Map<int, String> selectedAnswers = {}; // questionIndex → chosen option
  Map<int, List<String>> shuffledOptions = {}; // save shuffled options per Q
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    
    if (widget.level == 4) {
      // AI Generated Quiz - ALWAYS generate new questions
      _generateAIQuestions();
    } else {
      // Regular quiz - filter existing questions
      _loadRegularQuestions();
    }
  }

  void _loadRegularQuestions() {
    filteredQuestions = quizQuestions
        .where((q) => q.topic == widget.topic && q.level == widget.level)
        .toList();

    // Pre-shuffle options for consistency
    for (int i = 0; i < filteredQuestions.length; i++) {
      shuffledOptions[i] = filteredQuestions[i].getShuffledOptions();
    }
  }

  void _generateAIQuestions() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Generate NEW AI questions every time
      final aiQuestions = await ChatPage.generateQuizQuestions(widget.topic);
      
      setState(() {
        filteredQuestions = aiQuestions;
        _isLoading = false;
        
        // Pre-shuffle options for AI questions
        for (int i = 0; i < filteredQuestions.length; i++) {
          shuffledOptions[i] = filteredQuestions[i].getShuffledOptions();
        }
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        filteredQuestions = [];
      });
      
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to generate AI questions: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _selectAnswer(String answer) {
    setState(() {
      selectedAnswers[currentIndex] = answer;
    });
  }

  void _nextQuestion() {
    if (currentIndex < filteredQuestions.length - 1) {
      setState(() {
        currentIndex++;
      });
    } else {
      // ✅ Go to result page
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            questions: filteredQuestions,
            selectedAnswers: selectedAnswers,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    final Color backgroundColor = isDarkTheme
        ? const Color.fromARGB(255, 35, 27, 45) // deep muted purple background
        : const Color.fromARGB(255, 220, 192, 249);

    // ✅ Show loading while generating AI questions
    if (_isLoading) {
      return Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          title: Text(
            "${widget.topic} - AI Generated Quiz",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          backgroundColor: backgroundColor,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.deepPurple),
              ),
              SizedBox(height: 20),
              Text(
                "Generating NEW AI questions...",
                style: TextStyle(
                  fontSize: 16,
                  color: isDarkTheme ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // ✅ If no questions match → show error message
    if (filteredQuestions.isEmpty) {
      return Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          title: Text(
            widget.level == 4 
              ? "${widget.topic} - AI Generated Quiz"
              : "${widget.topic} - Level ${widget.level}",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          backgroundColor: backgroundColor,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 50,
                  color: Colors.deepPurple,
                ),
                SizedBox(height: 20),
                Text(
                  widget.level == 4
                    ? "Failed to generate AI questions for '${widget.topic}'"
                    : "No questions found for '${widget.topic}' (Level ${widget.level})",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: isDarkTheme ? Colors.white : Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                if (widget.level == 4)
                  ElevatedButton(
                    onPressed: _generateAIQuestions,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                    ),
                    child: Text(
                      "Try Again",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    }

    final question = filteredQuestions[currentIndex];
    final options = shuffledOptions[currentIndex]!;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          widget.level == 4
            ? "${widget.topic} - AI Generated Quiz"
            : "${widget.topic} - Level ${widget.level}",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: backgroundColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // ✅ Progress bar
            LinearProgressIndicator(
              value: (currentIndex + 1) / filteredQuestions.length,
              backgroundColor: const Color.fromARGB(255, 188, 152, 255),
              color: const Color.fromARGB(255, 89, 53, 151),
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 20),

            // ✅ Question Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  "Q${currentIndex + 1}. ${question.question}",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ✅ Options
            Expanded(
              child: ListView.builder(
                itemCount: options.length,
                itemBuilder: (context, index) {
                  final option = options[index];
                  final isSelected = selectedAnswers[currentIndex] == option;

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => _selectAnswer(option),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.deepPurple.shade200
                              : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? Colors.deepPurple
                                : Colors.grey.shade400,
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Text(
                          option,
                          style: TextStyle(
                            fontSize: 16,
                            color: isSelected
                                ? Colors.white
                                : Colors.grey.shade800,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // ✅ Next Button
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: selectedAnswers.containsKey(currentIndex)
                    ? _nextQuestion
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  currentIndex == filteredQuestions.length - 1
                      ? "Finish Quiz"
                      : "Next",
                  style: const TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}