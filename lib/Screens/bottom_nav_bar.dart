import 'package:flutter/material.dart';
import 'package:real_estate_application/Screens/home_screen.dart';
import 'package:real_estate_application/Screens/profile_screen.dart';
import 'package:real_estate_application/Screens/start_screen2.dart';
import 'package:real_estate_application/Screens/start_screen3.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int currentIndex = 0;
  final List<Widget> screens = [
    HomeScreen(),
    StartScreen2(),
    StartScreen3(),
    ProfileScreen()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        
        selectedLabelStyle: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          height: 0.1,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          height: 0.1,
        ),
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "."),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "."),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "."),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "."),
        ],
      ),
    );
  }
}
