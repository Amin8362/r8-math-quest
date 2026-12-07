import 'package:flutter_test/flutter_test.dart';
import 'package:r8_math_quest/core/math/question_generator.dart';
import 'package:r8_math_quest/core/models/grade_level.dart';

void main() {
  group('QuestionGenerator', () {
    test('produces reproducible questions when given the same seed', () {
      final genA = QuestionGenerator(seed: 42);
      final genB = QuestionGenerator(seed: 42);

      final qA = genA.generate(
        grade: 4,
        topic: MathTopic.multiplicationTable,
      );
      final qB = genB.generate(
        grade: 4,
        topic: MathTopic.multiplicationTable,
      );

      expect(qA.prompt, equals(qB.prompt));
      expect(qA.correctAnswer, equals(qB.correctAnswer));
      expect(qA.choices, equals(qB.choices));
    });

    test('always includes correctAnswer among 4 non-empty choices', () {
      final generator = QuestionGenerator(seed: 101);

      for (final gradeInfo in GradeLevel.supportedGrades) {
        for (var i = 0; i < 20; i++) {
          final question = generator.generate(grade: gradeInfo.grade);

          expect(question.prompt.isNotEmpty, isTrue);
          expect(question.correctAnswer.isNotEmpty, isTrue);
          expect(question.stepHint.isNotEmpty, isTrue);
          expect(question.choices.length, equals(4));
          expect(question.choices, contains(question.correctAnswer));
        }
      }
    });

    test('generates valid linear equation questions for grade 9', () {
      final generator = QuestionGenerator(seed: 77);

      for (var i = 0; i < 15; i++) {
        final question = generator.generate(
          grade: 9,
          topic: MathTopic.linearEquations,
        );

        expect(question.grade, equals(9));
        expect(question.topic, equals(MathTopic.linearEquations));
        expect(question.prompt.contains('x = ?'), isTrue);
        expect(int.tryParse(question.correctAnswer), isNotNull);
      }
    });
  });
}
