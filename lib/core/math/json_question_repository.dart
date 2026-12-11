import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/grade_level.dart';
import '../models/math_question.dart';
import 'answer_normalizer.dart';

class JsonChapter {
  final int index;
  final String titleFa;
  final String storyFa;
  final int questionCount;
  const JsonChapter({
    required this.index,
    required this.titleFa,
    required this.storyFa,
    required this.questionCount,
  });
}

/// بارگذار بانک JSON بدون وابستگی به AssetManifest (پایدار در همه نسخه‌ها).
/// فهرست فایل‌ها از index.json تولیدشده در CI خوانده می‌شود؛ در نبود آن،
/// به قرارداد نام‌گذاری و نام‌های شناخته‌شده برمی‌گردد.
class JsonQuestionRepository {
  JsonQuestionRepository._();

  static final Map<int, List<MathQuestion>> _byGrade = {};
  static final Map<int, List<JsonChapter>> _chapters = {};

  static Future<void> loadAll() async {
    final names = <String>{};

    // ۱) فهرست تولیدشده در زمان بیلد (فقط rootBundle + jsonDecode).
    try {
      final idxRaw = await rootBundle.loadString('assets/questions/index.json');
      final decoded = jsonDecode(idxRaw);
      if (decoded is List) {
        for (final e in decoded) {
          final n = e.toString().trim();
          if (n.isNotEmpty && n.endsWith('.json') && n != 'index.json') {
            names.add(n);
          }
        }
      }
    } catch (_) {
      // index نبود: به fallback می‌رویم.
    }

    // ۲) fallback: قرارداد نام‌گذاری + نام‌های فعلی مخزن
    if (names.isEmpty) {
      for (int g = 1; g <= 12; g++) {
        names.add('grade_$g.json');
      }
      names.addAll(const [
        'پایه چهارم.json',
        'riazi_paye_8.json',
        'riazi_paye_9.json',
      ]);
    }

    for (final n in names) {
      final path = 'assets/questions/$n';
      try {
        final raw = await rootBundle.loadString(path);
        _ingest(jsonDecode(raw), fallbackGrade: _gradeFromPath(path));
      } catch (_) {
        // فایل خراب/ناخوانا: نادیده گرفته می‌شود تا بازی نشکند.
      }
    }
  }

  static int? _gradeFromPath(String path) {
    final name = path.split('/').last;
    final m = RegExp(r'(\d+)').firstMatch(name);
    return m == null ? null : int.tryParse(m.group(1)!);
  }

  static List<MathQuestion> forGrade(int grade) =>
      List.unmodifiable(_byGrade[grade] ?? const []);

  static List<MathQuestion> forGradeTopic(int grade, MathTopic? topic) {
    final all = _byGrade[grade] ?? const [];
    if (topic == null) return List.unmodifiable(all);
    final filtered = all.where((q) => q.topic == topic).toList();
    return List.unmodifiable(filtered.isNotEmpty ? filtered : all);
  }

  static List<JsonChapter> chaptersFor(int grade) =>
      List.unmodifiable(_chapters[grade] ?? const []);

  // ─── پاک‌سازی بازگشتی کلید/مقدار ───
  static dynamic _clean(dynamic node) {
    if (node is Map) {
      return node.map((k, v) => MapEntry(k.toString().trim(), _clean(v)));
    }
    if (node is List) return node.map(_clean).toList();
    if (node is String) return node.trim();
    return node;
  }

  static String _s(dynamic v) => v == null ? '' : v.toString().trim();

  static void _ingest(dynamic rootRaw, {int? fallbackGrade}) {
    final root = _clean(rootRaw);
    if (root is! Map) return;
    final grade = int.tryParse(_s(root['grade'])) ?? fallbackGrade;
    if (grade == null) return;

    final chaptersRaw = root['chapters'];
    if (chaptersRaw is! List) return;

    final raws = <_Raw>[];
    final chapters = <JsonChapter>[];

    for (final chRaw in chaptersRaw) {
      if (chRaw is! Map) continue;
      final idx = int.tryParse(_s(chRaw['chapter'])) ?? (chapters.length + 1);
      final title = _s(chRaw['title']);
      final qsRaw = chRaw['questions'];
      if (qsRaw is! List) continue;
      for (final qRaw in qsRaw) {
        if (qRaw is! Map) continue;
        raws.add(_Raw(
          grade: grade,
          chapter: idx,
          chapterTitle: title,
          id: _s(qRaw['id']),
          type: _s(qRaw['type']),
          question: _s(qRaw['question']),
          options: (qRaw['options'] is List)
              ? (qRaw['options'] as List).map(_s).toList()
              : const [],
          answerRaw: qRaw['answer'] is bool ? '' : _s(qRaw['answer']),
          answerBool: qRaw['answer'] is bool ? qRaw['answer'] as bool : null,
          explanation: _s(qRaw['explanation']),
          difficulty: _s(qRaw['difficulty']),
        ));
      }
      chapters.add(JsonChapter(
        index: idx,
        titleFa: title,
        storyFa: _chapterStory(grade, idx),
        questionCount: qsRaw.length,
      ));
    }

    final prosePool = <String>{};
    for (final r in raws) {
      if (r.type == 'short_answer' &&
          !AnswerNormalizer.isPureNumber(r.answerRaw)) {
        prosePool.add(r.answerRaw);
      }
    }

    final converted = <MathQuestion>[];
    for (final r in raws) {
      final q = _convert(r, prosePool);
      if (q != null) converted.add(q);
    }

    final existing = _byGrade[grade];
    if (existing == null) {
      _byGrade[grade] = converted;
    } else {
      existing.addAll(converted);
    }

    final ch = (_chapters[grade] ??= <JsonChapter>[]);
    for (final c in chapters) {
      ch.removeWhere((e) => e.index == c.index);
      ch.add(c);
    }
    ch.sort((a, b) => a.index.compareTo(b.index));
  }

  static int _convertedId = 0;

  static MathQuestion? _convert(_Raw r, Set<String> prosePool) {
    if (r.question.isEmpty) return null;
    final topic = _mapTopic(r.grade, r.chapter, r.chapterTitle);
    final difficulty = _difficulty(r.difficulty);

    String primary;
    List<String> choices;
    List<String> accept;

    if (r.type == 'true_false') {
      primary = (r.answerBool ?? false) ? 'درست' : 'نادرست';
      choices = ['درست', 'نادرست'];
      accept = [primary];
    } else if (r.type == 'multiple_choice') {
      primary = r.answerRaw;
      final opts = <String>[];
      for (final o in r.options) {
        if (o.isNotEmpty && !opts.contains(o)) opts.add(o);
      }
      if (!opts.contains(primary)) opts.insert(0, primary);
      while (opts.length < 4) {
        final pad = _numericPad(primary, opts);
        if (!opts.contains(pad)) opts.add(pad);
      }
      choices = opts.take(4).toList();
      accept = AnswerNormalizer.alternatives(r.answerRaw);
      if (accept.isEmpty) accept = [primary];
    } else {
      if (AnswerNormalizer.isPureNumber(r.answerRaw)) {
        final n = int.tryParse(AnswerNormalizer.normalize(r.answerRaw)) ?? 0;
        primary = AnswerNormalizer.toFa(n);
        choices = _numericChoices(n);
        accept = [n.toString()];
      } else {
        primary = r.answerRaw;
        accept = AnswerNormalizer.alternatives(r.answerRaw);
        if (accept.isEmpty) accept = [primary];
        final distractors = <String>[];
        for (final p in prosePool) {
          if (p != primary && !distractors.contains(p)) distractors.add(p);
          if (distractors.length >= 3) break;
        }
        var pad = 1;
        while (distractors.length < 3) {
          final cand = AnswerNormalizer.toFa(pad);
          if (cand != primary && !distractors.contains(cand)) {
            distractors.add(cand);
          }
          pad++;
        }
        choices = [primary, ...distractors];
      }
    }

    choices = choices.toSet().toList();
    if (!choices.contains(primary)) choices.insert(0, primary);
    while (choices.length < 4) {
      final pad = _numericPad(primary, choices);
      if (!choices.contains(pad)) choices.add(pad);
    }
    choices.shuffle();

    return MathQuestion(
      id: r.id.isEmpty
          ? 'json_${r.grade}_${r.chapter}_${_convertedId++}'
          : r.id,
      grade: r.grade,
      topic: topic,
      prompt: r.question,
      correctAnswer: primary,
      choices: choices.take(4).toList(),
      stepHint: r.explanation.isEmpty ? 'به مفهوم فصل فکر کن.' : r.explanation,
      difficulty: difficulty,
      accept: accept,
      chapterFa: r.chapterTitle,
    );
  }

  static List<String> _numericChoices(int n) {
    final set = <int>{n};
    const cands = [1, -1, 10, 2, -10, 20];
    for (final c in cands) {
      final v = n + c;
      if (v >= 0 && v != n) set.add(v);
      if (set.length >= 4) break;
    }
    var pad = 1;
    while (set.length < 4) {
      if (pad != n) set.add(pad);
      pad++;
    }
    return set.map(AnswerNormalizer.toFa).toList();
  }

  static String _numericPad(String primary, List<String> existing) {
    final nums = AnswerNormalizer.numbersIn(primary);
    final base = nums.isNotEmpty ? nums.first : 1;
    var cand = base + 1;
    while (existing.contains(AnswerNormalizer.toFa(cand))) {
      cand++;
    }
    return AnswerNormalizer.toFa(cand);
  }

  static int _difficulty(String d) {
    switch (d.toLowerCase()) {
      case 'easy':
        return 1;
      case 'medium':
        return 2;
      case 'hard':
        return 3;
      default:
        return 1;
    }
  }

  static MathTopic _mapTopic(int grade, int chapter, String title) {
    if (grade <= 6) {
      if (title.contains('ضرب') || title.contains('تقسیم')) {
        return MathTopic.multiplicationTable;
      }
      if (title.contains('هندسی') ||
          title.contains('اندازه') ||
          title.contains('مساحت')) {
        return MathTopic.perimeterArea;
      }
      if (title.contains('بخش') || title.contains('اول')) {
        return MathTopic.divisibilityParity;
      }
      return MathTopic.additionSubtraction;
    }
    if (title.contains('صحیح') || title.contains('حقیقی')) {
      return MathTopic.integers;
    }
    if (title.contains('توان') ||
        title.contains('جذر') ||
        title.contains('ریشه')) {
      return MathTopic.powersRoots;
    }
    if (title.contains('خط') ||
        title.contains('بردار') ||
        title.contains('مختصات')) {
      return MathTopic.coordinateLine;
    }
    if (title.contains('جبر') ||
        title.contains('معادله') ||
        (title.contains('گویا') && title.contains('عبارت'))) {
      return MathTopic.algebraicExpressions;
    }
    if (title.contains('اول')) return MathTopic.divisibilityParity;
    if (title.contains('مثلث') ||
        title.contains('چندضلعی') ||
        title.contains('حجم') ||
        title.contains('هندسه') ||
        title.contains('استدلال')) {
      return MathTopic.perimeterArea;
    }
    if (title.contains('مجموعه')) return MathTopic.divisibilityParity;
    return MathTopic.integers;
  }

  static String _chapterStory(int grade, int chapter) {
    if (grade == 4) {
      const stories = {
        1: 'دروازهٔ دهکدهٔ اعداد با قفل‌های الگو و ارزش مکانی بسته است؛ عدد درست را پیدا کن تا دروازه باز شود.',
        2: 'باغبان کسرها کیک‌های جادویی را به قسمت‌های مساوی تقسیم کرده؛ سهم درست را انتخاب کن تا باغ شکوفا شود.',
        3: 'چرخ‌دنده‌های برج ساعت با ضرب و تقسیم دقیق می‌چرخند؛ حاصل درست را بگذار تا برج به حرکت درآید.',
        4: 'نگهبان اندازه‌گیری زاویه‌ها و ساعت‌ها را به هم ریخته؛ مقدار درست را بازگردان تا زمان جاری شود.',
        5: 'پل اعشاری از تخته‌های مخلوط ساخته شده؛ کسر و اعشار هم‌ارز را پیدا کن تا پل کامل شود.',
        6: 'معمار شهر هندسی محیط و مساحت زمین‌ها را گم کرده؛ اندازهٔ درست را حساب کن تا شهر ساخته شود.',
        7: 'پیشگوی آمار احتمال رخدادها را در گوی بلورین می‌بیند؛ احتمال درست را بگو تا آینده روشن شود.',
      };
      return stories[chapter] ?? 'ماجراجویی فصل را با حل مسئله‌ها پیش ببر.';
    }
    if (grade == 8) {
      const stories = {
        1: 'هستهٔ اعداد صحیح و گویا در تاریکی می‌تپد؛ علامت‌ها و کسرها را درست ترکیب کن تا هسته پایدار شود.',
        2: 'غربال اراتوستن مانند الک نورانی است؛ عددهای اول را از مرکب جدا کن تا الک درست کار کند.',
        3: 'تالار چندضلعی‌ها آینه‌های زاویه‌دار دارد؛ مجموع زاویه‌ها را درست بگو تا آینه‌ها هم‌راستا شوند.',
        4: 'ترازوی جبر با مجهول‌ها قفل شده؛ عبارت را ساده کن و x را بیاب تا ترازو متعادل شود.',
        5: 'نقشهٔ برداری مسیر گنج را نشان می‌دهد؛ مؤلفه‌ها را درست جمع کن تا مسیر رسم شود.',
        6: 'مثلث فیثاغورس دروازهٔ مثلث‌هاست؛ وتر و اضلاع را درست حساب کن تا دروازه گشوده شود.',
        7: 'آتشفشان توان‌ها با ریشه‌ها آرام می‌گیرد؛ توان و جذر درست را بگذار تا گدازه مهار شود.',
        8: 'رصدخانهٔ آمار داده‌های ستاره‌ها را جمع کرده؛ میانگین و احتمال درست را بگو تا رصد کامل شود.',
      };
      return stories[chapter] ?? 'ماجراجویی فصل را با حل مسئله‌ها پیش ببر.';
    }
    if (grade == 9) {
      const stories = {
        1: 'تالار مجموعه‌ها صندوق‌های عضویت دارد؛ اشتراک، اجتماع و زیرمجموعه درست را پیدا کن تا صندوق‌ها باز شوند.',
        2: 'محور اعداد حقیقی در مه گنگ فرو رفته؛ قدرمطلق و ریشه درست را بگو تا مه کنار برود.',
        3: 'دادگاه هندسه با استدلال و اثبات حکم می‌دهد؛ هم‌نهشتی و تشابه درست را ثابت کن تا حکم صادر شود.',
        4: 'موتخانهٔ توان و ریشه با نماد علمی سوخت می‌گیرد؛ توان و جذر درست را بگذار تا موتور روشن شود.',
        5: 'کارگاه عبارت‌های جبری اتحادها را می‌سازد؛ تجزیه و ساده‌سازی درست را انجام کن تا چرخ‌دنده‌ها جفت شوند.',
        6: 'رصدخانهٔ خط‌ها شیب و عرض از مبدأ را می‌طلبد؛ معادله و نقطه تقاطع درست را پیدا کن تا ستاره‌ها ردیف شوند.',
        7: 'کتابخانهٔ عبارت‌های گویا کسرها را ساده می‌کند؛ دامنه و ساده‌شده درست را بگو تا قفسه‌ها مرتب شوند.',
        8: 'انبار حجم و مساحت کره و مخروط و استوانه را نگه می‌دارد؛ اندازه درست را حساب کن تا انبار مهر شود.',
      };
      return stories[chapter] ?? 'ماجراجویی فصل را با حل مسئله‌ها پیش ببر.';
    }
    return 'فصل $chapter پایه $grade: با حل مسئله‌ها، داستان این فصل را پیش ببر.';
  }
}

class _Raw {
  final int grade;
  final int chapter;
  final String chapterTitle;
  final String id;
  final String type;
  final String question;
  final List<String> options;
  final String answerRaw;
  final bool? answerBool;
  final String explanation;
  final String difficulty;

  const _Raw({
    required this.grade,
    required this.chapter,
    required this.chapterTitle,
    required this.id,
    required this.type,
    required this.question,
    required this.options,
    required this.answerRaw,
    required this.answerBool,
    required this.explanation,
    required this.difficulty,
  });
}
