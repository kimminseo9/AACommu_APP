// lib/screens/chat_screen.dart

import 'package:flutter/material.dart';
import '../constants.dart';

// ─────────────────────────────────────────────
// 4. Message / 채팅 화면
// ─────────────────────────────────────────────
class ChatScreen extends StatefulWidget {
  // MainScreen에서 전달받은 장소 이름 (예: Compose Coffee, STARBUCKS)
  final String locationName;

  const ChatScreen({Key? key, required this.locationName}) : super(key: key);

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  // 1. 현재 구성 중인 문장
  String _constructedSentence = '';

  // 2. 완성된 문장들의 기록
  final List<String> _completedMessages = [];

  // ─────────────────────────────────────────────
  // [NEW] 장소별 추천 단어 리스트 반환 함수
  // ─────────────────────────────────────────────
  List<String> _getMenuItems() {
    // 장소 이름에 'STARBUCKS'가 포함되어 있으면 스타벅스 메뉴 리턴
    if (widget.locationName.toUpperCase().contains('STARBUCKS')) {
      return [
        '안녕하세요',
        '아이스 카페라떼',
        '그란데 사이즈',
        '저지방 우유로 변경',
        '먹고 갈게요',
        '감사합니다',
      ];
    }
    // 그 외(기본값, Compose Coffee 등)
    return [
      '안녕하세요',
      '아이스 아메리카노',
      '벤티 사이즈',
      '한 잔 주세요',
      '포장해 갈게요',
      '감사합니다',
    ];
  }

  // [로직 1] 단어 추가
  void _onChipTapped(String word) {
    setState(() {
      _constructedSentence = _constructedSentence.isEmpty
          ? word
          : '$_constructedSentence $word';
    });
  }

  // [로직 2] 문장 종료
  void _onEndSentence() {
    setState(() {
      if (_constructedSentence.isNotEmpty) {
        _completedMessages.add(_constructedSentence);
        _constructedSentence = '';
      }
    });
  }

  // [로직 3] 기타 입력 팝업
  void _showCustomInputDialog() {
    final TextEditingController _textController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('직접 단어 입력', style: TextStyle(fontWeight: FontWeight.bold)),
          content: TextField(
            controller: _textController,
            autofocus: true,
            decoration: InputDecoration(
              hintText: '단어를 입력하세요',
              filled: true,
              fillColor: kBgColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            onSubmitted: (value) {
              if (value.trim().isNotEmpty) {
                _onChipTapped(value.trim());
                Navigator.pop(context);
              }
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('취소', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                if (_textController.text.trim().isNotEmpty) {
                  _onChipTapped(_textController.text.trim());
                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: kMainGreen),
              child: const Text('입력', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  // [로직 4] 대화 종료 및 저장
  void _onEndConversation() {
    final TextEditingController _titleController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('대화 종료 및 저장', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('대화 기록을 저장하시겠습니까?'),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: '제목 (선택)',
                hintText: '예: ${widget.locationName} 주문',
                filled: true,
                fillColor: kBgColor,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('취소', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                if (_completedMessages.isNotEmpty) {
                  String finalTitle = _titleController.text.trim();
                  if (finalTitle.isEmpty) {
                    finalTitle = _completedMessages.first.length > 15
                        ? '${_completedMessages.first.substring(0, 15)}...'
                        : _completedMessages.first;
                  }
                  final now = DateTime.now();
                  final dateStr = "${now.month}월 ${now.day}일 ${now.hour}:${now.minute}";

                  globalChatHistory.add(ChatSession(
                    title: finalTitle,
                    date: dateStr,
                    messages: List.from(_completedMessages),
                  ));
                }
                _constructedSentence = '';
                _completedMessages.clear();
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('대화가 저장되었습니다.')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text('종료 및 저장', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 현재 장소에 맞는 메뉴 리스트 가져오기
    final List<String> currentMenuItems = _getMenuItems();

    return SafeArea(
      child: Scaffold(
        backgroundColor: kBgColor,
        appBar: AppBar(
          // [중요] MainScreen에서 받은 locationName을 제목으로 사용
          title: Text(
            widget.locationName,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 안내 문구
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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

              // 메시지 리스트
              Expanded(
                child: ListView(
                  children: [
                    ..._completedMessages.map((msg) => _buildUserBubble(msg, isTemporary: false)),
                    if (_constructedSentence.isNotEmpty)
                      _buildUserBubble(_constructedSentence, isTemporary: true),
                  ],
                ),
              ),

              // 버튼 영역
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 18.0),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    // [1] 장소별 동적 메뉴 버튼들
                    ...currentMenuItems.map((menuText) {
                      return GestureDetector(
                        onTap: () => _onChipTapped(menuText),
                        child: _buildSuggestionChip(menuText),
                      );
                    }).toList(),

                    // [2] 고정 기능 버튼들 (기타입력, 문장종료, 대화종료)
                    GestureDetector(
                      onTap: _showCustomInputDialog,
                      child: _buildSuggestionChip('기타 입력',
                          backgroundColor: Colors.white, textColor: kMainGreenDark, hasBorder: true),
                    ),
                    GestureDetector(
                      onTap: _onEndSentence,
                      child: _buildSuggestionChip('문장 종료',
                          backgroundColor: kMainGreenDark, textColor: Colors.white),
                    ),
                    GestureDetector(
                      onTap: _onEndConversation,
                      child: _buildSuggestionChip('대화 종료',
                          backgroundColor: Colors.redAccent, textColor: Colors.white),
                    ),
                  ],
                ),
              ),

              // 녹음 버튼
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/recording', arguments: _completedMessages);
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
                    child: const Icon(Icons.mic, size: 40, color: Colors.deepPurple),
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

  // 말풍선 UI
  Widget _buildUserBubble(String text, {bool isTemporary = false}) {
    final Color bubbleColor = isTemporary ? kSoftGreen : kMainGreen;
    final Color textColor = isTemporary ? Colors.black : Colors.white;
    final Color? borderColor = isTemporary ? kMainGreen : null;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: bubbleColor,
                borderRadius: BorderRadius.circular(14),
                border: borderColor != null ? Border.all(color: borderColor, width: 1.5) : null,
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6, offset: const Offset(0, 3)),
                ],
              ),
              child: Text(
                text,
                style: TextStyle(
                    color: textColor, fontSize: 15, fontWeight: isTemporary ? FontWeight.w500 : FontWeight.normal),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 버튼(칩) UI
  Widget _buildSuggestionChip(String text,
      {Color? backgroundColor, Color? textColor, bool hasBorder = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: backgroundColor ?? kSoftGreen,
        borderRadius: BorderRadius.circular(20),
        border: hasBorder ? Border.all(color: kMainGreenDark, width: 1.5) : null,
      ),
      child: Text(
        text,
        style: TextStyle(color: textColor ?? Colors.black, fontWeight: FontWeight.w500),
      ),
    );
  }
}