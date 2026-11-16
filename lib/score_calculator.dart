class ScoreCalculator {
  final int basePoints;

  const ScoreCalculator({this.basePoints = 0});

  int addPoints(int delta) {
    if (delta < 0) {
      throw ArgumentError.value(delta, 'delta', 'Points cannot be negative');
    }
    return basePoints + delta;
  }

  String gradeForScore(int score) {
    if (score >= 90) return 'A';
    if (score >= 75) return 'B';
    if (score >= 60) return 'C';
    return 'D';
  }
}