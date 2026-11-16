import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/score_calculator.dart';

void main() {
  group('ScoreCalculator', () {
    const calculator = ScoreCalculator(basePoints: 10);

    test('adds positive points to basePoints', () {
      final result = calculator.addPoints(25);
      expect(result, 35);
    });

    test('throws ArgumentError when delta is negative', () {
      expect(() => calculator.addPoints(-5), throwsArgumentError);
    });

    test('returns expected grade based on score thresholds', () {
      expect(calculator.gradeForScore(95), 'A');
      expect(calculator.gradeForScore(80), 'B');
      expect(calculator.gradeForScore(60), 'C');
      expect(calculator.gradeForScore(40), 'D');
    });
  });
}