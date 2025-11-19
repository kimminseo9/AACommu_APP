// lib/screens/map_confirm_screen.dart

import 'package:flutter/material.dart';
import '../constants.dart';

class MapConfirmScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // [UPDATED] MapScreen에서 보낸 장소 이름을 받습니다.
    final String locationName = ModalRoute.of(context)?.settings.arguments as String? ?? '장소 정보 없음';

    return SafeArea(
      child: Scaffold(
        backgroundColor: kBgColor,
        appBar: AppBar(title: const Text('위치 확인')),
        body: Stack(
          children: [
            Container(
              color: Colors.grey[300],
              child: Center(
                child: Text(
                  '[지도 영역]\n$locationName', // 지도에도 임시 표시
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, color: Colors.grey[600]),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 280,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.25), blurRadius: 12, offset: const Offset(0, -2))],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const Text(
                      '아래 장소가 맞다면 확인 버튼을 눌러주세요',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                      child: ListTile(
                        leading: const Icon(Icons.store, color: Colors.brown, size: 30),
                        // [UPDATED] 전달받은 장소 이름을 표시
                        title: Text(locationName, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: const Text('위치가 정확한지 확인해주세요.'),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context, false); // 취소
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                          ),
                          child: const Text('아니오'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            // [UPDATED] 확인 시 true 리턴
                            Navigator.pop(context, true);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kMainGreen,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                          ),
                          child: const Text('예'),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}