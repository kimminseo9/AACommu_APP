// lib/constants.dart

import 'package:flutter/material.dart';

// 공통 컬러 정의
const Color kMainGreen = Color(0xFF5A7D48);
const Color kMainGreenDark = Color(0xFF35512C);
const Color kSoftGreen = Color(0xFFE6F4E5);
const Color kBgColor = Color(0xFFF4F5FF);

// ─────────────────────────────────────────────
// [NEW] 대화 기록 저장용 데이터 모델 및 전역 리스트
// ─────────────────────────────────────────────
class ChatSession {
  final String title;        // 목록에 보여질 제목
  final String date;         // 저장 날짜
  final List<String> messages; // 대화 내용 리스트

  ChatSession({
    required this.title,
    required this.date,
    required this.messages,
  });
}

// 앱 전체에서 공유할 대화 기록 리스트
List<ChatSession> globalChatHistory = [];