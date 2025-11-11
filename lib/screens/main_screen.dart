// lib/screens/main_screen.dart

import 'package:flutter/material.dart';
import '../constants.dart';
import 'home_screen.dart';
import 'chat_screen.dart';
import 'map_screen.dart';

// ─────────────────────────────────────────────
// 2. 메인 화면 (하단 탭 3개 + 커스텀 네비게이션 바)
// ─────────────────────────────────────────────
class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  late final List<Widget> _widgetOptions;

  @override
  void initState() {
    super.initState();
    _widgetOptions = <Widget>[
      HomeScreen(),
      ChatScreen(),
      MapScreen(onSwitchToChat: () => _onItemTapped(1)),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      backgroundColor: kBgColor,
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Container(
          height: 70,
          decoration: BoxDecoration(
            color: kMainGreen,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildNavItem(Icons.home, 'Home', 0),
              _buildNavItem(Icons.message, 'Message', 1, isCenter: true),
              _buildNavItem(Icons.gps_fixed, 'GPS', 2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index,
      {bool isCenter = false}) {
    final bool isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: isCenter ? 44 : 32,
            height: isCenter ? 44 : 32,
            decoration: BoxDecoration(
              color: isSelected ? Colors.white : kMainGreenDark,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: isCenter ? 26 : 20,
              color: isSelected ? kMainGreen : Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: Colors.white.withOpacity(isSelected ? 1 : 0.8),
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}