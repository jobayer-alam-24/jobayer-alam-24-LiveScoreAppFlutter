import 'package:cloud_firestore/cloud_firestore.dart';

class Match {
  final bool isMatchRunning;
  final String teamOne;
  final int teamOneScore;
  final String teamTwo;
  final int teamTwoScore;
  final String winnerTeam;

  Match({
    required this.isMatchRunning,
    required this.teamOne,
    required this.teamOneScore,
    required this.teamTwo,
    required this.teamTwoScore,
    required this.winnerTeam,
  });

  factory Match.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Match(
      isMatchRunning: data['isMatchRunning'] ?? false,
      teamOne: data['teamOne'] ?? '',
      teamOneScore: data['teamOneScore'] ?? 0,
      teamTwo: data['teamTwo'] ?? '',
      teamTwoScore: data['teamTwoScore'] ?? 0,
      winnerTeam: data['winnerTeam'] ?? '',
    );
  }
}
