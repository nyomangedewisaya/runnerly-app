class Leaderboard {
  final int challengeId;
  final String challengeTitle;
  final int totalParticipants;
  final List<Participant> participants;
  final String? description;
  final num? targetValue;
  final String? unit;

  Leaderboard({
    required this.challengeId,
    required this.challengeTitle,
    required this.totalParticipants,
    required this.participants,
    this.description,
    this.targetValue,
    this.unit,
  });

  factory Leaderboard.fromJson(Map<String, dynamic> json) {
    var participantsList = json['participants'] as List? ?? [];
    List<Participant> participants =
        participantsList.map((i) => Participant.fromJson(i)).toList();

    return Leaderboard(
      challengeId: json['challengeId'] ?? 0,
      challengeTitle: json['challengeTitle'] ?? 'Leaderboard',
      totalParticipants: json['totalParticipants'] ?? 0,
      participants: participants,
      description: json['description'],
      targetValue: num.tryParse(json['targetValue']?.toString() ?? '0'),
      unit: json['unit'],
    );
  }
}

class Participant {
  final int rank;
  final String username;
  final String? profilePictureUrl;
  final double progress;

  Participant({
    required this.rank,
    required this.username,
    this.profilePictureUrl,
    required this.progress,
  });

  factory Participant.fromJson(Map<String, dynamic> json) {
    return Participant(
      rank: json['rank'] ?? 0,
      username: json['username'] ?? 'Unknown User',
      profilePictureUrl: json['profilePictureUrl'],
      progress: double.tryParse(json['progress']?.toString() ?? '0.0') ?? 0.0,
    );
  }
}

