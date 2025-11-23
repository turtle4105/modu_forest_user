// lib/services/activities_service.dart
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/activity.dart';

class ActivitiesService {
  final SupabaseClient _client = Supabase.instance.client;

  /// 1) 전체 프로그램 목록 가져오기
  Future<List<Activity>> fetchActivities() async {
    final response = await _client
        .from('activities')
        .select()
        .order('id');

    final list = (response as List)
        .map((row) => Activity.fromMap(row as Map<String, dynamic>))
        .toList();

    return list;
  }

  /// 2) id로 단일 프로그램 상세 조회
  Future<Activity?> fetchActivityById(int id) async {
    final data = await _client
        .from('activities')
        .select()
        .eq('id', id)
        .maybeSingle(); // 하나만 가져오기

    if (data == null) {
      return null;
    }

    return Activity.fromMap(data as Map<String, dynamic>);
  }
}
