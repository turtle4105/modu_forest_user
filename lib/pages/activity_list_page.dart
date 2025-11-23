import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../services/activities_service.dart';
import '../models/activity.dart';

class ActivityListPage extends StatefulWidget {
  const ActivityListPage({super.key});

  @override
  State<ActivityListPage> createState() => _ActivityListPageState();
}

class _ActivityListPageState extends State<ActivityListPage> {
  final service = ActivitiesService();

  late Future<List<Activity>> activitiesFuture;

  @override
  void initState() {
    super.initState();
    activitiesFuture = service.fetchActivities();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("프로그램 목록"),
        backgroundColor: Colors.green.shade700,
        centerTitle: true,
      ),
      body: FutureBuilder<List<Activity>>(
        future: activitiesFuture,
        builder: (context, snapshot) {
          // 로딩중
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 에러 처리 (간단 버전)
          if (snapshot.hasError) {
            return Center(
              child: Text('데이터를 불러오는 중 오류가 발생했어요\n${snapshot.error}'),
            );
          }

          // 데이터 없음
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('등록된 프로그램이 없습니다.'));
          }

          final activities = snapshot.data!;

          return ListView.builder(
            itemCount: activities.length,
            itemBuilder: (context, index) {
              final activity = activities[index];

              return ListTile(
                title: Text(activity.title),
                subtitle: Text("${activity.place} / ${activity.price}원"),
                trailing: const Icon(Icons.arrow_forward_ios),

                // 상세 페이지로 Activity 객체를 그대로 넘기기
                onTap: () {
                  context.push(
                    '/activity/${activity.id}',
                    extra: activity, // ← 여기! Activity를 같이 전달
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
