// lib/screens/map_screen.dart

import 'package:flutter/material.dart';
import '../constants.dart';

class MapScreen extends StatelessWidget {
  // [UPDATED] 단순 콜백이 아니라 String(장소이름)을 전달받는 콜백으로 변경
  final Function(String) onLocationSelected;

  const MapScreen({Key? key, required this.onLocationSelected}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: kBgColor,
        body: Stack(
          children: [
            // 지도 영역 (이미지 대체 가능)
            Container(
              color: Colors.grey[300],
              child: Center(
                child: Text(
                  '[지도 영역]',
                  style: TextStyle(fontSize: 24, color: Colors.grey[600]),
                ),
              ),
            ),
            // 검색 바 (기존 코드 유지)
            Positioned(
              top: 16, left: 16, right: 16,
              child: Card(
                elevation: 6,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: const TextField( // const 추가
                  decoration: InputDecoration(
                    hintText: 'Busca aqui',
                    prefixIcon: Icon(Icons.search),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16),
                  ),
                ),
              ),
            ),
            // 하단 패널
            DraggableScrollableSheet(
              initialChildSize: 0.28, minChildSize: 0.2, maxChildSize: 0.5,
              builder: (BuildContext context, ScrollController scrollController) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.25), blurRadius: 12, offset: const Offset(0, -2))],
                  ),
                  child: ListView(
                    controller: scrollController,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    children: [
                      Center(
                        child: Container(
                          width: 40, height: 4, margin: const EdgeInsets.only(bottom: 14),
                          decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                      const Text(
                        '현재 계신 곳을 선택해 주세요',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 18),

                      // [버튼 1] Compose Coffee
                      _buildLocationButton(context, 'Compose Coffee'),

                      const SizedBox(height: 10),

                      // [버튼 2] STARBUCKS
                      _buildLocationButton(context, 'STARBUCKS', isPrimary: false),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // 버튼 생성 헬퍼 메서드
  Widget _buildLocationButton(BuildContext context, String locationName, {bool isPrimary = true}) {
    return ElevatedButton(
      onPressed: () async {
        // 1. 확인 화면으로 이동하면서 장소 이름을 arguments로 전달
        final result = await Navigator.pushNamed(
          context,
          '/map_confirm',
          arguments: locationName, // 전달할 장소 이름
        );

        // 2. 결과가 true(예)라면 MainScreen의 함수 호출
        if (result == true) {
          onLocationSelected(locationName);
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary ? kSoftGreen : Colors.white,
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        side: isPrimary ? null : BorderSide(color: Colors.grey.shade300),
      ),
      child: Text(locationName),
    );
  }
}