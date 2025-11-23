import 'package:flutter/material.dart';
import 'activity_list_page.dart'; // dummyActivities 재사용
import 'package:go_router/go_router.dart';

class CheckoutPage extends StatelessWidget {
  final int activityId;
  final int count;
  final DateTime? date;

  const CheckoutPage({
    super.key,
    required this.activityId,
    required this.count,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    final activity = dummyActivities
        .firstWhere((a) => a['id'] == activityId, orElse: () => {});

    final String title = activity['title'] as String? ?? '알 수 없는 프로그램';
    final String place = activity['place'] as String? ?? '';
    final int price = activity['price'] as int? ?? 0;
    final int totalPrice = price * count;

    String formattedDate = '날짜 선택 안 됨';
    if (date != null) {
      formattedDate =
          '${date!.year}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}';
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('결제 확인'),
        centerTitle: true,
        backgroundColor: Colors.green.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '예약 정보 확인',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // 프로그램 정보
            Text(
              title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              place,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 12),

            // 날짜 / 인원
            Text('날짜: $formattedDate'),
            Text('인원: $count명'),
            const SizedBox(height: 12),

            // 금액
            Text('1인 가격: ${price}원'),
            const SizedBox(height: 4),
            Text(
              '총 결제 예정 금액: ${totalPrice}원',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),

            const Spacer(),

            // 결제 버튼 (지금은 모의)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                    final dateStr = date?.toIso8601String() ?? '';

                    context.go(
                        '/booking-complete'
                        '?activityId=$activityId'
                        '&count=$count'
                        '&date=$dateStr',
                    );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  '결제 완료(모의)',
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
