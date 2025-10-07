class Challenge {
  final int id;
  final String title;
  final String? description;
  final String challengeType;
  final String difficulty;
  final num targetValue;
  final String unit;
  final DateTime startDate;
  final DateTime endDate;
  final int? maxParticipants;
  final int currentParticipants;
  final int? rewardPoints;
  final String? badgeUrl;
  final bool isParticipating;
  final double? userProgress;
  final double? userProgressPercentage;
  final int? userRank;
  final int daysRemaining;
  final String createdByUsername;
  final bool isPublic;
  final bool isActive;
  final int createdByUserId;
  final DateTime createdAt;

  Challenge({
    required this.id,
    required this.title,
    this.description,
    required this.challengeType,
    required this.difficulty,
    required this.targetValue,
    required this.unit,
    required this.startDate,
    required this.endDate,
    this.maxParticipants,
    required this.currentParticipants,
    this.rewardPoints,
    this.badgeUrl,
    required this.isParticipating,
    this.userProgress,
    this.userProgressPercentage,
    this.userRank,
    required this.daysRemaining,
    required this.createdByUsername,
    required this.isPublic,
    required this.isActive,
    required this.createdByUserId,
    required this.createdAt,
  });

  factory Challenge.fromJson(Map<String, dynamic> json) {
    return Challenge(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      challengeType: json['challengeType'],
      difficulty: json['difficulty'],
      targetValue: json['targetValue'],
      unit: json['unit'],
      startDate: DateTime.parse(json['startDate']),
      endDate: DateTime.parse(json['endDate']),
      maxParticipants: json['maxParticipants'],
      currentParticipants: json['currentParticipants'],
      rewardPoints: json['rewardPoints'],
      badgeUrl: json['badgeUrl'],
      isParticipating: json['isParticipating'],
      userProgress: (json['userProgress'] as num?)?.toDouble(),
      userProgressPercentage: (json['userProgressPercentage'] as num?)?.toDouble(),
      userRank: json['userRank'],
      daysRemaining: json['daysRemaining'],
      createdByUsername: json['createdByUsername'],
      isPublic: json['isPublic'],
      isActive: json['isActive'],
      createdByUserId: json['createdByUserId'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
