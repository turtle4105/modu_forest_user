class Activity {
  final int id;
  final String title;
  final String place;
  final int price;
  final int durationMinutes;
  final int maxPeople;
  final String? thumbnail;

  Activity({
    required this.id,
    required this.title,
    required this.place,
    required this.price,
    required this.durationMinutes,
    required this.maxPeople,
    this.thumbnail,
  });

  // Supabase row → Activity 객체로 변환
  factory Activity.fromMap(Map<String, dynamic> map) {
    return Activity(
      id: map['id'],
      title: map['title'],
      place: map['place'],
      price: map['price'],
      durationMinutes: map['duration_minutes'],
      maxPeople: map['max_people'],
      thumbnail: map['thumbnail'],
    );
  }
}
