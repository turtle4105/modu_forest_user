import 'package:flutter/material.dart';
import 'activity_list_page.dart'; // dummyActivities 재사용
import 'package:go_router/go_router.dart';

class SessionQtyPage extends StatefulWidget {
  final int activityId;

  const SessionQtyPage({
    super.key,
    required this.activityId,
  });

  @override
  State<SessionQtyPage> createState() => _SessionQtyPageState();
}

class _SessionQtyPageState extends State<SessionQtyPage> {
  int _count = 1; // 기본 인원 1명

  @override
  Widget build(BuildContext context) {
    // 선택한 프로그램 정보 찾기
    final activity = dummyActivities
        .firstWhere((a) => a['id'] == widget.activityId, orElse: () => {});

    final String title = activity['title'] as String? ?? '알 수 없는 프로그램';
    final String place = activity['place'] as String? ?? '';
    final int price = activity['price'] as int? ?? 0;

    final int totalPrice = price * _count;

    return Scaffold(
      appBar: AppBar(
        title: const Text('인원 선택'),
        centerTitle: true,
        backgroundColor: Colors.green.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 프로그램 요약
            Text(
              title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              place,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Text(
              '1인 기준 ${price}원',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 32),

            // 인원 선택 영역
            const Text(
              '참여 인원을 선택해 주세요',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: _count > 1
                      ? () {
                          setState(() {
                            _count--;
                          });
                        }
                      : null, // 1명 이하로는 못 내리게
                  icon: const Icon(Icons.remove_circle_outline),
                  iconSize: 32,
                ),
                const SizedBox(width: 12),
                Text(
                  '$_count 명',
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(width: 12),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _count++;
                    });
                  },
                  icon: const Icon(Icons.add_circle_outline),
                  iconSize: 32,
                ),
              ],
            ),

            const SizedBox(height: 32),

            // 총 금액
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '총 금액',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  '${totalPrice}원',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),

            const Spacer(),

            // 다음 단계 버튼 (지금은 날짜 선택 화면 대신 TODO)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
  context.push(     '/activity/${widget.activityId}/date?count=$_count');
                },
                
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  '다음 단계로 진행',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
