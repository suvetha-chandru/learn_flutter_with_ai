import 'package:flutter/material.dart';
import 'package:learn_flutter_with_ai/screens/chatpage.dart';
import 'package:learn_flutter_with_ai/screens/homecontent.dart';
import 'package:learn_flutter_with_ai/screens/learn_flutter_screen.dart';
import 'package:learn_flutter_with_ai/screens/profile_page.dart';
import 'package:learn_flutter_with_ai/screens/quiz_topics_screens.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const Homecontent(),
    const LearnFlutterScreen(),
    QuizTopicScreen(),
    const ChatPage(),
    const ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color.fromARGB(255, 220, 192, 249) ,
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(255, 220, 192, 249),
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color.fromARGB(255, 70, 13, 81),
        unselectedItemColor: Color.fromARGB(255, 157, 95, 188),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),         
          BottomNavigationBarItem(icon: Icon(Icons.app_shortcut_outlined), label: "Learn"),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: "Quizzes"),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: "AI"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
