import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/activity.dart';
import '../services/activities_service.dart';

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
  final ActivitiesService _service = ActivitiesService();

  int _count = 1; // 기본 인원
  late Future<Activity?> _activityFuture;

  @override
  void initState() {
    super.initState();
    _activityFuture = _service.fetchActivityById(widget.activityId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('인원 선택'),
        centerTitle: true,
        backgroundColor: Colors.green.shade700,
      ),
      body: FutureBuilder<Activity?>(
        future: _activityFuture,
        builder: (context, snapshot) {
          // 로딩중
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 에러
          if (snapshot.hasError) {
            return Center(
              child: Text('오류 발생: ${snapshot.error}'),
            );
          }

          final activity = snapshot.data;

          if (activity == null) {
            return const Center(
              child: Text('프로그램 정보를 불러올 수 없어요'),
            );
          }

          final int totalPrice = activity.price * _count;

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 상단 요약
                Text(
                  activity.title,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  activity.place,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 16),
                Text(
                  '1인 기준 ${activity.price}원',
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
                          : null,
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
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '$totalPrice원',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                // 다음 단계 버튼
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      context.push(
                        '/activity/${activity.id}/date?count=$_count',
                      );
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
          );
        },
      ),
    );
  }
}
