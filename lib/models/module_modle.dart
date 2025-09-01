class LessonBlock {
  final String type; // "text", "image", "video", "animation", "code"
  final String content;

  LessonBlock({required this.type, required this.content});
}

class Lesson {
  final String title;
  final List<LessonBlock> blocks;

  Lesson({
    required this.title,
    required this.blocks,
  });
}

class Module {
  final String title;
  final List<Lesson> lessons;

  Module({
    required this.title,
    required this.lessons,
  });
}
