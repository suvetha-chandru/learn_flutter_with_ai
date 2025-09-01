import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart'; // 🔥 Firestore
import 'package:learn_flutter_with_ai/screens/historypage.dart';
import 'package:learn_flutter_with_ai/models/quiz_modle.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  // Static method to generate quiz questions via AI
  static Future<List<QuizQuestion>> generateQuizQuestions(String topic) async {
    const apiKey = "AIzaSyDaxeAL1kWIyQAWBbtbWVNQXOi-MXmujSk";
    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=$apiKey',
    );

    final headers = {"Content-Type": "application/json"};

    // Prompt for generating quiz questions
    final prompt =
        """
    Generate exactly 10 multiple choice questions about $topic for Flutter/Dart developers.
    
    FORMAT EACH QUESTION EXACTLY LIKE THIS PATTERN:
    
    QUESTION: [Your question text here?]
    A: [Option A text]
    B: [Option B text] 
    C: [Option C text]
    D: [Option D text]
    ANSWER: [Letter of correct answer: A, B, C, or D]
    
    IMPORTANT: 
    1. Generate exactly 10 questions
    2. Use the exact format above with QUESTION:, A:, B:, C:, D:, ANSWER:
    3. Make questions diverse and cover different $topic concepts
    4. Ensure only one correct answer per question
    5. Make questions challenging but appropriate for intermediate level
    """;

    final body = jsonEncode({
      "contents": [
        {
          "parts": [
            {"text": prompt},
          ],
        },
      ],
    });

    try {
      final response = await http.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final parts = data['candidates']?[0]?['content']?['parts'] as List?;
        final text = parts?.map((p) => p['text']).join(" ") ?? '';

        if (text.isEmpty) {
          throw Exception('AI returned empty response');
        }

        return _parseAIResponse(text, topic);
      } else {
        throw Exception(
          'Failed to generate questions: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Error generating AI questions: $e');
    }
  }

  // More robust parsing method
  static List<QuizQuestion> _parseAIResponse(String response, String topic) {
    final List<QuizQuestion> questions = [];
    final lines = response.split('\n');

    String currentQuestion = '';
    List<String> currentOptions = [];
    String currentCorrectAnswer = '';
    int optionCount = 0;

    for (final line in lines) {
      final trimmedLine = line.trim();

      if (trimmedLine.isEmpty) continue;

      if (trimmedLine.startsWith('QUESTION:')) {
        // Save previous question if we have a complete set
        if (currentQuestion.isNotEmpty &&
            currentOptions.length == 4 &&
            currentCorrectAnswer.isNotEmpty) {
          questions.add(
            _createQuizQuestion(
              currentQuestion,
              currentOptions,
              currentCorrectAnswer,
              topic,
            ),
          );

          // Reset for next question
          currentOptions = [];
          optionCount = 0;
          currentCorrectAnswer = '';
        }

        currentQuestion = trimmedLine.substring(9).trim();
      } else if (trimmedLine.startsWith('A:') ||
          trimmedLine.startsWith('B:') ||
          trimmedLine.startsWith('C:') ||
          trimmedLine.startsWith('D:')) {
        if (optionCount < 4) {
          currentOptions.add(trimmedLine.substring(2).trim());
          optionCount++;
        }
      } else if (trimmedLine.startsWith('ANSWER')) {
        // FIXED: More flexible parsing for ANSWER line
        final colonIndex = trimmedLine.indexOf(':');
        if (colonIndex != -1 && colonIndex + 1 < trimmedLine.length) {
          currentCorrectAnswer = trimmedLine
              .substring(colonIndex + 1)
              .trim()
              .toUpperCase();
        }
      }
    }

    // Add the last question if complete
    if (currentQuestion.isNotEmpty &&
        currentOptions.length == 4 &&
        currentCorrectAnswer.isNotEmpty) {
      questions.add(
        _createQuizQuestion(
          currentQuestion,
          currentOptions,
          currentCorrectAnswer,
          topic,
        ),
      );
    }

    // Ensure we have questions
    if (questions.isEmpty) {
      throw Exception('No questions could be parsed from AI response');
    }

    return questions;
  }

  static QuizQuestion _createQuizQuestion(
    String question,
    List<String> options,
    String correctAnswer,
    String topic,
  ) {
    // Reorder options to put correct answer first (index 0)
    final correctIndex = _getOptionIndex(correctAnswer);
    if (correctIndex != -1 && correctIndex != 0) {
      final correctOption = options[correctIndex];
      options.removeAt(correctIndex);
      options.insert(0, correctOption);
    }

    return QuizQuestion(
      question: question,
      options: options,
      level: 4, // AI generated level
      topic: topic,
      isAIGenerated: true,
    );
  }

  static int _getOptionIndex(String correctAnswer) {
    switch (correctAnswer) {
      case 'A':
        return 0;
      case 'B':
        return 1;
      case 'C':
        return 2;
      case 'D':
        return 3;
      default:
        return -1;
    }
  }

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  bool _loading = false;
  bool isDarkTheme = false;

  final List<Map<String, String>> _messages = [];
  String? chatId; // 🔥 Firestore doc ID for current chat

  // Save new chat in Firestore with first user question
  Future<void> _startNewChat(String firstQuestion) async {
    final doc = await FirebaseFirestore.instance.collection("chats").add({
      'title': firstQuestion,
      'messages': [
        {"role": "user", "text": firstQuestion},
      ],
      'createdAt': FieldValue.serverTimestamp(),
    });
    chatId = doc.id;
  }

  // Append new message to Firestore
  Future<void> _addMessageToChat(Map<String, String> msg) async {
    if (chatId == null) return;
    await FirebaseFirestore.instance.collection("chats").doc(chatId).update({
      'messages': FieldValue.arrayUnion([msg]),
    });
  }

  Future<void> _askGemini(String question) async {
    setState(() {
      _loading = true;
      _messages.add({"role": "user", "text": question});
    });

    // 🔥 Save to Firestore
    if (_messages.length == 1) {
      await _startNewChat(question);
    } else {
      await _addMessageToChat({"role": "user", "text": question});
    }

    const apiKey =
        "AIzaSyDaxeAL1kWIyQAWBbtbWVNQXOi-MXmujSk"; // replace your key
    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=$apiKey',
    );

    final headers = {"Content-Type": "application/json"};
    final body = jsonEncode({
      "contents": [
        {
          "parts": [
            {"text": question},
          ],
        },
      ],
    });

    try {
      final response = await http.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final parts = data['candidates']?[0]?['content']?['parts'] as List?;
        final text =
            parts?.map((p) => p['text']).join(" ") ?? 'No answer found.';

        setState(() {
          _messages.add({"role": "bot", "text": text});
        });

        // 🔥 Save bot reply
        await _addMessageToChat({"role": "bot", "text": text});
      } else {
        final errorText = "Error ${response.statusCode}: ${response.body}";
        setState(() {
          _messages.add({"role": "bot", "text": errorText});
        });
        await _addMessageToChat({"role": "bot", "text": errorText});
      }
    } catch (e) {
      setState(() {
        _messages.add({"role": "bot", "text": "Error: $e"});
      });
      await _addMessageToChat({"role": "bot", "text": "Error: $e"});
    } finally {
      setState(() {
        _loading = false;
      });

      Future.delayed(const Duration(milliseconds: 100), () {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color appBarTextColor = isDarkTheme
        ? const Color.fromARGB(255, 231, 210, 210)
        : Colors.black;

    final Color inputTextColor = isDarkTheme ? Colors.white : Colors.black;

    final Color appBarColor = isDarkTheme
        ? const Color.fromARGB(
            255,
            123,
            97,
            175,
          ) // dark version of light purple
        : const Color.fromARGB(255, 173, 143, 232);

    final Color backgroundColor = isDarkTheme
        ? const Color.fromARGB(255, 35, 27, 45) // deep muted purple background
        : const Color.fromARGB(255, 220, 192, 249);

    final Color userBubbleColor = isDarkTheme
        ? const Color.fromARGB(
            255,
            173,
            143,
            232,
          ) // same family as light purple
        : Colors.purple;

    final Color botBubbleColor = isDarkTheme
        ? const Color.fromARGB(255, 123, 97, 175) // softer purple for bot reply
        : const Color.fromARGB(255, 203, 146, 231);

    final Color inputBgColor = isDarkTheme
        ? const Color.fromARGB(255, 45, 35, 60) // subtle dark input box
        : Colors.white;

    final Color askButtonColor = isDarkTheme
        ? const Color.fromARGB(255, 173, 143, 232) // consistent with bubbles
        : Colors.purple;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: appBarColor,
        elevation: 0,
        leading: Icon(Icons.flutter_dash, color: appBarTextColor),
        title: Text("FlutterMate", style: TextStyle(color: appBarTextColor)),
        actions: [
          IconButton(
            icon: Icon(Icons.add, color: appBarTextColor),
            tooltip: "New Chat",
            onPressed: () {
              setState(() {
                _messages.clear();
                chatId = null; // 🔥 reset Firestore session
              });
            },
          ),
          const SizedBox(width: 12),
          IconButton(
            icon: Icon(Icons.history_edu_rounded, color: appBarTextColor),
            tooltip: "History",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HistoryPage()),
              );
            },
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final msg = _messages[index];
                  final isUser = msg["role"] == "user";
                  return Align(
                    alignment: isUser
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isUser ? userBubbleColor : botBubbleColor,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: MarkdownBody(
                        data: msg["text"] ?? "",
                        styleSheet: MarkdownStyleSheet(
                          p: TextStyle(
                            fontSize: 16,
                            color: inputTextColor,
                            fontWeight: FontWeight.w400,
                          ),
                          strong: TextStyle(
                            fontSize: 16,
                            color: inputTextColor,
                            fontWeight: FontWeight.bold, // ✅ real bold
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: inputBgColor,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.purple.withOpacity(0.08),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _controller,
                        style: TextStyle(color: inputTextColor),
                        decoration: InputDecoration(
                          hintText: "Ask a question",
                          hintStyle: TextStyle(
                            color: inputTextColor.withOpacity(0.6),
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                        ),
                        onSubmitted: (value) {
                          if (value.trim().isNotEmpty) {
                            _askGemini(value.trim());
                            _controller.clear();
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: askButtonColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                      ),
                      onPressed: _loading
                          ? null
                          : () {
                              final q = _controller.text.trim();
                              if (q.isNotEmpty) {
                                _askGemini(q);
                                _controller.clear();
                              }
                            },
                      child: _loading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text(
                              "Ask",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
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
    );
  }
}
