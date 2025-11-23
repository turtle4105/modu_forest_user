import 'package:flutter/material.dart';
import 'activity_list_page.dart'; // dummyActivities 재사용
import 'package:go_router/go_router.dart';

class ActivityDetailPage extends StatelessWidget {
  final int activityId;

  const ActivityDetailPage({
    super.key,
    required this.activityId,
  });

  @override
  Widget build(BuildContext context) {
    // id로 해당 프로그램 찾기
    final activity = dummyActivities
        .firstWhere((a) => a['id'] == activityId, orElse: () => {});

    final String title = activity['title'] as String? ?? '알 수 없는 프로그램';
    final String place = activity['place'] as String? ?? '';
    final int price = activity['price'] as int? ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.green.shade700,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              place,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            Text(
              '참가비: ${price}원',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            const Text(
              '프로그램 소개',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              '이 영역에는 나중에 Supabase에서 불러온 상세 설명, 진행 대상, 준비물, '
              '주의사항 같은 내용이 들어갈 거야. 지금은 흐름만 잡는 단계라 더미 텍스트로 대신해 둔다.',
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                    context.push('/activity/$activityId/people');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  '날짜 · 인원 선택하기',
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
