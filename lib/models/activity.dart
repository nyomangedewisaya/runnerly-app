class Activity {
  final int id;
  final int userId;
  final String title;
  final String activityType;
  final double distance;
  final String duration;
  final double averagePace;
  final int calories;
  final DateTime endTime;
  final DateTime createdAt;
  final String username;
  final String? profilePictureUrl;
  final bool isPublic;
  final String? userProfilePicture;

  Activity({
    required this.id,
    required this.userId,
    required this.title,
    required this.activityType,
    required this.distance,
    required this.duration,
    required this.averagePace,
    required this.calories,
    required this.endTime,
    required this.createdAt,
    required this.username,
    this.profilePictureUrl,
    this.userProfilePicture,
    required this.isPublic,
  });

  factory Activity.fromJson(Map<String, dynamic> json) {
    final userData = json['user'];
    final activityTypeData = json['activityType'];
    final user = userData is Map<String, dynamic> ? userData : <String, dynamic>{};
    final activityType = activityTypeData is Map<String, dynamic> ? activityTypeData : <String, dynamic>{};

    return Activity(
      id: json['id'] ?? 0,
      userId: json['userId'] ?? 0,
      title: json['title'] ?? 'Untitled Run',
      activityType: activityType['name'] ?? 'N/A',
      distance: double.tryParse(json['distance']?.toString() ?? '0.0') ?? 0.0,
      duration: json['duration'] ?? "00:00:00",
      averagePace: double.tryParse(json['averagePace']?.toString() ?? '0.0') ?? 0.0,
      calories: json['calories'] ?? 0,
      endTime: DateTime.tryParse(json['endTime'] ?? '') ?? DateTime.now(),
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      username: user['username'] ?? 'Unknown User',
      profilePictureUrl: user['profilePictureUrl'],
      userProfilePicture: user['userProfilePicture'],
      isPublic: json['isPublic'] ?? true,
    );
  }
}

