import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:learn_flutter_with_ai/models/module_modle.dart';

final flutterModules = [

  // -------------------- FLUTTER BASICS --------------------
  Module(
    title: "Flutter Basics",
    lessons: [
      Lesson(
        title: "What is Flutter?",
        blocks: [
          LessonBlock(type: "text", content: "Flutter is Google’s open-source UI toolkit for building natively compiled applications for mobile, web, and desktop from a single codebase. It uses the Dart programming language."),
          LessonBlock(type: "image", content: "assets/flutter_logo.png"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=nHnx5OI3Ybs"),
        ],
      ),
      Lesson(
        title: "Setup Flutter",
        blocks: [
          LessonBlock(type: "text", content: "Steps to install Flutter on your system:\n1. Download Flutter SDK.\n2. Extract and add Flutter to PATH.\n3. Run 'flutter doctor' to verify installation.\n4. Install Android Studio or VS Code with Flutter extensions.\n5. Setup an emulator or connect a device."),
          LessonBlock(type: "code", content: "# Run in terminal:\nflutter doctor\nflutter create my_app\nflutter run"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=mMeQhLGD-og"),
        ],
      ),
      Lesson(
        title: "First Flutter App",
        blocks: [
          LessonBlock(type: "text", content: "Now let’s create your first Flutter app:\n1. Run 'flutter create my_app'.\n2. Navigate to the folder.\n3. Run 'flutter run'.\nYou’ll see the default counter app running!"),
          //LessonBlock(type: "image", content: "assets/images/flutter_counter.png")
          LessonBlock(type: "code", content: "import 'package:flutter/material.dart';\n\nvoid main() => runApp(const MyApp());\n\nclass MyApp extends StatelessWidget {\n  const MyApp({super.key});\n  @override\n  Widget build(BuildContext context) {\n    return MaterialApp(\n      home: Scaffold(\n        appBar: AppBar(title: const Text(\"Hello Flutter\")),\n        body: const Center(child: Text(\"Welcome to Flutter!\")),\n      ),\n    );\n  }\n}"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=p7MkQHfVbcQ"),
        ],
      ),
      Lesson(
        title: "Hot Reload & Hot Restart",
        blocks: [
          LessonBlock(type: "text", content: "Hot Reload shows changes instantly without losing state.\nHot Restart restarts the app from scratch."),
          //LessonBlock(type: "image", content: "assets/images/hot_reload.png"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=sgPQklGe2K8"),
          //LessonBlock(type: "animation", content: "assets/animations/hot_reload.json"),
        ],
      ),
      Lesson(
        title: "Widgets Overview",
        blocks: [
          LessonBlock(type: "text", content: "Widgets are the building blocks of Flutter apps.\n- StatelessWidget → immutable.\n- StatefulWidget → dynamic and stateful."),
          //LessonBlock(type: "image", content: "assets/images/widgets.png"),
          LessonBlock(type: "code", content: "class MyWidget extends StatelessWidget {\n  @override\n  Widget build(BuildContext context) {\n    return const Text(\"This is a StatelessWidget\");\n  }\n}"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=FU2Eeizo95o"),
        ],
      ),
    ],
  ),

  // -------------------- DART BASICS --------------------
  Module(
    title: "Dart Basics",
    lessons: [
      Lesson(
        title: "Introduction to Dart",
        blocks: [
          LessonBlock(type: "text", content: "Dart is the programming language used in Flutter. It is object-oriented, type-safe, and optimized for UI."),
          LessonBlock(type: "image", content: "assets/dart_logo.png"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=NrO0CJCbYLA"),
        ],
      ),
      Lesson(
        title: "Variables & Data Types",
        blocks: [
          LessonBlock(type: "text", content: "Dart supports String, int, double, bool, List, Map, and dynamic types."),
          LessonBlock(type: "code", content: "var name = 'Flutter';\nint age = 3;\nbool isAwesome = true;"),

          //LessonBlock(type: "image", content: "assets/images/variables.png"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=ndchTCcp_Tc"),
          //LessonBlock(type: "animation", content: "assets/animations/variables.json"),
        ],
      ),
      Lesson(
        title: "Functions",
        blocks: [
          LessonBlock(type: "text", content: "Functions are reusable blocks of code.\nThey can return values and take parameters."),
          LessonBlock(type: "code", content: "int add(int a, int b) {\n  return a + b;\n}"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=xyAjf1lCX2U"),
        ],
      ),
      Lesson(
        title: "Classes & Objects",
        blocks: [
          LessonBlock(type: "text", content: "Dart is object-oriented. You can define classes and create objects."),
          LessonBlock(type: "code", content: "class Car {\n  String brand;\n  Car(this.brand);\n}\n\nvar car = Car('Tesla');"),
          //LessonBlock(type: "image", content: "assets/images/class.png"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=iffK7bIFkG8"),
        ],
      ),
    ],
  ),

  // -------------------- WIDGETS --------------------
  Module(
    title: "Widgets",
    lessons: [
      Lesson(
        title: "Stateless Widgets",
        blocks: [
          LessonBlock(type: "text", content: "Stateless widgets are immutable and don’t change."),
          //LessonBlock(type: "image", content: "assets/images/stateless.png"),
          LessonBlock(type: "code", content: "class MyWidget extends StatelessWidget {\n  @override\n  Widget build(BuildContext context) {\n    return const Text(\"Stateless Example\");\n  }\n}"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=wE7khGHVkYY"),
        ],
      ),
      Lesson(
        title: "Stateful Widgets",
        blocks: [
          LessonBlock(type: "text", content: "Stateful widgets maintain dynamic state during runtime."),
          //LessonBlock(type: "image", content: "assets/images/stateful.png"),
          LessonBlock(type: "code", content: "class CounterWidget extends StatefulWidget {\n  @override\n  _CounterWidgetState createState() => _CounterWidgetState();\n}\n\nclass _CounterWidgetState extends State<CounterWidget> {\n  int count = 0;\n\n  @override\n  Widget build(BuildContext context) {\n    return ElevatedButton(\n      onPressed: () => setState(() => count++),\n      child: Text(\"Count: $count\"),\n    );\n  }\n}"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=AqCMFXEmf3w"),
        ],
      ),
      Lesson(
        title: "Common Widgets",
        blocks: [
          LessonBlock(type: "text", content: "Common widgets: Text, Container, Row, Column, Image, Button, ListView."),
          //LessonBlock(type: "image", content: "assets/images/common_widgets.png"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=WOvj84xq_fc"),
        ],
      ),
    ],
  ),

  // -------------------- LAYOUTS --------------------
  Module(
    title: "Layouts",
    lessons: [
      Lesson(
        title: "Row & Column",
        blocks: [
          LessonBlock(type: "text", content: "Row arranges horizontally, Column arranges vertically."),
          LessonBlock(type: "code", content: "Row(\n  children: [Text(\"A\"), Text(\"B\")],\n);"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=YhOSXAAPcsA"),
        ],
      ),
      Lesson(
        title: "Container & Padding",
        blocks: [
          LessonBlock(type: "text", content: "Container is a box model with styling and layout options."),
          LessonBlock(type: "code", content: "Container(\n  padding: EdgeInsets.all(8),\n  child: Text(\"Hello\"),\n);"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=4fBp7R8SvEc"),
        ],
      ),
      Lesson(
        title: "Stack & Positioned",
        blocks: [
          LessonBlock(type: "text", content: "Stack places widgets on top of each other."),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=81jLSAqQIY0"),
        ],
      ),
      Lesson(
        title: "ListView & GridView",
        blocks: [
          LessonBlock(type: "text", content: "ListView = scrollable lists, GridView = 2D scrollable grids."),
          //LessonBlock(type: "image", content: "assets/images/listview.png"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=-VMrCs8kgR8"),
        ],
      ),
    ],
  ),

  // -------------------- NAVIGATION --------------------
  Module(
    title: "Navigation & Routing",
    lessons: [
      Lesson(
        title: "Navigator Basics",
        blocks: [
          LessonBlock(type: "text", content: "Navigator lets you move between screens."),
          LessonBlock(type: "code", content: "Navigator.push(\n  context,\n  MaterialPageRoute(builder: (_) => NextPage()),\n);"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=C6nTXjQFVKI"),
        ],
      ),
      Lesson(
        title: "Named Routes",
        blocks: [
          LessonBlock(type: "text", content: "Define routes in MaterialApp and navigate with pushNamed."),
          LessonBlock(type: "code", content: "Navigator.pushNamed(context, '/profile');"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=bClwQiq4GVQ"),
        ],
      ),
      Lesson(
        title: "Passing Data",
        blocks: [
          LessonBlock(type: "text", content: "You can pass arguments between screens."),
          LessonBlock(type: "code", content: "Navigator.push(\n  context,\n  MaterialPageRoute(builder: (_) => DetailPage(data: 'Hello')),\n);"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=l3KnuUmlr-w"),
        ],
      ),
    ],
  ),

  // -------------------- STATE MANAGEMENT --------------------
  Module(
    title: "State Management",
    lessons: [
      Lesson(
        title: "setState()",
        blocks: [
          LessonBlock(type: "text", content: "setState updates local widget state."),
          LessonBlock(type: "code", content: "setState(() {\n  counter++;\n});"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=jpxZro5TnGk"),
        ],
      ),
      Lesson(
        title: "Provider",
        blocks: [
          LessonBlock(type: "text", content: "Provider manages app-wide state using ChangeNotifier."),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=uQuxrZE2dqA"),
        ],
      ),
      Lesson(
        title: "Riverpod",
        blocks: [
          LessonBlock(type: "text", content: "Riverpod is a modern state management library."),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=7Cp1GlmHTGE"),
        ],
      ),
    ],
  ),

  // -------------------- FIREBASE --------------------
  Module(
    title: "Firebase",
    lessons: [
      Lesson(
        title: "Setup Firebase",
        blocks: [
          LessonBlock(type: "text", content: "Steps to add Firebase project & SDK."),
          //LessonBlock(type: "image", content: "assets/images/firebase_setup.png"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=T6B6sj6ZfqU"),
        ],
      ),
      Lesson(
        title: "Authentication",
        blocks: [
          LessonBlock(type: "text", content: "Firebase Auth supports email/password, Google, Facebook, etc."),
          LessonBlock(type: "code", content: "FirebaseAuth.instance.signInWithEmailAndPassword(\n  email: \"test@gmail.com\",\n  password: \"123456\",\n);"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=rWamixHIKmQ"),
        ],
      ),
      Lesson(
        title: "Realtime Database",
        blocks: [
          LessonBlock(type: "text", content: "Stores JSON tree-like data."),
          LessonBlock(type: "code", content: "FirebaseDatabase.instance.ref('users').set({\n  'name': 'John'\n});"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=pioTvtt3O3I"),
        ],
      ),
      Lesson(
        title: "Firestore",
        blocks: [
          LessonBlock(type: "text", content: "Scalable NoSQL database for apps."),
          LessonBlock(type: "code", content: "FirebaseFirestore.instance\n  .collection('users')\n  .add({'name': 'John'});"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=pXH_sfXtThk"),
        ],
      ),
    ],
  ),

  // -------------------- ADVANCED FLUTTER --------------------
  Module(
    title: "Advanced Flutter",
    lessons: [
      Lesson(
        title: "Animations",
        blocks: [
          LessonBlock(type: "text", content: "Flutter has AnimationController & Hero animations."),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=pv4NhV86ZKg"),
        ],
      ),
      Lesson(
        title: "Custom Widgets",
        blocks: [
          LessonBlock(type: "text", content: "You can build reusable widgets."),
          LessonBlock(type: "code", content: "class CustomButton extends StatelessWidget {\n  final String label;\n  CustomButton(this.label);\n\n  @override\n  Widget build(BuildContext context) {\n    return ElevatedButton(\n      onPressed: () {},\n      child: Text(label),\n    );\n  }\n}"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=HuD3Yx_QdCY"),
        ],
      ),
      Lesson(
        title: "Networking",
        blocks: [
          LessonBlock(type: "text", content: "Fetch data from APIs using http/dio."),
          LessonBlock(type: "code", content: "final response = await http.get(Uri.parse(\"https://api.example.com\"));"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=VEwG1pWThyM"),
        ],
      ),
    ],
  ),

  // -------------------- TESTING & DEPLOYMENT --------------------
  Module(
    title: "Testing & Deployment",
    lessons: [
      Lesson(
        title: "Testing in Flutter",
        blocks: [
          LessonBlock(type: "text", content: "Flutter supports unit, widget, and integration tests."),
          LessonBlock(type: "code", content: "flutter test"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=RDY6UYh-nyg"),
        ],
      ),
      Lesson(
        title: "Building APK & IPA",
        blocks: [
          LessonBlock(type: "text", content: "Build release versions for Android & iOS."),
          LessonBlock(type: "code", content: "flutter build apk --release\nflutter build ios --release"),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=Ac-3bT0YXVo"),
        ],
      ),
      Lesson(
        title: "Publishing App",
        blocks: [
          LessonBlock(type: "text", content: "Upload to Play Store or App Store."),
          LessonBlock(type: "video", content: "https://www.youtube.com/watch?v=f-BCtQWfWJ8"),
        ],
      ),
    ],
  ),
];
