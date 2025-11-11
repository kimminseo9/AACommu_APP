// lib/screens/chat_record_screen.dart

import 'package:flutter/material.dart';
import '../constants.dart';

// ─────────────────────────────────────────────
// 6-A. 이전 대화 화면
// ─────────────────────────────────────────────
class ChatRecordScreen extends StatelessWidget {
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
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildRecordItem(
              context,
              title: '대화기록 1 (in compose)',
              onTap: () {},
            ),
            _buildRecordItem(
              context,
              title: '대화기록 2 (in starbucks)',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecordItem(BuildContext context,
      {required String title, required VoidCallback onTap}) {
    return Card(
      color: kSoftGreen,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}