import 'package:flutter/material.dart';

import 'package:lucky_draw_app/Core/Widgets/home_body.dart';
import 'package:lucky_draw_app/Presentation/Profile_Screen.dart';

import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ///  Bottom Nav Index
  int _selectedIndex = 0;

  /// ================= BUILD =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      /// 🔥 CHANGE SCREEN
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomeBodyWidget(
            onResultClick: () {
              setState(() {
                _selectedIndex = 1;
              });
            },
          ),
          const ResultScreen(), 
          const ProfileScreen()],
      ),

      /// ================= BOTTOM NAV =================
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.emoji_events),
            label: "Result",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
