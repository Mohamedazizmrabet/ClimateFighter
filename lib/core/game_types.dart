enum MiniGameType {
  dragAndDrop,
  spotTheMistake,
  fillInTheBlank,
  trueOrFalseTimer,
  tapOddOneOut,
  matchPairs,
  sortSteps,
}

class Challenge {
  final MiniGameType type;
  final Map<String, dynamic> dataAr;
  final Map<String, dynamic> dataFr;
  final int points;

  const Challenge({
    required this.type,
    required this.dataAr,
    required this.dataFr,
    this.points = 10,
  });

  Map<String, dynamic> data(String language) => language == 'ar' ? dataAr : dataFr;
}
