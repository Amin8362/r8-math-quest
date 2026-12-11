import '../math/answer_normalizer.dart';
import 'grade_level.dart';
import 'math_question.dart';

enum GamePhase { playing, levelCleared, gameOver }

class GameSession {
  final int grade;
  final MathTopic? topic;
  final int targetScore;
  int score;
  int combo;
  int maxCombo;
  int lives;
  int correctCount;
  int wrongCount;
  GamePhase phase;
  final Map<MathTopic, int> weakTopics;

  GameSession({
    required this.grade,
    this.topic,
    this.targetScore = 150,
    this.score = 0,
    this.combo = 0,
    this.maxCombo = 0,
    this.lives = 3,
    this.correctCount = 0,
    this.wrongCount = 0,
    this.phase = GamePhase.playing,
    Map<MathTopic, int>? weakTopics,
  }) : weakTopics = weakTopics ?? {};

  int get multiplier => 1 + (combo ~/ 3).clamp(0, 4);

  MathTopic? get priorityWeakTopic {
    if (weakTopics.isEmpty) return null;
    MathTopic? best;
    int highest = 0;
    weakTopics.forEach((key, count) {
      if (count > highest) {
        highest = count;
        best = key;
      }
    });
    return best;
  }

  bool submitAnswer(MathQuestion question, String userAnswer) {
    if (phase != GamePhase.playing) return false;

    final userN = AnswerNormalizer.normalize(userAnswer);
    final accepts = question.accept.isEmpty
        ? <String>[question.correctAnswer]
        : question.accept;
    final isCorrect =
        accepts.any((a) => AnswerNormalizer.normalize(a) == userN);

    if (isCorrect) {
      combo += 1;
      if (combo > maxCombo) maxCombo = combo;
      correctCount += 1;
      score += 10 * multiplier * question.difficulty;
      final currentWeak = weakTopics[question.topic] ?? 0;
      if (currentWeak > 0) {
        weakTopics[question.topic] = currentWeak - 1;
      }
      if (score >= targetScore) {
        phase = GamePhase.levelCleared;
      }
      return true;
    } else {
      combo = 0;
      wrongCount += 1;
      lives -= 1;
      weakTopics[question.topic] = (weakTopics[question.topic] ?? 0) + 1;
      if (lives <= 0) {
        lives = 0;
        phase = GamePhase.gameOver;
      }
      return false;
    }
  }
}
