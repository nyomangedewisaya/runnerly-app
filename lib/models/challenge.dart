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
  final num? userProgress; 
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
    int? safeIntParse(dynamic value) {
      if (value == null) return null;
      return int.tryParse(value.toString());
    }

    double? safeDoubleParse(dynamic value) {
      if (value == null) return null;
      return double.tryParse(value.toString());
    }
    
    num? safeNumParse(dynamic value) {
      if (value == null) return null;
      return num.tryParse(value.toString());
    }

    return Challenge(
      id: safeIntParse(json['id']) ?? 0,
      title: json['title'] ?? 'Untitled Challenge',
      description: json['description'],
      challengeType: json['challengeType'] ?? 'N/A',
      difficulty: json['difficulty'] ?? 'Medium',
      targetValue: safeNumParse(json['targetValue']) ?? 0,
      unit: json['unit'] ?? '',
      startDate: DateTime.tryParse(json['startDate'] ?? '') ?? DateTime.now(),
      endDate: DateTime.tryParse(json['endDate'] ?? '') ?? DateTime.now(),
      maxParticipants: safeIntParse(json['maxParticipants']),
      currentParticipants: safeIntParse(json['currentParticipants']) ?? 0,
      rewardPoints: safeIntParse(json['rewardPoints']),
      badgeUrl: json['badgeUrl'],
      isParticipating: json['isParticipating'] ?? false,
      userProgress: safeNumParse(json['userProgress']), 
      userProgressPercentage: safeDoubleParse(json['userProgressPercentage']),
      userRank: safeIntParse(json['userRank']),
      daysRemaining: safeIntParse(json['daysRemaining']) ?? 0,
      createdByUsername: json['createdByUsername'] ?? 'Unknown',
      isPublic: json['isPublic'] ?? true,
      isActive: json['isActive'] ?? false,
      createdByUserId: safeIntParse(json['createdByUserId']) ?? 0,
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    );
  }
}

