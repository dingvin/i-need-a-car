import 'package:flutter/material.dart';
import 'package:ineedacar/chatbot_page.dart';
import 'package:ineedacar/home_page.dart';
import 'package:ineedacar/profile_page.dart';

class bottom_navigation extends StatefulWidget {
  const bottom_navigation({super.key});

  @override
  State<bottom_navigation> createState() => _bottom_navigationState();
}

class _bottom_navigationState extends State<bottom_navigation> {
  int _currentIndex = 0;
  final List<Widget> _bodyBuilder = [
    HomeScreen(),
    ChatBotScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Navigation
      body: _bodyBuilder[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
        items: [
          // Home
          BottomNavigationBarItem(
              icon: Icon(
                Icons.home,
                color: Colors.black,
              ),
              label: 'Home'),

          // Chatbot
          BottomNavigationBarItem(
              icon: Icon(
                Icons.message,
                color: Colors.black,
              ),
              label: 'Help'),

          // Profile
          BottomNavigationBarItem(
              icon: Icon(
                Icons.person_sharp,
                color: Colors.black,
              ),
              label: 'Profile'),
        ],
      ),
    );
  }
}
