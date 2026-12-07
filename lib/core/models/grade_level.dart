enum MathTopic {
  multiplicationTable,
  integers,
  powersRoots,
  algebraicExpressions,
  linearEquations,
  coordinateLine,
}

enum GradeStage {
  elementary,
  middleSchool,
  ninthGrade,
}

class GradeLevel {
  final int grade;
  final String titleFa;
  final String subtitleFa;
  final GradeStage stage;
  final List<MathTopic> topics;

  const GradeLevel({
    required this.grade,
    required this.titleFa,
    required this.subtitleFa,
    required this.stage,
    required this.topics,
  });

  static const List<GradeLevel> supportedGrades = [
    GradeLevel(
      grade: 4,
      titleFa: 'پایه چهارم',
      subtitleFa: 'جدول ضرب و محاسبه سریع',
      stage: GradeStage.elementary,
      topics: [MathTopic.multiplicationTable],
    ),
    GradeLevel(
      grade: 5,
      titleFa: 'پایه پنجم',
      subtitleFa: 'ضرب پیشرفته و شروع بخش‌پذیری',
      stage: GradeStage.elementary,
      topics: [MathTopic.multiplicationTable, MathTopic.integers],
    ),
    GradeLevel(
      grade: 6,
      titleFa: 'پایه ششم',
      subtitleFa: 'اعداد صحیح و توان ساده',
      stage: GradeStage.middleSchool,
      topics: [MathTopic.multiplicationTable, MathTopic.integers, MathTopic.powersRoots],
    ),
    GradeLevel(
      grade: 7,
      titleFa: 'پایه هفتم',
      subtitleFa: 'اعداد صحیح، توان و عبارت جبری',
      stage: GradeStage.middleSchool,
      topics: [MathTopic.integers, MathTopic.powersRoots, MathTopic.algebraicExpressions],
    ),
    GradeLevel(
      grade: 8,
      titleFa: 'پایه هشتم',
      subtitleFa: 'جبر، توان و جذر و معادله ساده',
      stage: GradeStage.ninthGrade,
      topics: [
        MathTopic.powersRoots,
        MathTopic.algebraicExpressions,
        MathTopic.linearEquations,
        MathTopic.coordinateLine,
      ],
    ),
    GradeLevel(
      grade: 9,
      titleFa: 'پایه نهم',
      subtitleFa: 'معادلات، عبارت‌های جبری و مختصات',
      stage: GradeStage.ninthGrade,
      topics: [
        MathTopic.algebraicExpressions,
        MathTopic.linearEquations,
        MathTopic.coordinateLine,
        MathTopic.powersRoots,
      ],
    ),
  ];

  static GradeLevel fromGrade(int grade) {
    return supportedGrades.firstWhere(
      (g) => g.grade == grade,
      orElse: () => supportedGrades.first,
    );
  }
}
