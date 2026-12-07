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
    this.score
