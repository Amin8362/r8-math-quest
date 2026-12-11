import 'package:flutter/material.dart';
import '../../core/audio/sound_engine.dart';
import '../../core/math/question_generator.dart';
import '../../core/models/game_session.dart';
import '../../core/models/grade_level.dart';
import '../../core/models/math_question.dart';
import '../../core/theme/game_theme_tokens.dart';
import '../widgets/adaptive_button.dart';
import '../widgets/adaptive_card.dart';
import '../widgets/circuit_background.dart';

class GameScreen extends StatefulWidget {
  final int grade;
  final MathTopic? initialTopic;
  final StoryStage? stage;

  const GameScreen({
    super.key,
    required this.grade,
    this.initialTopic,
    this.stage,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final QuestionGenerator _generator;
  late GameSession _session;
  late MathQuestion _currentQuestion;
  late int _activeStageIndex;
  final TextEditingController _answerController = TextEditingController();
  final ScrollController _scroll = ScrollController();
  String _feedbackText = '';
  bool _showHint = false;
  bool _showSymbolStrip = false;

  static const List<Color> _playfulChoiceColors = [
    Color(0xFFFF9F1C),
    Color(0xFF22C55E),
    Color(0xFFA855F7),
    Color(0xFF00B4D8),
  ];

  @override
  void initState() {
    super.initState();
    _generator = QuestionGenerator();
    final stages = GradeLevel.fromGrade(widget.grade).stages;
    final foundIndex = widget.stage == null
        ? 0
        : stages.indexWhere((s) => s.stageNumber == widget.stage!.stageNumber);
    _activeStageIndex = foundIndex < 0 ? 0 : foundIndex;
    _startStageSession(_activeStageIndex);
  }

  @override
  void dispose() {
    _answerController.dispose();
    _scroll.dispose();
    super.dispose();
  }

  StoryStage get _currentStage {
    final stages = GradeLevel.fromGrade(widget.grade).stages;
    return stages[_activeStageIndex.clamp(0, stages.length - 1)];
  }

  void _startStageSession(int stageIdx) {
    final stages = GradeLevel.fromGrade(widget.grade).stages;
    _activeStageIndex = stageIdx.clamp(0, stages.length - 1);
    final st = stages[_activeStageIndex];

    _session = GameSession(
      grade: widget.grade,
      topic: st.preferredTopic ?? widget.initialTopic,
      targetScore: st.targetScore,
      lives: 4,
    );
    _answerController.clear();
    _feedbackText = '';
    _showHint = false;
    _nextQuestion();
  }

  void _nextQuestion() {
    final adaptiveTopic = _currentStage.preferredTopic ??
        widget.initialTopic ??
        _session.priorityWeakTopic;
    final difficulty =
        (_activeStageIndex + 1 + (_session.score ~/ 120)).clamp(1, 5);
    _currentQuestion = _generator.generate(
      grade: widget.grade,
      topic: adaptiveTopic,
      difficulty: difficulty,
    );
  }

  /// ارقام فارسی/عربی را به لاتین تبدیل می‌کند تا مقایسه پاسخ درست کار کند.
  String _normalizeDigits(String s) {
    const fa = '۰۱۲۳۴۵۶۷۸۹';
    const ar = '٠١٢٤٥٦٧٨٩';
    final sb = StringBuffer();
    for (final ch in s.runes) {
      final c = String.fromCharCode(ch);
      final fi = fa.indexOf(c);
      final ai = ar.indexOf(c);
      if (fi >= 0) {
        sb.write(fi);
      } else if (ai >= 0) {
        sb.write(ai);
      } else if (c == '٫') {
        sb.write('.');
      } else {
        sb.write(c);
      }
    }
    return sb.toString();
  }

  void _insertSymbol(String symbol) {
    final text = _answerController.text;
    final sel = _answerController.selection;
    final start = sel.isValid ? sel.start : text.length;
    final end = sel.isValid ? sel.end : text.length;
    final updated = text.replaceRange(start, end, symbol);
    _answerController.value = TextEditingValue(
      text: updated,
      selection: TextSelection.collapsed(offset: start + symbol.length),
    );
    setState(() {});
  }

  void _submitValue(String rawAnswer) {
    if (_session.phase != GamePhase.playing) return;
    final trimmed = _normalizeDigits(rawAnswer.trim());
    if (trimmed.isEmpty) return;

    final isCorrect = _session.submitAnswer(_currentQuestion, trimmed);
    if (isCorrect) {
      if (_session.phase == GamePhase.levelCleared) {
        SoundEngine.levelUp();
      } else {
        SoundEngine.correct();
      }
    } else {
      SoundEngine.wrong();
    }

    setState(() {
      if (isCorrect) {
        _feedbackText = 'آفرین! پاسخ درست بود (ضریب ×${_session.multiplier})';
        _showHint = false;
      } else {
        _feedbackText = 'پاسخ درست: ${_currentQuestion.correctAnswer}';
        _showHint = true;
      }
      _answerController.clear();
      if (_session.phase == GamePhase.playing) {
        _nextQuestion();
      }
    });
  }

  bool _isFa(String s) => RegExp(r'[\u0600-\u06FF]').hasMatch(s);

  @override
  Widget build(BuildContext context) {
    final tokens = GameThemeTokens.of(context);
    final stages = GradeLevel.fromGrade(widget.grade).stages;
    final hasNextStage = _activeStageIndex + 1 < stages.length;
    final promptIsFa = _isFa(_currentQuestion.prompt);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: tokens.backgroundGradient,
                ),
              ),
            ),
          ),
          const Positioned.fill(child: CircuitBackground()),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  AdaptiveCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          onPressed: () => Navigator.of(context).pop(),
                          icon: Icon(
                            Icons.arrow_forward,
                            color: tokens.textColor,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            '${_currentStage.chapterTitleFa} | ${_session.score}/${_session.targetScore}',
                            textDirection: TextDirection.rtl,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: tokens.textColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                        Text(
                          '×${_session.multiplier} | ❤️ ${_session.lives}',
                          textDirection: TextDirection.ltr,
                          style: TextStyle(
                            color: tokens.accentColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 12.5,
                          ),
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          onPressed: () =>
                              setState(() => SoundEngine.toggleMute()),
                          icon: Icon(
                            SoundEngine.muted
                                ? Icons.volume_off_rounded
                                : Icons.volume_up_rounded,
                            color: tokens.accentColor,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: AdaptiveCard(
                      child: RawScrollbar(
                        controller: _scroll,
                        thumbVisibility: true,
                        interactive: true,
                        thickness: 6,
                        radius: const Radius.circular(3),
                        thumbColor: tokens.accentColor.withValues(alpha: 0.55),
                        child: SingleChildScrollView(
                          controller: _scroll,
                          child: _session.phase == GamePhase.playing
                              ? Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    AdaptiveCard(
                                      customBorderColor:
                                          tokens.secondaryAccentColor,
                                      padding: const EdgeInsets.all(12),
                                      child: Text(
                                        _currentStage.storyIntroFa,
                                        textDirection: TextDirection.rtl,
                                        style: TextStyle(
                                          color: tokens.mutedTextColor,
                                          fontSize: 12.5,
                                          height: 1.5,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Directionality(
                                        textDirection: promptIsFa
                                            ? TextDirection.rtl
                                            : TextDirection.ltr,
                                        child: Text(
                                          _currentQuestion.prompt,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: tokens.textColor,
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Wrap(
                                      alignment: WrapAlignment.center,
                                      spacing: 8,
                                      runSpacing: 8,
                                      children: _currentQuestion.choices
                                          .asMap()
                                          .entries
                                          .map((e) {
                                        final idx = e.key;
                                        final c = e.value;
                                        final choiceIsFa = _isFa(c);
                                        if (tokens.mode ==
                                            GameVisualMode.playful) {
                                          final base = _playfulChoiceColors[
                                              idx %
                                                  _playfulChoiceColors.length];
                                          return SizedBox(
                                            width: 130,
                                            child: AdaptiveButton(
                                              color: base,
                                              shadowColor: Color.lerp(
                                                  base, Colors.black, 0.3)!,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                vertical: 14,
                                              ),
                                              onPressed: () =>
                                                  _submitValue(c),
                                              child: Text(
                                                c,
                                                textDirection: choiceIsFa
                                                    ? TextDirection.rtl
                                                    : TextDirection.ltr,
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          );
                                        }
                                        return AdaptiveButton(
                                          isSecondary: true,
                                          padding:
                                              const EdgeInsets.symmetric(
                                            horizontal: 18,
                                            vertical: 12,
                                          ),
                                          onPressed: () => _submitValue(c),
                                          child: Text(
                                            c,
                                            textDirection: choiceIsFa
                                                ? TextDirection.rtl
                                                : TextDirection.ltr,
                                            style: TextStyle(
                                              color: tokens.textColor,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                    const SizedBox(height: 12),
                                    TextField(
                                      controller: _answerController,
                                      textDirection: TextDirection.ltr,
                                      textAlign: TextAlign.center,
                                      keyboardType: _currentQuestion.topic ==
                                              MathTopic.algebraicExpressions
                                          ? TextInputType.text
                                          : const TextInputType.numberWithOptions(
                                              signed: true,
                                              decimal: true,
                                            ),
                                      textInputAction: TextInputAction.done,
                                      style: TextStyle(
                                        color: tokens.textColor,
                                        fontSize: 19,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      decoration: InputDecoration(
                                        hintText:
                                            'پاسخ را با کیبورد بنویس...',
                                        hintStyle: TextStyle(
                                          color: tokens.mutedTextColor,
                                          fontSize: 13,
                                        ),
                                        filled: true,
                                        fillColor: tokens.accentColor
                                            .withValues(alpha: 0.12),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 10,
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                      ),
                                      onChanged: (_) => setState(() {}),
                                      onSubmitted: (v) => _submitValue(v),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        TextButton.icon(
                                          onPressed: () => setState(
                                            () => _showSymbolStrip =
                                                !_showSymbolStrip,
                                          ),
                                          icon: Icon(
                                            _showSymbolStrip
                                                ? Icons.expand_less
                                                : Icons.expand_more,
                                            size: 18,
                                            color: tokens.accentColor,
                                          ),
                                          label: Text(
                                            'نمادها',
                                            textDirection: TextDirection.rtl,
                                            style: TextStyle(
                                              color: tokens.textColor,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                        TextButton(
                                          onPressed: () => setState(
                                            () => _showHint = !_showHint,
                                          ),
                                          child: Text(
                                            _showHint
                                                ? 'بستن راهنما'
                                                : 'راهنمای گام‌به‌گام',
                                            textDirection: TextDirection.rtl,
                                            style: TextStyle(
                                              color: tokens.accentColor,
                                              fontSize: 12.5,
                                            ),
                                          ),
                                        ),
                                        AdaptiveButton(
                                          padding:
                                              const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 8,
                                          ),
                                          onPressed: _answerController
                                                  .text
                                                  .trim()
                                                  .isEmpty
                                              ? null
                                              : () => _submitValue(
                                                  _answerController.text),
                                          child: const Text(
                                            'ثبت',
                                            textDirection: TextDirection.rtl,
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (_showSymbolStrip)
                                      Wrap(
                                        alignment: WrapAlignment.center,
                                        spacing: 6,
                                        runSpacing: 6,
                                        children:
                                            ['-', 'x', '/', '²', '√', '=']
                                                .map((sym) {
                                          return InkWell(
                                            onTap: () => _insertSymbol(sym),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 10,
                                                vertical: 6,
                                              ),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                border: Border.all(
                                                  color: tokens.borderColor
                                                      .withValues(alpha: 0.6),
                                                ),
                                              ),
                                              child: Text(
                                                sym,
                                                textDirection:
                                                    TextDirection.ltr,
                                                style: TextStyle(
                                                  color: tokens.textColor,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    if (_feedbackText.isNotEmpty) ...[
                                      const SizedBox(height: 10),
                                      Text(
                                        _feedbackText,
                                        textDirection: TextDirection.rtl,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: _showHint
                                              ? tokens.warningColor
                                              : tokens.successColor,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                    if (_showHint) ...[
                                      const SizedBox(height: 6),
                                      Text(
                                        _currentQuestion.stepHint,
                                        textDirection: TextDirection.rtl,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: tokens.mutedTextColor,
                                          fontSize: 13,
                                          height: 1.45,
                                        ),
                                      ),
                                    ],
                                  ],
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      _session.phase == GamePhase.levelCleared
                                          ? '${_currentStage.chapterTitleFa} با موفقیت گذرانده شد!'
                                          : 'فرصت‌های این مرحله تمام شد',
                                      textDirection: TextDirection.rtl,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: tokens.textColor,
                                        fontSize: 19,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      'امتیاز: ${_session.score} | بیشترین کمبو: ×${_session.maxCombo}',
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                        color: tokens.mutedTextColor,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    if (_session.phase ==
                                            GamePhase.levelCleared &&
                                        hasNextStage) ...[
                                      AdaptiveButton(
                                        onPressed: () => _startStageSession(
                                            _activeStageIndex + 1),
                                        child: Text(
                                          'رفتن به ${stages[_activeStageIndex + 1].chapterTitleFa}',
                                          textDirection: TextDirection.rtl,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                    ],
                                    AdaptiveButton(
                                      isSecondary: _session.phase ==
                                              GamePhase.levelCleared &&
                                          hasNextStage,
                                      onPressed: () =>
                                          _startStageSession(_activeStageIndex),
                                      child: const Text(
                                        'تکرار همین مرحله',
                                        textDirection: TextDirection.rtl,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
