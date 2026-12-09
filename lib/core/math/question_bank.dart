import '../models/grade_level.dart';
import '../models/math_question.dart';

class SampleQuestionEntry {
  final int grade;
  final MathTopic topic;
  final String chapterFa;
  final String prompt;
  final String storyTemplateFa;
  final String correctAnswer;
  final List<String> choices;
  final String stepHint;
  final int difficulty;

  const SampleQuestionEntry({
    required this.grade,
    required this.topic,
    required this.chapterFa,
    required this.prompt,
    required this.storyTemplateFa,
    required this.correctAnswer,
    required this.choices,
    required this.stepHint,
    this.difficulty = 1,
  });

  MathQuestion toMathQuestion(
    String uniqueId, {
    String? customPrompt,
    String? customHint,
  }) {
    return MathQuestion(
      id: uniqueId,
      grade: grade,
      topic: topic,
      prompt: customPrompt ?? prompt,
      correctAnswer: correctAnswer,
      choices: choices,
      stepHint: customHint ?? stepHint,
      difficulty: difficulty,
    );
  }
}

/// تنها فایلی که برای افزودن یا ویرایش نمونه سوال‌های پرتکرار نیاز به تغییر دارد.
class QuestionBank {
  static const List<SampleQuestionEntry> entries = [
    // =========================================================================
    // پایه سوم (۲۱ سوال پرتکرار در ۳ فصل × ۷ سوال)
    // =========================================================================
    // فصل ۱: جمع، تفریق و الگوها (۷ سوال)
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.additionSubtraction,
      chapterFa: 'جمع، تفریق و الگوها',
      prompt: '3 - 1 = ?',
      storyTemplateFa:
          'علی {a} سیب دارد و خواهرش گریه می‌کند تا بیرون بروند؛ اگر علی {b} سیب به او بدهد، چند سیب برای خودش می‌ماند؟',
      correctAnswer: '2',
      choices: ['2', '1', '3', '4'],
      stepHint: 'از تعداد اولیه کم کن: 3 - 1 = 2.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.additionSubtraction,
      chapterFa: 'جمع، تفریق و الگوها',
      prompt: '245 + 138 = ?',
      storyTemplateFa:
          'در صندوق مسیر {a} سکه طلا هست و در صندوق دوم {b} سکه دیگر پیدا می‌شود؛ جمع سکه‌ها چقدر است؟',
      correctAnswer: '383',
      choices: ['383', '373', '393', '363'],
      stepHint: 'صدگان، دهگان و یکان را جدا جمع کن: 245 + 138 = 383.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.additionSubtraction,
      chapterFa: 'جمع، تفریق و الگوها',
      prompt: '500 - 235 = ?',
      storyTemplateFa:
          'نقشه راه {a} قدم است و تا اینجا {b} قدم برداشته شده؛ چند قدم تا مقصد باقی مانده است؟',
      correctAnswer: '265',
      choices: ['265', '275', '255', '365'],
      stepHint: 'ابتدا ۲۰۰ کم کن و بعد ۳۵ واحد دیگر کم کن: 265.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.additionSubtraction,
      chapterFa: 'جمع، تفریق و الگوها',
      prompt: '3, 7, 11, 15, ... -> ?',
      storyTemplateFa:
          'فانوس‌های کنار جاده به ترتیب {a}، {b}، {c} و {d} روشن شده‌اند؛ فانوس بعدی چه شماره‌ای دارد؟',
      correctAnswer: '19',
      choices: ['19', '18', '20', '17'],
      stepHint: 'هر بار ۴ واحد اضافه می‌شود: 15 + 4 = 19.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.additionSubtraction,
      chapterFa: 'جمع، تفریق و الگوها',
      prompt: '20, 17, 14, 11, ... -> ?',
      storyTemplateFa:
          'شمارش معکوس دروازه {a}، {b}، {c} و {d} است؛ عدد بعدی چیست؟',
      correctAnswer: '8',
      choices: ['8', '9', '7', '10'],
      stepHint: 'هر بار ۳ واحد کم می‌شود: 11 - 3 = 8.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.additionSubtraction,
      chapterFa: 'جمع، تفریق و الگوها',
      prompt: '318 + 194 = ?',
      storyTemplateFa:
          'در بخش اول سفر {a} توشه و در بخش دوم {b} توشه جمع شد؛ کل توشه‌ها چند تاست؟',
      correctAnswer: '512',
      choices: ['512', '502', '412', '522'],
      stepHint: '318 + 200 = 518 سپس ۶ واحد کم کن: 512.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.additionSubtraction,
      chapterFa: 'جمع، تفریق و الگوها',
      prompt: 'ارزش مکانی رقم 4 در 4821 = ?',
      correctAnswer: '4000',
      choices: ['4000', '400', '40', '4'],
      stepHint: 'رقم ۴ در مرتبه هزارگان است؛ ارزش مکانی آن ۴۰۰۰ است.',
      difficulty: 1,
    ),

    // فصل ۲: جدول ضرب و بخش‌پذیری/زوج و فرد (۷ سوال)
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.multiplicationTable,
      chapterFa: 'جدول ضرب و بخش‌پذیری',
      prompt: '6 × 7 = ?',
      storyTemplateFa:
          'برای عبور از پل، {a} ردیف تخته چوبی هست و در هر ردیف {b} تخته قرار دارد؛ کل تخته‌ها چند تاست؟',
      correctAnswer: '42',
      choices: ['42', '36', '48', '49'],
      stepHint: '۶ را ۷ بار جمع کن: 6 × 7 = 42.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.multiplicationTable,
      chapterFa: 'جدول ضرب و بخش‌پذیری',
      prompt: '8 × 9 = ?',
      storyTemplateFa:
          'در اردوگاه {a} چادر وجود دارد و در هر چادر {b} چراغ روشن است؛ چند چراغ روشن است؟',
      correctAnswer: '72',
      choices: ['72', '64', '81', '63'],
      stepHint: '۸ را ۹ بار در نظر بگیر: 8 × 9 = 72.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.multiplicationTable,
      chapterFa: 'جدول ضرب و بخش‌پذیری',
      prompt: '2, 4, 8, 16, ... -> ?',
      storyTemplateFa:
          'تعداد برگ‌های گیاه جادویی در روزهای اول تا چهارم {a}، {b}، {c} و {d} بوده؛ روز پنجم چند برگ دارد؟',
      correctAnswer: '32',
      choices: ['32', '24', '20', '30'],
      stepHint: 'هر روز دو برابر می‌شود: 16 × 2 = 32.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.divisibilityParity,
      chapterFa: 'جدول ضرب و بخش‌پذیری',
      prompt: '36 ÷ 6 = ?',
      storyTemplateFa:
          '{a} سنگ نشانه‌گذاری بین {b} دوست مساوی تقسیم می‌شود؛ به هر نفر چند سنگ می‌رسد؟',
      correctAnswer: '6',
      choices: ['6', '5', '7', '9'],
      stepHint: 'چه عددی ضربدر ۶ می‌شود ۳۶؟ 6 × 6 = 36.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.divisibilityParity,
      chapterFa: 'جدول ضرب و بخش‌پذیری',
      prompt: '45 ÷ 5 = ?',
      storyTemplateFa:
          '{a} پرچم در دسته‌های {b}تایی مرتب می‌شوند؛ چند دسته ساخته می‌شود؟',
      correctAnswer: '9',
      choices: ['9', '8', '7', '10'],
      stepHint: 'چند تا ۵ می‌شود ۴۵؟ 5 × 9 = 45.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.divisibilityParity,
      chapterFa: 'جدول ضرب و بخش‌پذیری',
      prompt: 'عدد 38 زوج است یا فرد؟',
      storyTemplateFa:
          'پلاک خانه نگهبان {a} است؛ برای رد شدن بگو این عدد زوج است یا فرد؟',
      correctAnswer: 'زوج',
      choices: ['زوج', 'فرد', 'مضرب 5', 'مضرب 10'],
      stepHint: 'رقم یکان ۳۸ عدد ۸ است که زوج است.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.divisibilityParity,
      chapterFa: 'جدول ضرب و بخش‌پذیری',
      prompt: '1/3 از 12 سیب = ?',
      correctAnswer: '4',
      choices: ['4', '3', '6', '9'],
      stepHint: '۱۲ را به ۳ قسمت مساوی تقسیم کن: 12 ÷ 3 = 4.',
      difficulty: 1,
    ),

    // فصل ۳: محیط و مساحت (۷ سوال)
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.perimeterArea,
      chapterFa: 'محیط و مساحت',
      prompt: 'محیط مربع با ضلع 6 = ?',
      correctAnswer: '24',
      choices: ['24', '36', '12', '18'],
      stepHint: 'محیط مربع = ۴ × ضلع -> 4 × 6 = 24.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.perimeterArea,
      chapterFa: 'محیط و مساحت',
      prompt: 'مساحت مستطیل با طول 5 و عرض 3 = ?',
      correctAnswer: '15',
      choices: ['15', '16', '8', '10'],
      stepHint: 'مساحت مستطیل = طول × عرض -> 5 × 3 = 15.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.perimeterArea,
      chapterFa: 'محیط و مساحت',
      prompt: 'محیط مربع = 32 -> ضلع = ?',
      correctAnswer: '8',
      choices: ['8', '6', '16', '4'],
      stepHint: 'محیط را بر ۴ تقسیم کن: 32 ÷ 4 = 8.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.perimeterArea,
      chapterFa: 'محیط و مساحت',
      prompt: 'محیط مستطیل با طول 7 و عرض 2 = ?',
      correctAnswer: '18',
      choices: ['18', '14', '9', '16'],
      stepHint: '(7 + 2) × 2 = 18.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.perimeterArea,
      chapterFa: 'محیط و مساحت',
      prompt: 'مساحت مربع با ضلع 4 = ?',
      correctAnswer: '16',
      choices: ['16', '8', '12', '20'],
      stepHint: 'مساحت مربع = ضلع × ضلع -> 4 × 4 = 16.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.perimeterArea,
      chapterFa: 'محیط و مساحت',
      prompt: 'مساحت مستطیل با طول 8 و عرض 3 = ?',
      correctAnswer: '24',
      choices: ['24', '22', '11', '16'],
      stepHint: '8 × 3 = 24.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 3,
      topic: MathTopic.perimeterArea,
      chapterFa: 'محیط و مساحت',
      prompt: 'محیط مربع با ضلع 9 = ?',
      correctAnswer: '36',
      choices: ['36', '81', '18', '27'],
      stepHint: '4 × 9 = 36.',
      difficulty: 2,
    ),

    // =========================================================================
    // پایه‌های ۴ تا ۹ (بیش از ۲۰ سوال در هر مقطع، ۷ سوال در هر فصل)
    // =========================================================================
    // پایه چهارم
    SampleQuestionEntry(
      grade: 4,
      topic: MathTopic.multiplicationTable,
      chapterFa: 'ضرب و الگوها',
      prompt: '14 × 6 = ?',
      correctAnswer: '84',
      choices: ['84', '74', '94', '64'],
      stepHint: '(10 × 6) + (4 × 6) = 60 + 24 = 84.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 4,
      topic: MathTopic.multiplicationTable,
      chapterFa: 'ضرب و الگوها',
      prompt: '25 × 12 = ?',
      correctAnswer: '300',
      choices: ['300', '250', '320', '275'],
      stepHint: '12 × 25 = 3 × (4 × 25) = 300.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 4,
      topic: MathTopic.divisibilityParity,
      chapterFa: 'تقسیم و کسرها',
      prompt: '96 ÷ 6 = ?',
      correctAnswer: '16',
      choices: ['16', '14', '18', '12'],
      stepHint: '(60 ÷ 6) + (36 ÷ 6) = 10 + 6 = 16.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 4,
      topic: MathTopic.divisibilityParity,
      chapterFa: 'تقسیم و کسرها',
      prompt: '3/4 از 20 = ?',
      correctAnswer: '15',
      choices: ['15', '12', '16', '10'],
      stepHint: '(20 ÷ 4) × 3 = 5 × 3 = 15.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 4,
      topic: MathTopic.perimeterArea,
      chapterFa: 'هندسه و اندازه‌گیری',
      prompt: 'مساحت مثلث (قاعده 10، ارتفاع 6) = ?',
      correctAnswer: '30',
      choices: ['30', '60', '16', '20'],
      stepHint: '(10 × 6) ÷ 2 = 30.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 4,
      topic: MathTopic.additionSubtraction,
      chapterFa: 'اعشار و جمع/تفریق',
      prompt: '3.4 + 1.8 = ?',
      correctAnswer: '5.2',
      choices: ['5.2', '4.12', '5.12', '4.2'],
      stepHint: '3.4 + 1.8 = 5.2.',
      difficulty: 2,
    ),

    // پایه پنجم
    SampleQuestionEntry(
      grade: 5,
      topic: MathTopic.integers,
      chapterFa: 'اعداد صحیح و الگو',
      prompt: '-8 + 15 = ?',
      correctAnswer: '7',
      choices: ['7', '-7', '23', '-23'],
      stepHint: '15 - 8 = 7.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 5,
      topic: MathTopic.divisibilityParity,
      chapterFa: 'کسر، اعشار و درصد',
      prompt: '50% از 80 = ?',
      correctAnswer: '40',
      choices: ['40', '20', '60', '50'],
      stepHint: 'نصف ۸۰ برابر ۴۰ است.',
      difficulty: 1,
    ),
    SampleQuestionEntry(
      grade: 5,
      topic: MathTopic.perimeterArea,
      chapterFa: 'هندسه و حجم',
      prompt: 'حجم مکعب‌مستطیل (3، 4، 5) = ?',
      correctAnswer: '60',
      choices: ['60', '12', '24', '47'],
      stepHint: '3 × 4 × 5 = 60.',
      difficulty: 1,
    ),

    // پایه ششم
    SampleQuestionEntry(
      grade: 6,
      topic: MathTopic.integers,
      chapterFa: 'اعداد صحیح',
      prompt: '-12 - (-5) = ?',
      correctAnswer: '-7',
      choices: ['-7', '-17', '7', '17'],
      stepHint: '-12 + 5 = -7.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 6,
      topic: MathTopic.powersRoots,
      chapterFa: 'توان و عددنویسی',
      prompt: '2^5 = ?',
      correctAnswer: '32',
      choices: ['32', '10', '25', '64'],
      stepHint: '2×2×2×2×2 = 32.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 6,
      topic: MathTopic.perimeterArea,
      chapterFa: 'دایره و مساحت',
      prompt: 'مساحت دایره با شعاع 5 (π ≈ 3) = ?',
      correctAnswer: '75',
      choices: ['75', '30', '15', '150'],
      stepHint: '25 × 3 = 75.',
      difficulty: 2,
    ),

    // پایه هفتم
    SampleQuestionEntry(
      grade: 7,
      topic: MathTopic.integers,
      chapterFa: 'عددهای صحیح',
      prompt: '-15 + 9 - (-4) = ?',
      correctAnswer: '-2',
      choices: ['-2', '-10', '2', '-28'],
      stepHint: '-15 + 9 + 4 = -2.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 7,
      topic: MathTopic.algebraicExpressions,
      chapterFa: 'جبر و معادله',
      prompt: '5x + 3x - 2x = ?',
      correctAnswer: '6x',
      choices: ['6x', '10x', '8x', '6x²'],
      stepHint: '(5 + 3 - 2)x = 6x.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 7,
      topic: MathTopic.powersRoots,
      chapterFa: 'شمارنده و توان',
      prompt: '(-3)^3 = ?',
      correctAnswer: '-27',
      choices: ['-27', '27', '-9', '9'],
      stepHint: '(-3) × (-3) × (-3) = -27.',
      difficulty: 2,
    ),

    // پایه هشتم
    SampleQuestionEntry(
      grade: 8,
      topic: MathTopic.powersRoots,
      chapterFa: 'توان و جذر',
      prompt: '√196 = ?',
      correctAnswer: '14',
      choices: ['14', '16', '12', '24'],
      stepHint: '14 × 14 = 196.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 8,
      topic: MathTopic.linearEquations,
      chapterFa: 'معادله و عبارت جبری',
      prompt: '3x - 6 = 15  =>  x = ?',
      correctAnswer: '7',
      choices: ['7', '3', '9', '5'],
      stepHint: '3x = 21 -> x = 7.',
      difficulty: 2,
    ),
    SampleQuestionEntry(
      grade: 8,
      topic: MathTopic.perimeterArea,
      chapterFa: 'هندسه و حجم',
      prompt: 'وتر مثلث قائم‌الزاویه با ضلع‌های 6 و 8 = ?',
      correctAnswer: '10',
      choices: ['10', '14', '12', '7'],
      stepHint: '√(36 + 64) = √100 = 10.',
      difficulty: 2,
    ),

    // پایه نهم
    SampleQuestionEntry(
      grade: 9,
      topic: MathTopic.linearEquations,
      chapterFa: 'معادله خطی',
      prompt: '4x + 8 = 2x + 20  =>  x = ?',
      correctAnswer: '6',
      choices: ['6', '14', '4', '8'],
      stepHint: '2x = 12 -> x = 6.',
      difficulty: 3,
    ),
    SampleQuestionEntry(
      grade: 9,
      topic: MathTopic.coordinateLine,
      chapterFa: 'خط و مختصات',
      prompt: 'y = 3x - 2  (x = 4)  =>  y = ?',
      correctAnswer: '10',
      choices: ['10', '14', '12', '6'],
      stepHint: '3(4) - 2 = 10.',
      difficulty: 3,
    ),
    SampleQuestionEntry(
      grade: 9,
      topic: MathTopic.algebraicExpressions,
      chapterFa: 'عبارت‌های جبری',
      prompt: '(x + 3)(x + 2) = ?',
      correctAnswer: 'x² + 5x + 6',
      choices: ['x² + 5x + 6', 'x² + 6x + 5', 'x² + 5x + 5', 'x² + 6'],
      stepHint: 'x² + 5x + 6.',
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
