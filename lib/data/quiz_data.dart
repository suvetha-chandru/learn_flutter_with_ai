import 'package:learn_flutter_with_ai/models/quiz_modle.dart';

final List<QuizQuestion> quizQuestions = [
  // ---------------- Dart - Easy ----------------
  QuizQuestion(
    topic: "Dart",
    level: 1,
    question: "What type of language is Dart?",
    options: ["Object-Oriented", "Functional", "Procedural", "Scripting"],
  ),
  QuizQuestion(
    topic: "Dart",
    level: 1,
    question: "Which company developed Dart?",
    options: ["Google", "Microsoft", "Facebook", "Apple"],
  ),
  QuizQuestion(
    topic: "Dart",
    level: 1,
    question: "Which command creates a new Dart project?",
    options: ["dart create", "dart new", "dart init", "dart start"],
  ),
  QuizQuestion(
    topic: "Dart",
    level: 1,
    question: "Which keyword is used to declare a constant in Dart?",
    options: ["const", "final", "let", "static"],
  ),
  QuizQuestion(
    topic: "Dart",
    level: 1,
    question: "What is the default value of an uninitialized variable in Dart?",
    options: ["null", "0", "false", "empty string"],
  ),
  QuizQuestion(
    topic: "Dart",
    level: 1,
    question: "Which file extension is used for Dart files?",
    options: [".dart", ".drt", ".dt", ".dartlang"],
  ),
  QuizQuestion(
    topic: "Dart",
    level: 1,
    question: "Which command runs a Dart program?",
    options: ["dart run", "dart execute", "dart start", "dart compile"],
  ),
  QuizQuestion(
    topic: "Dart",
    level: 1,
    question: "How do you declare a variable in Dart?",
    options: ["var x = 10;", "int x = 10;", "let x = 10;", "declare x = 10;"],
  ),
  QuizQuestion(
    topic: "Dart",
    level: 1,
    question: "Which data type is used for decimal numbers?",
    options: ["double", "float", "decimal", "real"],
  ),
  QuizQuestion(
    topic: "Dart",
    level: 1,
    question: "What is Dart mainly used for?",
    options: [
      "Building Flutter apps",
      "Web design",
      "Game engines",
      "Database systems",
    ],
  ),

  // ---------------- Dart - Intermediate (10) ----------------
  QuizQuestion(
    question: "What is the difference between `final` and `const` in Dart?",
    options: [
      "const is compile-time constant, final is run-time constant",
      "Both are the same",
      "final is faster than const",
      "const values can be reassigned",
    ],
    level: 2,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "What will `int.parse('123')` return?",
    options: ["123", "‘123’", "Error", "null"],
    level: 2,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "What is a `mixin` in Dart?",
    options: [
      "A way to reuse class code without inheritance",
      "A type of constructor",
      "A Dart package",
      "A built-in collection",
    ],
    level: 2,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "Which operator is used for null-aware assignment?",
    options: ["??=", "??", "?.", "=>"],
    level: 2,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "What does the `late` keyword do in Dart?",
    options: [
      "Delays initialization until first use",
      "Runs code at midnight",
      "Marks variable as nullable",
      "Optimizes performance",
    ],
    level: 2,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "What does `async*` function return?",
    options: ["Stream", "Future", "List", "Iterable"],
    level: 2,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "Which keyword is used to implement interfaces in Dart?",
    options: ["implements", "extends", "with", "interface"],
    level: 2,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "What is the default return type of Dart functions?",
    options: ["dynamic", "void", "int", "Object"],
    level: 2,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "Which operator is used for conditional expressions in Dart?",
    options: ["?:", "if-else", "??", "->"],
    level: 2,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "What will `5 ~/ 2` return in Dart?",
    options: ["2", "2.5", "Error", "3"],
    level: 2,
    topic: "Dart",
  ),

  // ---------------- Dart - Hard (10) ----------------
  QuizQuestion(
    question: "What is the purpose of `Isolate` in Dart?",
    options: [
      "To achieve concurrency by running code in separate memory spaces",
      "To delay function execution",
      "To reuse widgets",
      "To store state across widgets",
    ],
    level: 3,
    topic: "Dart",
  ),
  QuizQuestion(
    question:
        "Which Dart feature allows running code without blocking the main thread?",
    options: ["async/await", "synchronous functions", "for loop", "try-catch"],
    level: 3,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "What does `Future.wait` do?",
    options: [
      "Waits for multiple Futures to complete",
      "Cancels Futures",
      "Executes Futures in parallel without waiting",
      "Returns the first completed Future",
    ],
    level: 3,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "What will `List.unmodifiable([1,2,3])` allow?",
    options: [
      "Reading only",
      "Adding elements",
      "Removing elements",
      "Modifying elements",
    ],
    level: 3,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "What is a `Zone` in Dart?",
    options: [
      "An execution context for error handling and async operations",
      "A reserved keyword for memory allocation",
      "A Flutter widget",
      "A Dart compiler directive",
    ],
    level: 3,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "Which Dart keyword prevents subclassing?",
    options: ["sealed", "final", "const", "static"],
    level: 3,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "Which of these is true about `factory` constructors?",
    options: [
      "They can return existing instances instead of creating new ones",
      "They always create a new instance",
      "They must be async",
      "They are private by default",
    ],
    level: 3,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "What does `StreamTransformer` do?",
    options: [
      "Transforms data events of a stream",
      "Stores data temporarily",
      "Stops streams from completing",
      "Combines two streams",
    ],
    level: 3,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "Which Dart feature is used for pattern matching?",
    options: [
      "switch expressions with patterns",
      "if-else statements",
      "try-catch",
      "mixins",
    ],
    level: 3,
    topic: "Dart",
  ),
  QuizQuestion(
    question: "What happens if you call `await` inside a non-async function?",
    options: [
      "Compilation error",
      "It works normally",
      "It blocks the thread",
      "It runs synchronously",
    ],
    level: 3,
    topic: "Dart",
  ),

  // ---------------- Flutter - Easy (10) ----------------
  QuizQuestion(
    question: "Which function is the entry point of every Flutter app?",
    options: ["main()", "run()", "startApp()", "initApp()"],
    level: 1,
    topic: "Flutter",
  ),
  QuizQuestion(
    question:
        "Which widget is used for layouts with multiple children in a row?",
    options: ["Row", "Column", "Stack", "ListView"],
    level: 1,
    topic: "Flutter",
  ),
  QuizQuestion(
    question:
        "Which widget is used for layouts with multiple children in a column?",
    options: ["Column", "Row", "Stack", "GridView"],
    level: 1,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "What widget is used for scrolling?",
    options: ["ListView", "Row", "SizedBox", "Container"],
    level: 1,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "Which widget is immutable and cannot change once built?",
    options: [
      "StatelessWidget",
      "StatefulWidget",
      "InheritedWidget",
      "Container",
    ],
    level: 1,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "Which widget holds mutable state?",
    options: ["StatefulWidget", "StatelessWidget", "Row", "Column"],
    level: 1,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "Which function is used to rebuild UI in Flutter?",
    options: ["setState()", "build()", "repaint()", "refresh()"],
    level: 1,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "What is the root widget of most Flutter apps?",
    options: ["MaterialApp", "Scaffold", "Container", "AppBar"],
    level: 1,
    topic: "Flutter",
  ),
  QuizQuestion(
    question:
        "Which widget is commonly used for app structure and UI scaffolding?",
    options: ["Scaffold", "AppBar", "MaterialApp", "Container"],
    level: 1,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "What does `hot reload` do?",
    options: [
      "Updates code changes instantly without losing state",
      "Restarts the app",
      "Deletes app cache",
      "Closes the IDE",
    ],
    level: 1,
    topic: "Flutter",
  ),

  // ---------------- Flutter - Intermediate (10) ----------------
  QuizQuestion(
    question: "Which widget allows overlapping of children?",
    options: ["Stack", "Column", "Row", "ListView"],
    level: 2,
    topic: "Flutter",
  ),
  QuizQuestion(
    question:
        "What is the difference between `Navigator.push` and `Navigator.pushReplacement`?",
    options: [
      "push adds a new route, pushReplacement replaces the current route",
      "Both do the same",
      "push closes app, pushReplacement restarts app",
      "push is for dialogs only",
    ],
    level: 2,
    topic: "Flutter",
  ),
  QuizQuestion(
    question:
        "Which lifecycle method is called only once when a StatefulWidget is inserted?",
    options: ["initState()", "dispose()", "build()", "setState()"],
    level: 2,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "Which widget is used for lazy loading of large lists?",
    options: ["ListView.builder", "GridView", "Row", "Column"],
    level: 2,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "Which state management approach is built into Flutter?",
    options: ["InheritedWidget", "Provider", "Riverpod", "Bloc"],
    level: 2,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "Which widget provides constraints to its child?",
    options: ["ConstrainedBox", "Row", "Column", "Stack"],
    level: 2,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "Which function is called when a widget is removed permanently?",
    options: ["dispose()", "initState()", "setState()", "deactivate()"],
    level: 2,
    topic: "Flutter",
  ),
  QuizQuestion(
    question:
        "Which widget is used to make items scrollable horizontally or vertically?",
    options: ["SingleChildScrollView", "Stack", "Row", "Column"],
    level: 2,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "Which widget allows flexible space allocation in Row/Column?",
    options: ["Expanded", "Flexible", "SizedBox", "Padding"],
    level: 2,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "What is the purpose of the `GlobalKey` in Flutter?",
    options: [
      "To uniquely identify widgets and preserve their state",
      "To generate unique IDs",
      "To lock widgets",
      "To style widgets",
    ],
    level: 2,
    topic: "Flutter",
  ),

  // ---------------- Flutter - Hard (10) ----------------
  QuizQuestion(
    question: "What does the `Ticker` class do in Flutter?",
    options: [
      "Provides frame callbacks for animations",
      "Stores time zones",
      "Keeps track of widget keys",
      "Manages hot reload",
    ],
    level: 3,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "What is the purpose of `RepaintBoundary`?",
    options: [
      "To isolate widget redraws and improve performance",
      "To rebuild entire UI",
      "To control gestures",
      "To style widgets",
    ],
    level: 3,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "Which Flutter rendering layer paints directly onto the screen?",
    options: [
      "Raster layer",
      "Widget layer",
      "Element tree",
      "RenderObject tree",
    ],
    level: 3,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "What is the difference between `BuildContext` and `Element`?",
    options: [
      "BuildContext is a handle to widget location, Element is the actual instantiation",
      "They are the same",
      "BuildContext is for styling, Element is for layout",
      "Element is only for keys",
    ],
    level: 3,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "What does `AutomaticKeepAliveClientMixin` do?",
    options: [
      "Keeps a widget alive in memory when using tabs or PageView",
      "Caches images automatically",
      "Locks app in background",
      "Forces hot reload to keep data",
    ],
    level: 3,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "What is the purpose of `RenderBox` in Flutter?",
    options: [
      "Base class for layout and painting of box widgets",
      "Handles gestures",
      "Stores themes",
      "Controls routing",
    ],
    level: 3,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "Which widget helps reduce widget rebuilds using caching?",
    options: [
      "ValueListenableBuilder",
      "FutureBuilder",
      "StreamBuilder",
      "ListView.builder",
    ],
    level: 3,
    topic: "Flutter",
  ),
  QuizQuestion(
    question:
        "What is the difference between `StatefulWidget`'s `createState` and `build`?",
    options: [
      "createState creates the mutable state object, build renders the widget",
      "Both render widgets",
      "createState runs every rebuild",
      "build initializes variables",
    ],
    level: 3,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "What is the purpose of the `Element` tree?",
    options: [
      "Manages the connection between widgets and RenderObjects",
      "Stores widget colors",
      "Manages animations",
      "Handles app lifecycle",
    ],
    level: 3,
    topic: "Flutter",
  ),
  QuizQuestion(
    question: "Which widget defers widget creation until visible on screen?",
    options: ["ListView.builder", "Column", "GridView.count", "Stack"],
    level: 3,
    topic: "Flutter",
  ),

  // ---------------- Firebase - Easy (10) ----------------
  QuizQuestion(
    question: "What type of database is Firebase Realtime Database?",
    options: ["NoSQL", "SQL", "Graph", "Relational"],
    level: 1,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "Which Firebase service is used for authentication?",
    options: [
      "Firebase Auth",
      "Firestore",
      "Realtime Database",
      "Firebase Hosting",
    ],
    level: 1,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "Which Firebase service is used for file storage?",
    options: ["Firebase Storage", "Firestore", "Hosting", "Auth"],
    level: 1,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "Which Firebase service is used for hosting web apps?",
    options: ["Firebase Hosting", "Firestore", "Auth", "Analytics"],
    level: 1,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "Which Firebase service provides push notifications?",
    options: ["Firebase Cloud Messaging", "Firestore", "Auth", "Functions"],
    level: 1,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "What is the maximum free storage in Firebase Hosting?",
    options: ["1 GB", "10 GB", "5 GB", "Unlimited"],
    level: 1,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "Firebase SDKs are available for which platforms?",
    options: ["iOS, Android, Web", "Only Android", "Only Web", "Only iOS"],
    level: 1,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "Which Firebase service is used for serverless backend code?",
    options: ["Cloud Functions", "Hosting", "Auth", "Firestore"],
    level: 1,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "Which Firebase product is best for analytics?",
    options: [
      "Google Analytics for Firebase",
      "Realtime DB",
      "Firestore",
      "Crashlytics",
    ],
    level: 1,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "Which Firebase service detects app crashes?",
    options: ["Crashlytics", "Hosting", "Firestore", "Storage"],
    level: 1,
    topic: "Firebase",
  ),

  // ---------------- Firebase - Intermediate (10) ----------------
  QuizQuestion(
    question:
        "What is the main difference between Firestore and Realtime Database?",
    options: [
      "Firestore is document-based, Realtime DB is JSON tree-based",
      "Both are identical",
      "Realtime DB is newer",
      "Firestore cannot scale",
    ],
    level: 2,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "Which Firebase service supports offline persistence by default?",
    options: ["Firestore", "Realtime DB", "Storage", "Auth"],
    level: 2,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "Which rule in Firebase secures database access?",
    options: ["Security Rules", "Permissions", "Constraints", "User roles"],
    level: 2,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "Which Firebase tool helps monitor app performance?",
    options: ["Performance Monitoring", "Crashlytics", "Analytics", "Hosting"],
    level: 2,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "What does Firebase Dynamic Links allow?",
    options: [
      "Deep linking across platforms",
      "Push notifications",
      "Realtime database syncing",
      "Automatic backups",
    ],
    level: 2,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "Which Firebase service is used for A/B testing?",
    options: ["Remote Config", "Firestore", "Auth", "Hosting"],
    level: 2,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "Which Firebase plan removes limits on usage?",
    options: ["Blaze", "Free Spark", "Essentials", "Standard"],
    level: 2,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "Which Firebase product can be used for ML models?",
    options: ["ML Kit", "Firestore", "Auth", "Hosting"],
    level: 2,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "Which Firebase feature lets you deploy static websites?",
    options: ["Hosting", "Storage", "Remote Config", "Auth"],
    level: 2,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "What does Firebase Crashlytics primarily help with?",
    options: [
      "Real-time crash reporting",
      "Database management",
      "User authentication",
      "Deploying web apps",
    ],
    level: 2,
    topic: "Firebase",
  ),

  // ---------------- Firebase - Hard (10) ----------------
  QuizQuestion(
    question: "How does Firestore achieve strong consistency across regions?",
    options: [
      "Multi-region replication with consensus",
      "Single master writes",
      "Local caching only",
      "By limiting writes",
    ],
    level: 3,
    topic: "Firebase",
  ),
  QuizQuestion(
    question:
        "Which write operation in Firestore guarantees no overwrite if a document exists?",
    options: ["set with merge", "update", "delete", "transaction"],
    level: 3,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "What is the maximum document size allowed in Firestore?",
    options: ["1 MB", "10 MB", "256 KB", "5 MB"],
    level: 3,
    topic: "Firebase",
  ),
  QuizQuestion(
    question:
        "Which Firebase tool allows linking multiple Firebase projects to a single app?",
    options: [
      "Firebase App Distribution",
      "Firebase App Check",
      "Firebase Project Linking",
      "Firebase Extensions",
    ],
    level: 3,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "What’s the main advantage of Firestore composite indexes?",
    options: [
      "Faster queries with multiple fields",
      "Data encryption",
      "Realtime updates",
      "Offline persistence",
    ],
    level: 3,
    topic: "Firebase",
  ),
  QuizQuestion(
    question:
        "Which Firebase feature protects backend resources with attestation?",
    options: ["App Check", "Auth", "Remote Config", "Crashlytics"],
    level: 3,
    topic: "Firebase",
  ),
  QuizQuestion(
    question: "In Realtime Database, how do you prevent hot spots?",
    options: [
      "Use push() IDs",
      "Use sequential numeric keys",
      "Disable sharding",
      "Reduce data size",
    ],
    level: 3,
    topic: "Firebase",
  ),
  QuizQuestion(
    question:
        "Which Firebase product supports custom machine learning models on-device?",
    options: [
      "ML Kit",
      "Crashlytics",
      "Remote Config",
      "Performance Monitoring",
    ],
    level: 3,
    topic: "Firebase",
  ),
  QuizQuestion(
    question:
        "What is the recommended way to structure data in Realtime Database for scalability?",
    options: [
      "Flat, shallow structure",
      "Deep nested JSON",
      "Single huge array",
      "Multiple root nodes",
    ],
    level: 3,
    topic: "Firebase",
  ),
  QuizQuestion(
    question:
        "What happens if Firestore exceeds write limits of 10,000 writes per second to a collection?",
    options: [
      "Writes are throttled",
      "Writes are automatically retried",
      "Data loss occurs",
      "Indexes are deleted",
    ],
    level: 3,
    topic: "Firebase",
  ),
];
