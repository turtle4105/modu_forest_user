import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// 프로그램 더미 데이터 (목록/상세에서 같이 사용)
const List<Map<String, dynamic>> dummyActivities = [
  {'id': 1, 'title': '유아 숲체험', 'place': '서울숲',   'price': 12000},
  {'id': 2, 'title': '초등 자연탐방', 'place': '부산 편백숲', 'price': 15000},
  {'id': 3, 'title': '가족 힐링 숲놀이', 'place': '제주 곶자왈', 'price': 20000},
];

class ActivityListPage extends StatelessWidget {
  const ActivityListPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('프로그램 목록'),
        backgroundColor: Colors.green.shade700,
        centerTitle: true,
      ),

            body: ListView.builder(
        itemCount: dummyActivities.length,
        itemBuilder: (context, index) {
          final item = dummyActivities[index];

          return ListTile(
            title: Text(item['title'] as String),
            subtitle: Text('${item['place']} / ${item['price']}원'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              context.push('/activity/${item['id']}');
            },
          );
        },
      ),
    );
  }
}
