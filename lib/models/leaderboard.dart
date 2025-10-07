class Leaderboard {
  final int challengeId;
  final String challengeTitle;
  final String? description;
  final String challengeType;
  final num targetValue;
  final String unit;
  final DateTime startDate;
  final DateTime endDate;
  final int totalParticipants;
  final List<LeaderboardParticipant> participants;

  Leaderboard({
    required this.challengeId,
    required this.challengeTitle,
    this.description,
    required this.challengeType,
    required this.targetValue,
    required this.unit,
    required this.startDate,
    required this.endDate,
    required this.totalParticipants,
    required this.participants,
  });

  factory Leaderboard.fromJson(Map<String, dynamic> json) {
    var participantList = json['participants'] as List;
    List<LeaderboardParticipant> participants =
        participantList.map((i) => LeaderboardParticipant.fromJson(i)).toList();

    return Leaderboard(
      challengeId: json['challengeId'],
      challengeTitle: json['challengeTitle'],
      description: json['description'],
      challengeType: json['challengeType'],
      targetValue: json['targetValue'],
      unit: json['unit'],
      startDate: DateTime.parse(json['startDate']),
      endDate: DateTime.parse(json['endDate']),
      totalParticipants: json['totalParticipants'],
      participants: participants,
    );
  }
}

class LeaderboardParticipant {
  final int rank;
  final String username;
  final String? profilePictureUrl;
  final double progress;

  LeaderboardParticipant({
    required this.rank,
    required this.username,
    this.profilePictureUrl,
    required this.progress,
  });

  factory LeaderboardParticipant.fromJson(Map<String, dynamic> json) {
    return LeaderboardParticipant(
      rank: json['rank'],
      username: json['username'],
      profilePictureUrl: json['profilePictureUrl'],
      progress: (json['progress'] as num).toDouble(),
    );
  }
}
