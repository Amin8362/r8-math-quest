import '../models/grade_level.dart';
import '../models/math_question.dart';

class SampleQuestionEntry {
  final int grade;
  final MathTopic topic;
  final String prompt;
  final String correctAnswer;
  final List<String> choices;
  final String stepHint;
  final int difficulty;

  const SampleQuestionEntry({
    required this.grade,
    required this.topic,
    required this.prompt,
    required this.correctAnswer,
    required this.choices,
    required this.stepHint,
    this.difficulty = 1,
  });

  MathQuestion toMathQuestion(String uniqueId) {
    return MathQuestion(
      id: uniqueId,
      grade: grade,
      topic: topic,
      prompt: prompt,
      correctAnswer: correctAnswer,
      choices: choices,
      stepHint: stepHint,
      difficulty: difficulty,
    );
  }
}

/// تنها فایلی که برای افزودن نمونه سوال‌های جدید نیاز به ویرایش دارد.
class QuestionBank {
  static const List<SampleQuestionEntry> entries = [
    // --- پایه سوم ---
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.additionSubtraction,
      prompt: '245 + 138 = ?',
      correctAnswer: '383',
      choices: ['383', '373', '393', '363'],
      stepHint: 'صدگان (200+100)، دهگان (40+30) و یکان (5+8) را جدا جمع کن.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.multiplicationTable,
      prompt: '6 × 7 = ?',
      correctAnswer: '42',
      choices: ['42', '36', '48', '49'],
      stepHint: '6 را 7 بار جمع کن؛ 6 × 6 برابر 36 است و یک 6 دیگر می‌شود 42.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.divisibilityParity,
      prompt: 'عدد 38 زوج است یا فرد؟',
      correctAnswer: 'زوج',
      choices: ['زوج', 'فرد', 'مضرب 5', 'مضرب 10'],
      stepHint: 'رقم یکان 38 عدد 8 است؛ 8 یک رقم زوج است.',
      difficulty: 1,
    ),

    // --- پایه چهارم ---
    SampleQuestionEntry(
      grade: 4,
      topic: MathTopic.multiplicationTable,
      prompt: '14 × 6 = ?',
      correctAnswer: '84',
      choices: ['84', '74', '94', '64'],
      stepHint: '14 را به (10 + 4) بشکن: (10 × 6) + (4 × 6) = 60 + 24 = 84.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 4,
      topic: MathTopic.divisibilityParity,
      prompt: '96 ÷ 6 = ?',
      correctAnswer: '16',
      choices: ['16', '14', '18', '12'],
      stepHint: '96 را به 60 + 36 تقسیم کن: (60 ÷ 6) + (36 ÷ 6) = 10 + 6 = 16.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 4,
      topic: MathTopic.perimeterArea,
      prompt: 'مساحت مستطیل با طول 9 و عرض 5 = ?',
      correctAnswer: '45',
      choices: ['45', '28', '14', '40'],
      stepHint: 'مساحت مستطیل = طول × عرض → 9 × 5 = 45.',
      difficulty: 2,
    ),

    // --- پایه پنجم ---
    SampleQuestionEntry(
      grade: 5,
      topic: MathTopic.perimeterArea,
      prompt: 'محیط مربع با ضلع 11 = ?',
      correctAnswer: '44',
      choices: ['44', '121', '22', '33'],
      stepHint: 'محیط مربع = 4 × ضلع → 4 × 11 = 44.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 5,
      topic: MathTopic.integers,
      prompt: '-8 + 15 = ?',
      correctAnswer: '7',
      choices: ['7', '-7', '23', '-23'],
      stepHint: 'دو عدد ناهم‌علامت‌اند؛ قدر مطلق بزرگ‌تر (15) منهای کوچک‌تر (8) علامت + می‌گیرد.',
      difficulty: 2,
    ),

    // --- پایه ششم ---
    SampleQuestionEntry(
      grade: 6,
      topic: MathTopic.powersRoots,
      prompt: '2^5 = ?',
      correctAnswer: '32',
      choices: ['32', '10', '25', '64'],
      stepHint: '2 را 5 بار در خودش ضرب کن: 2×2×2×2×2 = 32.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 6,
      topic: MathTopic.integers,
      prompt: '-12 - (-5) = ?',
      correctAnswer: '-7',
      choices: ['-7', '-17', '7', '17'],
      stepHint: 'منفی در منفی مثبت می‌شود: -12 + 5 = -7.',
      difficulty: 2,
    ),

    // --- پایه هفتم ---
    SampleQuestionEntry(
      grade: 7,
      topic: MathTopic.algebraicExpressions,
      prompt: '5x + 3x - 2x = ?',
      correctAnswer: '6x',
      choices: ['6x', '10x', '8x', '6x²'],
      stepHint: 'ضریب‌های متشابه را با هم جمع و کم کن: (5 + 3 - 2)x = 6x.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 7,
      topic: MathTopic.powersRoots,
      prompt: '(-3)^3 = ?',
      correctAnswer: '-27',
      choices: ['-27', '27', '-9', '9'],
      stepHint: 'توان فرد (3) علامت منفی را حفظ می‌کند: (-3) × (-3) × (-3) = -27.',
      difficulty: 2,
    ),

    // --- پایه هشتم ---
    SampleQuestionEntry(
      grade: 8,
      topic: MathTopic.powersRoots,
      prompt: '√196 = ?',
      correctAnswer: '14',
      choices: ['14', '16', '12', '24'],
      stepHint: '14 × 14 برابر 196 می‌شود.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 8,
      topic: MathTopic.linearEquations,
      prompt: '3x - 6 = 15   ⇒   x = ?',
      correctAnswer: '7',
      choices: ['7', '3', '9', '5'],
      stepHint: 'ابتدا 6 را به دو طرف اضافه کن: 3x = 21، سپس بر 3 تقسیم کن: x = 7.',
      difficulty: 2,
    ),

    // --- پایه نهم ---
    SampleQuestionEntry(
      grade: 9,
      topic: MathTopic.linearEquations,
      prompt: '4x + 8 = 2x + 20   ⇒   x = ?',
      correctAnswer: '6',
      choices: ['6', '14', '4', '8'],
      stepHint: '2x را از دو طرف کم کن و 8 را کم کن: 2x = 12 → x = 6.',
      difficulty: 3,
    ),
    SampleQuestionEntry(
      grade: 9,
      topic: MathTopic.coordinateLine,
      prompt: 'y = 3x - 2   (x = 4)   ⇒   y = ?',
      correctAnswer: '10',
      choices: ['10', '14', '12', '6'],
      stepHint: 'x = 4 را قرار بده: y = 3(4) - 2 = 12 - 2 = 10.',
      difficulty: 3,
    ),
  ];

  static List<SampleQuestionEntry> forGrade({
    required int grade,
    MathTopic? topic,
  }) {
    final byGrade = entries.where((e) => e.grade == grade).toList();
    if (topic == null) return byGrade;
    final filtered = byGrade.where((e) => e.topic == topic).toList();
    return filtered.isNotEmpty ? filtered : byGrade;
  }
}
