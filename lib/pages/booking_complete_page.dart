import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'activity_list_page.dart'; // dummyActivities 재사용

class BookingCompletePage extends StatelessWidget {
  final int activityId;
  final int count;
  final DateTime? date;

  const BookingCompletePage({
    super.key,
    required this.activityId,
    required this.count,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    final activity = dummyActivities
        .firstWhere((a) => a['id'] == activityId, orElse: () => {});

    final title = activity['title'] as String? ?? '알 수 없는 프로그램';
    final place = activity['place'] as String? ?? '';

    String formattedDate = '날짜 미선택';
    if (date != null) {
      formattedDate =
          '${date!.year}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}';
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('예약 완료'),
        centerTitle: true,
        backgroundColor: Colors.green.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            const Icon(
              Icons.check_circle,
              size: 72,
              color: Colors.green,
            ),
            const SizedBox(height: 24),
            const Text(
              '예약이 완료되었습니다!',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('장소: $place'),
                    Text('날짜: $formattedDate'),
                    Text('인원: $count명'),
                  ],
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // 나중에 '/my-bookings'로 변경 예정
                  context.go('/'); // 일단 홈으로 이동
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  '홈으로 돌아가기',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  // 나중에 “내 예약 보기” 화면이 생기면 여기를 /my-bookings 로!
                  context.go('/activities');
                },
                child: const Text('다른 프로그램 더 보기'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
