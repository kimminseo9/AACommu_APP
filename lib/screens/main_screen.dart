// lib/screens/main_screen.dart

import 'package:flutter/material.dart';
import '../constants.dart';
import 'home_screen.dart';
import 'chat_screen.dart';
import 'map_screen.dart';

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // [NEW] 현재 선택된 장소 이름 (기본값: Compose Coffee)
  String _currentLocation = 'Compose Coffee';

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // [NEW] 장소를 변경하고 채팅 탭(인덱스 1)으로 이동하는 함수
  void _updateLocationAndSwitchToChat(String newLocation) {
    setState(() {
      _currentLocation = newLocation; // 장소 이름 변경
      _selectedIndex = 1;             // 채팅 탭으로 이동
    });
  }

  @override
  Widget build(BuildContext context) {
    // [중요] setState가 호출될 때마다 화면을 갱신하기 위해
    // _widgetOptions를 build 메서드 안으로 가져왔습니다.
    final List<Widget> _widgetOptions = <Widget>[
      HomeScreen(),
      // [UPDATED] ChatScreen에 현재 장소 이름을 전달
      ChatScreen(locationName: _currentLocation),
      // [UPDATED] MapScreen에 장소 변경 함수 전달
      MapScreen(onLocationSelected: _updateLocationAndSwitchToChat),
    ];

    return Scaffold(
      // IndexedStack을 사용하면 탭 이동 시 상태가 유지됩니다.
      // 여기서는 간단하게 기존 방식(_widgetOptions.elementAt)을 유지하되,
      // ChatScreen이 갱신되도록 합니다.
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