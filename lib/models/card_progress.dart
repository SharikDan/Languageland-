class CardProgress {
  final String cardId;
  int repetitions;
  int interval; // в днях
  double easeFactor;
  DateTime lastReview;
  DateTime nextReview;

  CardProgress({
    required this.cardId,
    this.repetitions = 0,
    this.interval = 0,
    this.easeFactor = 2.5,
    DateTime? lastReview,
    DateTime? nextReview,
  })  : lastReview = lastReview ?? DateTime.now(),
        nextReview = nextReview ?? DateTime.now();

  factory CardProgress.fromJson(Map<String, dynamic> json) {
    return CardProgress(
      cardId: json['cardId'] as String,
      repetitions: json['repetitions'] as int? ?? 0,
      interval: json['interval'] as int? ?? 0,
      easeFactor: (json['easeFactor'] as num?)?.toDouble() ?? 2.5,
      lastReview: json['lastReview'] != null
          ? DateTime.parse(json['lastReview'] as String)
          : DateTime.now(),
      nextReview: json['nextReview'] != null
          ? DateTime.parse(json['nextReview'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cardId': cardId,
      'repetitions': repetitions,
      'interval': interval,
      'easeFactor': easeFactor,
      'lastReview': lastReview.toIso8601String(),
      'nextReview': nextReview.toIso8601String(),
    };
  }
}