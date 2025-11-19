// lib/screens/recording_screen.dart

import 'package:flutter/material.dart';
import '../constants.dart';

// ─────────────────────────────────────────────
// 6-C. 녹음 화면 (수정됨: 대화 기록 표시)
// ─────────────────────────────────────────────
class RecordingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // 1. ChatScreen에서 보낸 대화 기록(arguments)을 가져옵니다.
    // 데이터가 없으면 빈 리스트로 처리합니다.
    final List<String> messages =
        ModalRoute.of(context)?.settings.arguments as List<String>? ?? [];

    return SafeArea(
      child: Scaffold(
        backgroundColor: kBgColor,
        appBar: AppBar(
          title: const Text('Recording'),
        ),
        body: Column(
          children: [
            // 2. 상단 영역: 대화 기록 보여주기
            Expanded(
              flex: 4, // 화면의 40% 정도 차지 (조절 가능)
              child: Container(
                color: kBgColor, // 배경색
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: ListView.builder(
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    return _buildUserBubble(messages[index]);
                  },
                ),
              ),
            ),

            // 구분선 (선택 사항)
            const Divider(height: 1, thickness: 1, color: Colors.grey),

            // 3. 하단 영역: 녹음 UI
            Expanded(
              flex: 6, // 화면의 60% 정도 차지
              child: Container(
                width: double.infinity, // 가로 꽉 차게
                color: Colors.white,    // 녹음 영역 배경 구분
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // 안내 멘트
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: kSoftGreen,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Text(
                        '말씀 하시는 내용을 듣고 있어요...',
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 30),

                    // 마이크 아이콘 애니메이션 영역
                    Container(
                      padding: const EdgeInsets.all(26),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.25),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.mic,
                          color: Colors.white, size: 56),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Recording...',
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      '00:00',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    const Spacer(),

                    // 녹음 중지/완료 버튼
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            vertical: 14, horizontal: 40),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text('녹음 중지'),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ChatScreen과 동일한 스타일의 말풍선 위젯
  Widget _buildUserBubble(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: kMainGreen, // constants.dart에 정의된 색상
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Text(
                text,
                style: const TextStyle(color: Colors.white, fontSize: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}