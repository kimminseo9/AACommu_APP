// lib/main.dart

import 'package:flutter/material.dart';
import 'constants.dart';
import 'screens/main_screen.dart';
import 'screens/chat_record_screen.dart';
import 'screens/map_confirm_screen.dart';
import 'screens/recording_screen.dart';

void main() => runApp(MyApp());

// 1. 앱의 기본 설정
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AACommu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: kMainGreen,
        scaffoldBackgroundColor: kBgColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontSize: 14),
        ),
      ),
      // 페이지 경로(routes) 설정
      initialRoute: '/',
      routes: {
        '/': (context) => MainScreen(),
        '/chat_record': (context) => ChatRecordScreen(),
        '/map_confirm': (context) => MapConfirmScreen(),
        '/recording': (context) => RecordingScreen(),
      },
    );
  }
}