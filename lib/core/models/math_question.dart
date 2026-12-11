import 'grade_level.dart';

class MathQuestion {
  final String id;
  final int grade;
  final MathTopic topic;
  final String prompt;
  final String correctAnswer;
  final List<String> choices;
  final String stepHint;
  final int difficulty;

  /// پاسخ‌های پذیرفته‌شدهٔ جایگزین (برای پاسخ‌های چندشکلی بانک JSON).
  final List<String> accept;

  /// عنوان فصل کتاب (برای حالت داستانی/نمایش منبع).
  final String? chapterFa;

  const MathQuestion({
    required this.id,
    required this.grade,
    required this.topic,
    required this.prompt,
    required this.correctAnswer,
    required this.choices,
    required this.stepHint,
    this.difficulty = 1,
    this.accept = const [],
    this.chapterFa,
  });
}
