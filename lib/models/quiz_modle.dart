class QuizQuestion {
  final String question;
  final List<String> options; // ✅ correct answer always at index 0
  final int level; // 1 = Easy, 2 = Intermediate, 3 = Hard, 4 = AI Generated
  final String topic; // Dart, Flutter, Firebase
  final bool isAIGenerated; // Flag to identify AI-generated questions

  QuizQuestion({
    required this.question,
    required this.options,
    required this.level,
    required this.topic,
    this.isAIGenerated = false,
  });

  // Shuffle options when showing to user
  List<String> getShuffledOptions() {
    final shuffled = List<String>.from(options);
    shuffled.shuffle();
    return shuffled;
  }
}