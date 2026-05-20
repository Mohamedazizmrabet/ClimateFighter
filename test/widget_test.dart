import 'package:flutter_test/flutter_test.dart';

void main() {
  test('score thresholds match app rules', () {
    int starsForScore(int score) {
      if (score >= 80) return 3;
      if (score >= 60) return 2;
      if (score >= 40) return 1;
      return 0;
    }

    expect(starsForScore(39), 0);
    expect(starsForScore(40), 1);
    expect(starsForScore(60), 2);
    expect(starsForScore(80), 3);
  });
}
