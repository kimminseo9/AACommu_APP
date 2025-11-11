// lib/screens/chat_screen.dart

import 'package:flutter/material.dart';
import '../constants.dart';

// ─────────────────────────────────────────────
// 4. Message / 채팅 화면
// ─────────────────────────────────────────────
class ChatScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: kBgColor,
        appBar: AppBar(
          title: const Text(
            'Compose Coffee',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 말풍선
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Text('원하는 단어를 선택해주세요.'),
              ),
              const SizedBox(height: 18),
              // 추천 버튼들 (Wrap)
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _buildSuggestionChip('안녕하세요'),
                  _buildSuggestionChip('아이스 아메리카노'),
                  _buildSuggestionChip('한 잔 주세요'),
                  _buildSuggestionChip('감사합니다'),
                ],
              ),
              const Spacer(),
              // 마이크 버튼
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/recording');
                  },
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.mic,
                      size: 40,
                      color: Colors.deepPurple,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 22),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuggestionChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: kSoftGreen,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text),
    );
  }
}