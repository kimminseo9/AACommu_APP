// lib/screens/chat_record_screen.dart

import 'package:flutter/material.dart';
import '../constants.dart';

// ─────────────────────────────────────────────
// 6-A. 이전 대화 화면 (데이터 연동)
// ─────────────────────────────────────────────
class ChatRecordScreen extends StatefulWidget {
  @override
  _ChatRecordScreenState createState() => _ChatRecordScreenState();
}

class _ChatRecordScreenState extends State<ChatRecordScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: kBgColor,
        appBar: AppBar(
          title: const Text(
            'CHAT RECORD',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        // 데이터가 없으면 안내 문구, 있으면 리스트 표시
        body: globalChatHistory.isEmpty
            ? Center(
          child: Text(
            '저장된 대화 기록이 없습니다.',
            style: TextStyle(color: Colors.grey[500], fontSize: 16),
          ),
        )
            : ListView.builder(
          padding: const EdgeInsets.all(16),
          // 최신순으로 보여주기 위해 리스트를 뒤집어서 접근
          itemCount: globalChatHistory.length,
          itemBuilder: (context, index) {
            // 최신 데이터가 위로 오도록 인덱스 계산
            final reversedIndex = globalChatHistory.length - 1 - index;
            final session = globalChatHistory[reversedIndex];

            return _buildRecordItem(
              context,
              session: session,
            );
          },
        ),
      ),
    );
  }

  Widget _buildRecordItem(BuildContext context, {required ChatSession session}) {
    return Card(
      color: kSoftGreen,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        title: Text(
          session.title, // 첫 번째 문장을 제목으로 사용
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          session.date, // 저장 날짜
          style: TextStyle(color: Colors.grey[700], fontSize: 12),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: () {
          // 클릭 시 상세 내용 보기 팝업
          _showDetailDialog(context, session);
        },
      ),
    );
  }

  // 상세 대화 내용을 보여주는 다이얼로그
  void _showDetailDialog(BuildContext context, ChatSession session) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(session.date, style: const TextStyle(fontSize: 16)),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: session.messages.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: kMainGreen,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    session.messages[index],
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('닫기'),
            ),
          ],
        );
      },
    );
  }
}