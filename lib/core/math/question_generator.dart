import 'dart:math';
import '../models/grade_level.dart';
import '../models/math_question.dart';
import 'question_bank.dart';

class QuestionGenerator {
  final Random _rng;
  final Set<String> _usedKeys = <String>{};

  QuestionGenerator({int? seed}) : _rng = Random(seed);

  void resetSessionHistory() {
    _usedKeys.clear();
  }

  static String normalizeAnswer(String input) {
    return input
        .trim()
        .replaceAll('۰', '0')
        .replaceAll('۱', '1')
        .replaceAll('۲', '2')
        .replaceAll('۳', '3')
        .replaceAll('۴', '4')
        .replaceAll('۵', '5')
        .replaceAll('۶', '6')
        .replaceAll('۷', '7')
        .replaceAll('۸', '8')
        .replaceAll('۹', '9')
        .replaceAll('×', '*')
        .replaceAll('x', '*')
        .replaceAll('X', '*')
        .replaceAll('÷', '/')
        .replaceAll(' ', '')
        .toLowerCase();
  }

  /// تولید یک مسئله از استخر تا ۵۰۰ مسئله‌ای هر مقطع بدون تکرار
  MathQuestion generate({
    required int grade,
    MathTopic? topic,
    int difficulty = 1,
    int stageNumber = 1,
    int episodeIndex = 1,
  }) {
    final gradeInfo = GradeLevel.fromGrade(grade);
    final topics = gradeInfo.topics;

    // تلاش برای ساخت/انتخاب مسئله غیرتکراری از استخر تا ۵۰۰تایی هر مقطع
    for (int attempt = 0; attempt < 500; attempt++) {
      final selectedTopic =
          topic ?? topics[(attempt + stageNumber + episodeIndex) % topics.length];
      final candidate = _buildCandidate(
        grade: grade,
        topic: selectedTopic,
        difficulty: difficulty,
        stageNumber: stageNumber,
        episodeIndex: episodeIndex,
        variantIndex: attempt,
      );
      final sig = '${grade}_${selectedTopic.name}_${candidate.prompt}';
      if (!_usedKeys.contains(sig)) {
        _usedKeys.add(sig);
        return candidate;
      }
    }

    // اگر کل استخر ۵۰۰تایی در یک نشست مصرف شد، چرخه را تازه می‌کنیم
    _usedKeys.clear();
    final fallbackTopic = topic ?? topics.first;
    final fallback = _buildCandidate(
      grade: grade,
      topic: fallbackTopic,
      difficulty: difficulty,
      stageNumber: stageNumber,
      episodeIndex: episodeIndex,
      variantIndex: 1,
    );
    _usedKeys.add('${grade}_${fallbackTopic.name}_${fallback.prompt}');
    return fallback;
  }

  MathQuestion _buildCandidate({
    required int grade,
    required MathTopic topic,
    required int difficulty,
    required int stageNumber,
    required int episodeIndex,
    required int variantIndex,
  }) {
    final storyArc = _storyPrefix(
      grade: grade,
      stageNumber: stageNumber,
      episodeIndex: episodeIndex,
    );

    // در برخی گام‌ها از بانک نمونه سوال واقعی استفاده می‌شود و در بقیه از الگوهای متنوع
    final bankItems = QuestionBank.forGrade(grade: grade, topic: topic);
    if (bankItems.isNotEmpty && variantIndex % 3 == 0) {
      final base = bankItems[(stageNumber + episodeIndex + variantIndex) %
          bankItems.length];
      final enrichedPrompt = '$storyArc\n${base.prompt}';
      return base.toMathQuestion(
        'q_${grade}_${stageNumber}_${episodeIndex}_$variantIndex',
        customPrompt: enrichedPrompt,
      );
    }

    switch (topic) {
      case MathTopic.additionSubtraction:
        return _makeAddSub(
          grade: grade,
          difficulty: difficulty,
          storyArc: storyArc,
          variant: variantIndex,
        );
      case MathTopic.multiplicationTable:
        return _makeMul(
          grade: grade,
          difficulty: difficulty,
          storyArc: storyArc,
          variant: variantIndex,
        );
      case MathTopic.divisibilityParity:
        return _makeDivParity(
          grade: grade,
          difficulty: difficulty,
          storyArc: storyArc,
          variant: variantIndex,
        );
      case MathTopic.perimeterArea:
        return _makeGeo(
          grade: grade,
          difficulty: difficulty,
          storyArc: storyArc,
          variant: variantIndex,
        );
      case MathTopic.integers:
        return _makeIntegers(
          grade: grade,
          difficulty: difficulty,
          storyArc: storyArc,
          variant: variantIndex,
        );
      case MathTopic.powersRoots:
        return _makePowerRoot(
          grade: grade,
          difficulty: difficulty,
          storyArc: storyArc,
          variant: variantIndex,
        );
      case MathTopic.algebraicExpressions:
        return _makeAlgebra(
          grade: grade,
          difficulty: difficulty,
          storyArc: storyArc,
          variant: variantIndex,
        );
      case MathTopic.linearEquations:
        return _makeLinearEq(
          grade: grade,
          difficulty: difficulty,
          storyArc: storyArc,
          variant: variantIndex,
        );
      case MathTopic.coordinateLine:
        return _makeCoord(
          grade: grade,
          difficulty: difficulty,
          storyArc: storyArc,
          variant: variantIndex,
        );
    }
  }

  /// روایت پیوسته هر مرحله (۱۰ قسمت به هم‌پیوسته در هر مرحله، تا ۲۰ مرحله)
  String _storyPrefix({
    required int grade,
    required int stageNumber,
    required int episodeIndex,
  }) {
    final safeStage = stageNumber.clamp(1, 20);
    final safeEp = episodeIndex.clamp(1, 10);

    final heroNames = [
      'علی و خواهرش',
      'سارا در برج ساعت',
      'کیان در کارگاه پل‌سازی',
      'باران در رصدخانه',
      'آرش در دره آینه‌ها',
    ];
    final hero = heroNames[(safeStage + grade) % heroNames.length];

    final arcTitles = [
      'ماجرای شروع حرکت و باز کردن مسیر',
      'ملاقات با مانع اول و تقسیم وسایل',
      'عبور از گذرگاه شمارش و الگوها',
      'حل معمای قفل میانی مسیر',
      'رسیدن به نقطه عطف داستان',
      'پاسخ به چالش نگهبان مسیر',
      'آماده‌سازی برای بخش پایانی مرحله',
      'عبور از آخرین پل چوبی',
      'کشف رمز دروازه خروج',
      'تکمیل ماموریت مرحله و حرکت به مرحله بعد',
    ];
    return 'مرحله $safeStage از ۲۰ | قسمت $safeEp از ۱۰ ($hero — ${arcTitles[safeEp - 1]}):';
  }

  MathQuestion _makeAddSub({
    required int grade,
    required int difficulty,
    required String storyArc,
    required int variant,
  }) {
    final a = 10 + ((variant * 7 + difficulty * 11) % 85);
    final b = 2 + ((variant * 5 + difficulty * 3) % max(3, a - 1));
    final isSub = variant.isEven;
    final ans = isSub ? (a - b) : (a + b);
    final op = isSub ? '-' : '+';

    final narrative = isSub
        ? '$storyArc در ابتدای این قدم $a امتیاز/مورد داریم و $b مورد مصرف می‌شود؛ باقی‌مانده چقدر است؟'
        : '$storyArc ابتدا $a واحد ذخیره داریم و $b واحد دیگر اضافه می‌شود؛ جمع کل چیست؟';

    return MathQuestion(
      id: 'addsub_$variant',
      grade: grade,
      topic: MathTopic.additionSubtraction,
      prompt: '$narrative\n$a $op $b = ?',
      correctAnswer: '$ans',
      choices: _fourChoices('$ans', ['${ans + 1}', '${ans - 1}', '${ans + 3}']),
      stepHint: isSub
          ? 'از $a مقدار $b را کم کن: $a - $b = $ans.'
          : 'مقدار $a و $b را با هم جمع کن: $a + $b = $ans.',
      difficulty: difficulty,
    );
  }

  MathQuestion _makeMul({
    required int grade,
    required int difficulty,
    required String storyArc,
    required int variant,
  }) {
    final a = 2 + ((variant + difficulty) % 10);
    final b = 2 + ((variant * 3) % 9);
    final ans = a * b;
    return MathQuestion(
      id: 'mul_$variant',
      grade: grade,
      topic: MathTopic.multiplicationTable,
      prompt:
          '$storyArc در هر $a ردیف، $b نشانه‌گذار قرار دارد؛ کل آن‌ها چند تاست؟\n$a × $b = ?',
      correctAnswer: '$ans',
      choices:
          _fourChoices('$ans', ['${ans + a}', '${max(1, ans - b)}', '${a + b}']),
      stepHint: '$a را $b بار جمع کن یا ضرب کن: $a × $b = $ans.',
      difficulty: difficulty,
    );
  }

  MathQuestion _makeDivParity({
    required int grade,
    required int difficulty,
    required String storyArc,
    required int variant,
  }) {
    final divisor = 2 + (variant % 7);
    final quotient = 2 + ((variant + difficulty) % 11);
    final dividend = divisor * quotient;
    return MathQuestion(
      id: 'div_$variant',
      grade: grade,
      topic: MathTopic.divisibilityParity,
      prompt:
          '$storyArc $dividend واحد بین $divisor بخش مساوی تقسیم می‌شود؛ سهم هر بخش چیست؟\n$dividend ÷ $divisor = ?',
      correctAnswer: '$quotient',
      choices: _fourChoices(
        '$quotient',
        ['${quotient + 1}', '${max(1, quotient - 1)}', '${quotient + 2}'],
      ),
      stepHint: '$dividend را بر $divisor تقسیم کن: $quotient.',
      difficulty: difficulty,
    );
  }

  MathQuestion _makeGeo({
    required int grade,
    required int difficulty,
    required String storyArc,
    required int variant,
  }) {
    final w = 3 + (variant % 9);
    final h = 2 + ((variant + 1) % 7);
    final isArea = variant.isEven;
    final ans = isArea ? (w * h) : (2 * (w + h));
    final label = isArea ? 'مساحت مستطیل' : 'محیط مستطیل';
    final formula = isArea ? '$w × $h' : '2 × ($w + $h)';
    return MathQuestion(
      id: 'geo_$variant',
      grade: grade,
      topic: MathTopic.perimeterArea,
      prompt: '$storyArc برای ساخت قطعه زمین با طول $w و عرض $h، $label چقدر است؟',
      correctAnswer: '$ans',
      choices: _fourChoices('$ans', ['${ans + 2}', '${max(1, ans - 2)}', '${w + h}']),
      stepHint: 'فرمول را حساب کن ($formula) -> $ans.',
      difficulty: difficulty,
    );
  }

  MathQuestion _makeIntegers({
    required int grade,
    required int difficulty,
    required String storyArc,
    required int variant,
  }) {
    final a = -15 + (variant % 25);
    final b = -10 + ((variant * 2) % 18);
    final ans = a + b;
    return MathQuestion(
      id: 'int_$variant',
      grade: grade,
      topic: MathTopic.integers,
      prompt: '$storyArc دمای/مقدار اولیه $a است و با تغییر ($b) به کجا می‌رسد؟\n$a + ($b) = ?',
      correctAnswer: '$ans',
      choices: _fourChoices('$ans', ['${-ans}', '${ans + 3}', '${ans - 3}']),
      stepHint: 'علامت‌ها و قدر مطلق‌ها را بررسی کن: $a + ($b) = $ans.',
      difficulty: difficulty,
    );
  }

  MathQuestion _makePowerRoot({
    required int grade,
    required int difficulty,
    required String storyArc,
    required int variant,
  }) {
    if (grade >= 8 && variant.isOdd) {
      final r = 2 + (variant % 12);
      final sq = r * r;
      return MathQuestion(
        id: 'rt_$variant',
        grade: grade,
        topic: MathTopic.powersRoots,
        prompt: '$storyArc برای باز کردن قفل عددی، ریشه دوم $sq را بیاب:\n√$sq = ?',
        correctAnswer: '$r',
        choices: _fourChoices('$r', ['${r + 1}', '${max(1, r - 1)}', '${r * 2}']),
        stepHint: 'چه عددی به توان ۲ برسد $sq می‌شود؟ $r.',
        difficulty: difficulty,
      );
    }
    final base = 2 + (variant % 5);
    final exp = 2 + (variant % 2);
    final ans = pow(base, exp).toInt();
    return MathQuestion(
      id: 'pw_$variant',
      grade: grade,
      topic: MathTopic.powersRoots,
      prompt: '$storyArc توان پله در این بخش $base به توان $exp است؛ مقدارش چیست؟\n$base^$exp = ?',
      correctAnswer: '$ans',
      choices: _fourChoices('$ans', ['${base * exp}', '${ans + 2}', '${max(1, ans - 2)}']),
      stepHint: '$base را $exp بار در خودش ضرب کن: $ans.',
      difficulty: difficulty,
    );
  }

  MathQuestion _makeAlgebra({
    required int grade,
    required int difficulty,
    required String storyArc,
    required int variant,
  }) {
    final c1 = 2 + (variant % 7);
    final c2 = 1 + ((variant + 2) % 6);
    final sum = c1 + c2;
    return MathQuestion(
      id: 'alg_$variant',
      grade: grade,
      topic: MathTopic.algebraicExpressions,
      prompt: '$storyArc عبارت رمز را ساده کن تا مسیر باز شود:\n${c1}x + ${c2}x = ?',
      correctAnswer: '${sum}x',
      choices: _fourChoices('${sum}x', ['${sum + 1}x', '${max(1, sum - 1)}x', '${sum}x²']),
      stepHint: 'ضریب‌های x را جمع کن: ($c1 + $c2)x = ${sum}x.',
      difficulty: difficulty,
    );
  }

  MathQuestion _makeLinearEq({
    required int grade,
    required int difficulty,
    required String storyArc,
    required int variant,
  }) {
    final a = 2 + (variant % 4);
    final x = 1 + ((variant + 1) % 9);
    final b = 1 + (variant % 8);
    final rhs = a * x + b;
    return MathQuestion(
      id: 'eq_$variant',
      grade: grade,
      topic: MathTopic.linearEquations,
      prompt: '$storyArc برای تعادل ترازو مقدار x را پیدا کن:\n${a}x + $b = $rhs -> x = ?',
      correctAnswer: '$x',
      choices: _fourChoices('$x', ['${x + 1}', '${max(1, x - 1)}', '${x + 2}']),
      stepHint: 'ابتدا $b را از دو طرف کم کن و سپس بر $a تقسیم کن: x = $x.',
      difficulty: difficulty,
    );
  }

  MathQuestion _makeCoord({
    required int grade,
    required int difficulty,
    required String storyArc,
    required int variant,
  }) {
    final m = 1 + (variant % 4);
    final b = variant % 5;
    final x = 1 + ((variant + 1) % 5);
    final y = m * x + b;
    return MathQuestion(
      id: 'crd_$variant',
      grade: grade,
      topic: MathTopic.coordinateLine,
      prompt: '$storyArc با ضابطه y = ${m}x + $b و x = $x مقدار y را بیاب:\ny = ?',
      correctAnswer: '$y',
      choices: _fourChoices('$y', ['${y + 1}', '${max(0, y - 1)}', '${y + m}']),
      stepHint: 'x = $x را در ضابطه قرار بده: $m($x) + $b = $y.',
      difficulty: difficulty,
    );
  }

  List<String> _fourChoices(String correct, List<String> candidates) {
    final out = <String>[correct];
    for (final c in candidates) {
      if (out.length < 4 && c != correct && !out.contains(c)) {
        out.add(c);
      }
    }
    var n = 1;
    while (out.length < 4) {
      final extra = '${int.tryParse(correct) != null ? int.parse(correct) + n * 4 : 'گزینه $n'}';
      if (extra != correct && !out.contains(extra)) {
        out.add(extra);
      }
      n++;
    }
    out.shuffle(_rng);
    return out;
  }
}
