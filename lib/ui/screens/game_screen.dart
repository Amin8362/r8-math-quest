import 'package:material_ui/material_ui.dart';
import '../../core/audio/wav_synth.dart';
import '../../core/math/question_generator.dart';
import '../../core/models/game_session.dart';
import '../../core/models/grade_level.dart';
import '../../core/models/math_question.dart';
import '../../core/theme/game_theme_tokens.dart';
import '../widgets/adaptive_button.dart';
import '../widgets/adaptive_card.dart';
import '../widgets/adaptive_keypad.dart';

class GameScreen extends StatefulWidget {
  final int grade;
  final MathTopic? initialTopic;

  const GameScreen({
    super.key,
    required this.grade,
    this.initialTopic,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final QuestionGenerator _generator;
  late GameSession _session;
  late MathQuestion _currentQuestion;
  String _userInput = '';
  String _feedbackText = '';
  bool _showHint = false;

  @override
  void initState() {
    super.initState();
    _generator = QuestionGenerator();
    _startNewSession();
  }

  void _startNewSession() {
    _session = GameSession(
      grade: widget.grade,
      topic: widget.initialTopic,
      targetScore: 120,
      lives: 3,
    );
    _userInput = '';
    _feedbackText = '';
    _showHint = false;
    _nextQuestion();
  }

  void _nextQuestion() {
    final adaptiveTopic = widget.initialTopic ?? _session.priorityWeakTopic;
    final difficulty = (1 + (_session.score ~/ 50)).clamp(1, 4);
    _currentQuestion = _generator.generate(
      grade: widget.grade,
      topic: adaptiveTopic,
      difficulty: difficulty,
    );
  }

  void _onKeyPressed(String key) {
    if (_session.phase != GamePhase.playing) return;
    setState(() {
      if (_userInput.length < 12) {
        _userInput += key;
      }
    });
  }

  void _onBackspace() {
    if (_session.phase != GamePhase.playing || _userInput.isEmpty) return;
    setState(() {
      _userInput = _userInput.substring(0, _userInput.length - 1);
    });
  }

  void _onClear() {
    if (_session.phase != GamePhase.playing || _userInput.isEmpty) return;
    setState(() => _userInput = '');
  }

  void _onSubmit() {
    if (_session.phase != GamePhase.playing || _userInput.trim().isEmpty) {
      return;
    }

    final isCorrect = _session.submitAnswer(_currentQuestion, _userInput);
    // بافر WAV آماده برای اتصال به پخش‌کننده صوتی پروژه
    final _ = isCorrect
        ? (_session.phase == GamePhase.levelCleared
            ? WavSynth.levelUpSound()
            : WavSynth.correctSound())
        : WavSynth.wrongSound();

    setState(() {
      if (isCorrect) {
        _feedbackText = 'آفرین! پاسخ درست بود (ضریب ×${_session.multiplier})';
        _showHint = false;
      } else {
        _feedbackText =
            'پاسخ درست: ${_currentQuestion.correctAnswer} — ${_currentQuestion.stepHint}';
        _showHint = true;
      }
      _userInput = '';
      if (_session.phase == GamePhase.playing) {
        _nextQuestion();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tokens = GameThemeTokens.of(context);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: tokens.backgroundGradient,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                AdaptiveCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: Icon(Icons.arrow_forward, color: tokens.textColor),
                      ),
                      Text(
                        'امتیاز: ${_session.score}/${_session.targetScore}',
                        style: TextStyle(
                          color: tokens.textColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'کمبو: ×${_session.multiplier} | ❤️ ${_session.lives}',
                        style: TextStyle(
                          color: tokens.accentColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: AdaptiveCard(
                    child: _session.phase == GamePhase.playing
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _currentQuestion.prompt,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: tokens.textColor,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 14),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: tokens.accentColor
                                      .withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  _userInput.isEmpty ? '...' : _userInput,
                                  style: TextStyle(
                                    color: tokens.textColor,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              if (_feedbackText.isNotEmpty) ...[
                                const SizedBox(height: 12),
                                Text(
                                  _feedbackText,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: _showHint
                                        ? Colors.amber
                                        : tokens.accentColor,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                              const SizedBox(height: 10),
                              TextButton(
                                onPressed: () =>
                                    setState(() => _showHint = !_showHint),
                                child: Text(
                                  _showHint ? 'مخفی کردن راهنما' : 'راهنمای گام‌به‌گام',
                                  style: TextStyle(color: tokens.textColor),
                                ),
                              ),
                              if (_showHint)
                                Text(
                                  _currentQuestion.stepHint,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color:
                                        tokens.textColor.withValues(alpha: 0.8),
                                    fontSize: 13,
                                  ),
                                ),
                            ],
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _session.phase == GamePhase.levelCleared
                                    ? 'مرحله با موفقیت تمام شد!'
                                    : 'فرصت‌ها تمام شد',
                                style: TextStyle(
                                  color: tokens.textColor,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'امتیاز نهایی: ${_session.score} | بیشترین کمبو: ×${_session.maxCombo}',
                                style: TextStyle(color: tokens.textColor),
                              ),
                              const SizedBox(height: 18),
                              AdaptiveButton(
                                onPressed: _startNewSession,
                                child: const Text('بازی دوباره'),
                              ),
                            ],
                          ),
                  ),
                ),
                const SizedBox(height: 12),
                AdaptiveKeypad(
                  grade: widget.grade,
                  topic: _currentQuestion.topic,
                  currentInput: _userInput,
                  onKeyPressed: _onKeyPressed,
                  onBackspace: _onBackspace,
                  onClear: _onClear,
                  onSubmit: _onSubmit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
