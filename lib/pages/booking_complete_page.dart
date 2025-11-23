import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/activity.dart';
import '../services/activities_service.dart';

class BookingCompletePage extends StatefulWidget {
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
  State<BookingCompletePage> createState() => _BookingCompletePageState();
}

class _BookingCompletePageState extends State<BookingCompletePage> {
  final ActivitiesService _service = ActivitiesService();
  late Future<Activity?> _activityFuture;

  @override
  void initState() {
    super.initState();
    _activityFuture = _service.fetchActivityById(widget.activityId);
  }

  @override
  Widget build(BuildContext context) {
    String formattedDate = '날짜 미선택';
    if (widget.date != null) {
      formattedDate =
          '${widget.date!.year}-${widget.date!.month.toString().padLeft(2, '0')}-${widget.date!.day.toString().padLeft(2, '0')}';
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('예약 완료'),
        centerTitle: true,
        backgroundColor: Colors.green.shade700,
      ),
      body: FutureBuilder<Activity?>(
        future: _activityFuture,
        builder: (context, snapshot) {
          // 로딩 중
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 에러
          if (snapshot.hasError) {
            return Center(
              child: Text('프로그램 정보를 불러오는 중 오류가 발생했어요\n${snapshot.error}'),
            );
          }

          final activity = snapshot.data;

          if (activity == null) {
            return const Center(
              child: Text('프로그램 정보를 찾을 수 없어요.'),
            );
          }

          return Padding(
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
                          activity.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text('장소: ${activity.place}'),
                        Text('날짜: $formattedDate'),
                        Text('인원: ${widget.count}명'),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // 나중에 '/my-bookings'로 갈 수도 있음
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
                      context.go('/activities');
                    },
                    child: const Text('다른 프로그램 더 보기'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
