import 'dart:math';
import '../models/grade_level.dart';
import '../models/math_question.dart';
import 'question_bank.dart';

class QuestionGenerator {
  final Random _rng;

  QuestionGenerator({int? seed}) : _rng = Random(seed);

  MathQuestion generate({
    required int grade,
    MathTopic? topic,
    int difficulty = 1,
  }) {
    final bankCandidates = QuestionBank.forGrade(grade: grade, topic: topic);
    if (bankCandidates.isNotEmpty && _rng.nextDouble() < 0.65) {
      final entry = bankCandidates[_rng.nextInt(bankCandidates.length)];
      return entry.toMathQuestion('bank_${grade}_${_rng.nextInt(1 << 30)}');
    }

    final gradeInfo = GradeLevel.fromGrade(grade);
    final selectedTopic =
        topic ?? gradeInfo.topics[_rng.nextInt(gradeInfo.topics.length)];

    switch (selectedTopic) {
      case MathTopic.multiplicationTable:
        return _generateMultiplication(grade: grade, difficulty: difficulty);
      case MathTopic.additionSubtraction:
        return _generateAdditionSubtraction(grade: grade, difficulty: difficulty);
      case MathTopic.divisibilityParity:
        return _generateDivisibilityOrParity(grade: grade, difficulty: difficulty);
      case MathTopic.perimeterArea:
        return _generatePerimeterOrArea(grade: grade, difficulty: difficulty);
      case MathTopic.integers:
        return _generateIntegers(grade: grade, difficulty: difficulty);
      case MathTopic.powersRoots:
        return _generatePowersRoots(grade: grade, difficulty: difficulty);
      case MathTopic.algebraicExpressions:
        return _generateAlgebraicExpression(grade: grade, difficulty: difficulty);
      case MathTopic.linearEquations:
        return _generateLinearEquation(grade: grade, difficulty: difficulty);
      case MathTopic.coordinateLine:
        return _generateCoordinateSlopeOrValue(grade: grade, difficulty: difficulty);
    }
  }

  MathQuestion _generateAdditionSubtraction({
    required int grade,
    required int difficulty,
  }) {
    int a;
    int b;
    final isSub = _rng.nextBool();

    if (grade <= 1) {
      a = 2 + _rng.nextInt(8); // 2..9
      b = isSub ? 1 + _rng.nextInt(a) : 1 + _rng.nextInt(10 - a);
    } else if (grade <= 2) {
      a = 5 + _rng.nextInt(15);
      b = isSub ? 1 + _rng.nextInt(a) : 1 + _rng.nextInt(20 - a.clamp(1, 19));
    } else {
      final maxVal = grade <= 3 ? 40 + difficulty * 15 : 90 + difficulty * 20;
      a = 12 + _rng.nextInt(maxVal - 12);
      b = 5 + _rng.nextInt(min(a, 50));
    }

    final ans = isSub ? (a - b) : (a + b);
    final op = isSub ? '-' : '+';

    final distractors = <String>{
      '${ans + 10}',
      '${max(0, ans - 10)}',
      '${ans + 2}',
      '${max(0, ans - 2)}',
    }..remove('$ans');

    return MathQuestion(
      id: 'addsub_${_rng.nextInt(1 << 30)}',
      grade: grade,
      topic: MathTopic.additionSubtraction,
      prompt: '$a $op $b = ?',
      correctAnswer: '$ans',
      choices: _buildChoices('$ans', distractors),
      stepHint: isSub
          ? 'ابتدا دهگان را کم کن و بعد یکان را از باقیمانده کم کن.'
          : 'ابتدا دهگان‌ها را با هم جمع کن و سپس یکان‌ها را اضافه کن.',
      difficulty: difficulty,
    );
  }

  MathQuestion _generateDivisibilityOrParity({
    required int grade,
    required int difficulty,
  }) {
    final askDivisor = grade >= 3 && _rng.nextBool();
    if (askDivisor) {
      final divisor = [2, 3, 5, 9][_rng.nextInt(grade >= 5 ? 4 : 3)];
      final quotient = 3 + _rng.nextInt(10 + difficulty * 2);
      final dividend = divisor * quotient;
      final distractors = <String>{
        '$quotient',
        '${quotient + 1}',
        '${dividend + divisor}',
        '${max(1, dividend - 1)}',
      }..remove('$dividend');

      return MathQuestion(
        id: 'div_${_rng.nextInt(1 << 30)}',
        grade: grade,
        topic: MathTopic.divisibilityParity,
        prompt: '$dividend ÷ $divisor = ?',
        correctAnswer: '$quotient',
        choices: _buildChoices('$quotient', distractors),
        stepHint: 'ببین $divisor در چند ضرب شود تا به $dividend برسی.',
        difficulty: difficulty,
      );
    }

    final n = grade <= 2 ? 1 + _rng.nextInt(20) : 10 + _rng.nextInt(80);
    final ans = n.isEven ? 'زوج' : 'فرد';
    return MathQuestion(
      id: 'par_${_rng.nextInt(1 << 30)}',
      grade: grade,
      topic: MathTopic.divisibilityParity,
      prompt: 'عدد $n زوج است یا فرد؟',
      correctAnswer: ans,
      choices: ['زوج', 'فرد', 'مضرب ۱۰', 'بخش‌پذیر بر ۵'],
      stepHint:
          'به رقم یکان عدد ($n) نگاه کن؛ رقم‌های ۰، ۲، ۴، ۶ و ۸ زوج هستند.',
      difficulty: difficulty,
    );
  }

  MathQuestion _generatePerimeterOrArea({
    required int grade,
    required int difficulty,
  }) {
    final w = 3 + _rng.nextInt(7 + difficulty);
    final h = 2 + _rng.nextInt(6 + difficulty);
    final calcArea = _rng.nextBool();
    final ans = calcArea ? (w * h) : (2 * (w + h));

    final distractors = <String>{
      '${w * h}',
      '${2 * (w + h)}',
      '${w + h}',
      '${ans + 4}',
    }..remove('$ans');

    return MathQuestion(
      id: 'geo_${_rng.nextInt(1 << 30)}',
      grade: grade,
      topic: MathTopic.perimeterArea,
      prompt: calcArea
          ? 'مساحت مستطیل با طول $w و عرض $h = ?'
          : 'محیط مستطیل با طول $w و عرض $h = ?',
      correctAnswer: '$ans',
      choices: _buildChoices('$ans', distractors),
      stepHint: calcArea
          ? 'مساحت مستطیل برابر است با: طول × عرض ($w × $h)'
          : 'محیط مستطیل برابر است با: (طول + عرض) × ۲',
      difficulty: difficulty,
    );
  }

  MathQuestion _generateMultiplication({
    required int grade,
    required int difficulty,
  }) {
    final maxFactor = grade <= 2 ? 5 : (grade <= 4 ? 10 : 12);
    final a = 2 + _rng.nextInt(maxFactor - 1);
    final b = 2 + _rng.nextInt(maxFactor - 1);
    final answer = a * b;

    final distractors = <String>{
      '${(a + 1) * b}',
      '${a * (b + 1)}',
      '${max(2, (a - 1) * b)}',
      '${a + b}',
    }..remove('$answer');

    return MathQuestion(
      id: 'mul_${_rng.nextInt(1 << 30)}',
      grade: grade,
      topic: MathTopic.multiplicationTable,
      prompt: '$a × $b = ?',
      correctAnswer: '$answer',
      choices: _buildChoices('$answer', distractors),
      stepHint:
          '$a را $b بار با هم جمع کن (یا از حاصل $a × ${b - 1} شروع کن).',
      difficulty: difficulty,
    );
  }

  MathQuestion _generateIntegers({
    required int grade,
    required int difficulty,
  }) {
    final bound = grade <= 5 ? 8 : (grade <= 6 ? 12 : 20);
    int randNonZero() {
      final v = _rng.nextInt(bound) + 1;
      return _rng.nextBool() ? v : -v;
    }

    final a = randNonZero();
    final b = randNonZero();
    final isSub = _rng.nextBool();
    final result = isSub ? (a - b) : (a + b);
    final op = isSub ? '-' : '+';

    final distractors = <String>{
      '${a + b}',
      '${a - b}',
      '${-result}',
      '${result + 2}',
    }..remove('$result');

    return MathQuestion(
      id: 'int_${_rng.nextInt(1 << 30)}',
      grade: grade,
      topic: MathTopic.integers,
      prompt: '$a $op ($b) = ?',
      correctAnswer: '$result',
      choices: _buildChoices('$result', distractors),
      stepHint: isSub
          ? 'قرینه عدد دوم را با عدد اول جمع کن: $a + (${-b})'
          : 'هم‌علامت‌ها را جمع کن و علامت مشترک را بگذار.',
      difficulty: difficulty,
    );
  }

  MathQuestion _generatePowersRoots({
    required int grade,
    required int difficulty,
  }) {
    final useRoot = grade >= 8 && _rng.nextBool();
    if (useRoot) {
      final root = 2 + _rng.nextInt(11);
      final square = root * root;
      final distractors = <String>{
        '${root + 1}',
        '${max(1, root - 1)}',
        '${square ~/ 2}',
        '${root * 2}',
      }..remove('$root');

      return MathQuestion(
        id: 'rt_${_rng.nextInt(1 << 30)}',
        grade: grade,
        topic: MathTopic.powersRoots,
        prompt: '√$square = ?',
        correctAnswer: '$root',
        choices: _buildChoices('$root', distractors),
        stepHint: 'چه عددی به توان ۲ برسد برابر $square می‌شود؟',
        difficulty: difficulty,
      );
    }

    final base = 2 + _rng.nextInt(grade <= 7 ? 5 : 8);
    final exp = (grade <= 6 || difficulty == 1) ? 2 : (2 + _rng.nextInt(2));
    int ans = 1;
    for (int i = 0; i < exp; i++) {
      ans *= base;
    }

    final distractors = <String>{
      '${base * exp}',
      '${ans + base}',
      '${max(1, ans - base)}',
      '${base * base}',
    }..remove('$ans');

    return MathQuestion(
      id: 'pw_${_rng.nextInt(1 << 30)}',
      grade: grade,
      topic: MathTopic.powersRoots,
      prompt: '$base^$exp = ?',
      correctAnswer: '$ans',
      choices: _buildChoices('$ans', distractors),
      stepHint: '$base را $exp بار در خودش ضرب کن.',
      difficulty: difficulty,
    );
  }

  MathQuestion _generateAlgebraicExpression({
    required int grade,
    required int difficulty,
  }) {
    final c1 = 2 + _rng.nextInt(7);
    final c2 = 1 + _rng.nextInt(7);
    final sub = _rng.nextBool() && c1 > c2;
    final sum = sub ? (c1 - c2) : (c1 + c2);
    final op = sub ? '-' : '+';

    final distractors = <String>{
      '${c1 + c2}x',
      '${(c1 - c2).abs()}x',
      '${sum}x²',
      '${sum + 1}x',
    }..remove('${sum}x');

    return MathQuestion(
      id: 'alg_${_rng.nextInt(1 << 30)}',
      grade: grade,
      topic: MathTopic.algebraicExpressions,
      prompt: '${c1}x $op ${c2}x = ?',
      correctAnswer: '${sum}x',
      choices: _buildChoices('${sum}x', distractors),
      stepHint: 'ضریب‌های جمله متشابه x را با هم ترکیب کن.',
      difficulty: difficulty,
    );
  }

  MathQuestion _generateLinearEquation({
    required int grade,
    required int difficulty,
  }) {
    final a = 2 + _rng.nextInt(5);
    final x = 1 + _rng.nextInt(9);
    final b = 1 + _rng.nextInt(12);
    final rhs = a * x + b;

    final distractors = <String>{
      '${x + 1}',
      '${max(1, x - 1)}',
      '${rhs - b}',
      '${(rhs + b) ~/ a}',
    }..remove('$x');

    return MathQuestion(
      id: 'eq_${_rng.nextInt(1 << 30)}',
      grade: grade,
      topic: MathTopic.linearEquations,
      prompt: '${a}x + $b = $rhs   ⇒   x = ?',
      correctAnswer: '$x',
      choices: _buildChoices('$x', distractors),
      stepHint: 'ابتدا $b را از دو طرف کم کن، سپس حاصل را بر $a تقسیم کن.',
      difficulty: difficulty,
    );
  }

  MathQuestion _generateCoordinateSlopeOrValue({
    required int grade,
    required int difficulty,
  }) {
    final m = 1 + _rng.nextInt(4);
    final b = _rng.nextInt(6);
    final x = 1 + _rng.nextInt(5);
    final y = m * x + b;

    final distractors = <String>{
      '${m * x}',
      '${y + m}',
      '${max(0, y - b)}',
      '${m + b + x}',
    }..remove('$y');

    final lineExpr = b == 0 ? 'y = ${m}x' : 'y = ${m}x + $b';

    return MathQuestion(
      id: 'crd_${_rng.nextInt(1 << 30)}',
      grade: grade,
      topic: MathTopic.coordinateLine,
      prompt: '$lineExpr   (x = $x)   ⇒   y = ?',
      correctAnswer: '$y',
      choices: _buildChoices('$y', distractors),
      stepHint: 'مقدار x = $x را در ضابطه خط جای‌گذاری کن تا y به‌دست آید.',
      difficulty: difficulty,
    );
  }

  List<String> _buildChoices(String correct, Set<String> distractors) {
    final pool = <String>[correct];
    for (final d in distractors) {
      if (pool.length < 4 && d != correct) {
        pool.add(d);
      }
    }
    var fallback = 1;
    while (pool.length < 4) {
      final candidate = '$fallback';
      if (!pool.contains(candidate) && candidate != correct) {
        pool.add(candidate);
      }
      fallback++;
    }
    pool.shuffle(_rng);
    return pool;
  }
}
