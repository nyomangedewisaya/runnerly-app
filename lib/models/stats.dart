import 'package:runnerly_app/models/activity.dart';

class UserStats {
  final int totalActivities;
  final double totalDistance;
  final String totalDuration;
  final double averagePace;
  final String averagePaceString;
  final int totalCalories;
  final double thisWeekDistance;
  final double thisMonthDistance;
  final PersonalBests personalBests;
  final List<Activity> recentActivities;

  UserStats({
    required this.totalActivities,
    required this.totalDistance,
    required this.totalDuration,
    required this.averagePace,
    required this.averagePaceString,
    required this.totalCalories,
    required this.thisWeekDistance,
    required this.thisMonthDistance,
    required this.personalBests,
    required this.recentActivities,
  });

  factory UserStats.fromJson(Map<String, dynamic> json) {
    var activityList = json['recentActivities'] as List? ?? [];
    List<Activity> recentActivitiesList =
        activityList.map((i) => Activity.fromJson(i)).toList();

    final personalBestsData = json['personalBests'];
    final personalBests = personalBestsData is Map<String, dynamic>
        ? PersonalBests.fromJson(personalBestsData)
        : PersonalBests.empty(); 

    return UserStats(
      totalActivities: json['totalActivities'] ?? 0,
      totalDistance: double.tryParse(json['totalDistance']?.toString() ?? '0.0') ?? 0.0,
      totalDuration: json['totalDuration'] ?? "00:00:00",
      averagePace: double.tryParse(json['averagePace']?.toString() ?? '0.0') ?? 0.0,
      averagePaceString: json['averagePace']?.toString() ?? '00:00',
      totalCalories: json['totalCalories'] ?? 0,
      thisWeekDistance: double.tryParse(json['thisWeekDistance']?.toString() ?? '0.0') ?? 0.0,
      thisMonthDistance: double.tryParse(json['thisMonthDistance']?.toString() ?? '0.0') ?? 0.0,
      personalBests: personalBests,
      recentActivities: recentActivitiesList,
    );
  }
}

class PersonalBests {
  final double longestDistance;
  final double fastestSpeed;
  final String longestDuration;
  final int mostCalories;

  PersonalBests({
    required this.longestDistance,
    required this.fastestSpeed,
    required this.longestDuration,
    required this.mostCalories,
  });

  factory PersonalBests.empty() {
    return PersonalBests(
      longestDistance: 0.0,
      fastestSpeed: 0.0,
      longestDuration: "00:00:00",
      mostCalories: 0,
    );
  }

  factory PersonalBests.fromJson(Map<String, dynamic> json) {
    return PersonalBests(
      longestDistance: double.tryParse(json['longestDistance']?.toString() ?? '0.0') ?? 0.0,
      fastestSpeed: double.tryParse(json['fastestSpeed']?.toString() ?? '0.0') ?? 0.0,
      longestDuration: json['longestDuration'] ?? "00:00:00",
      mostCalories: json['mostCalories'] ?? 0,
    );
  }
}

