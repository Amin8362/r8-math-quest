import 'package:flutter/material.dart';
import '../../core/models/grade_level.dart';
import '../../core/theme/game_theme_tokens.dart';
import '../widgets/adaptive_button.dart';
import '../widgets/adaptive_card.dart';
import 'game_screen.dart';

class HomeScreen extends StatefulWidget {
  final int selectedGrade;
  final ValueChanged<int> onGradeChanged;

  const HomeScreen({
    super.key,
    required this.selectedGrade,
    required this.onGradeChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedStageIndex = 0;

  String _topicTitleFa(MathTopic topic) {
    switch (topic) {
      case MathTopic.multiplicationTable:
        return 'جدول ضرب';
      case MathTopic.additionSubtraction:
        return 'جمع و تفریق';
      case MathTopic.divisibilityParity:
        return 'بخش‌پذیری و زوج/فرد';
      case MathTopic.perimeterArea:
        return 'محیط و مساحت';
      case MathTopic.integers:
        return 'اعداد صحیح';
      case MathTopic.powersRoots:
        return 'توان و جذر';
      case MathTopic.algebraicExpressions:
        return 'عبارت‌های جبری';
      case MathTopic.linearEquations:
        return 'معادلات خطی';
      case MathTopic.coordinateLine:
        return 'مختصات و خط';
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = GameThemeTokens.of(context);
    final gradeInfo = GradeLevel.fromGrade(widget.selectedGrade);
    final safeStageIndex =
        _selectedStageIndex.clamp(0, gradeInfo.stages.length - 1);
    final currentStage = gradeInfo.stages[safeStageIndex];

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: tokens.backgroundGradient,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AdaptiveCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'R8 Math Quest',
                        textDirection: TextDirection.ltr,
                        style: TextStyle(
                          color: tokens.textColor,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${gradeInfo.titleFa} — ${gradeInfo.subtitleFa}',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: tokens.textColor.withValues(alpha: 0.85),
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: gradeInfo.topics.map((topic) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: tokens.accentColor.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color:
                                    tokens.borderColor.withValues(alpha: 0.5),
                              ),
                            ),
                            child: Text(
                              _topicTitleFa(topic),
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                color: tokens.textColor,
                                fontSize: 11.5,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                AdaptiveCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'انتخاب پایه تحصیلی',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: tokens.textColor,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: GradeLevel.supportedGrades.map((g) {
                          final isSelected = g.grade == widget.selectedGrade;
                          return SizedBox(
                            width: 98,
                            child: AdaptiveButton(
                              isSecondary: !isSelected,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 10,
                              ),
                              onPressed: () {
                                widget.onGradeChanged(g.grade);
                                setState(() => _selectedStageIndex = 0);
                              },
                              child: Text(
                                g.titleFa,
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: isSelected
                                      ? Colors.white
                                      : tokens.textColor,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                AdaptiveCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'روند داستانی و مراحل',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: tokens.textColor,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...gradeInfo.stages.asMap().entries.map((entry) {
                        final idx = entry.key;
                        final st = entry.value;
                        final selected = idx == safeStageIndex;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: InkWell(
                            borderRadius:
                                BorderRadius.circular(tokens.cardRadius * 0.7),
                            onTap: () =>
                                setState(() => _selectedStageIndex = idx),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: selected
                                    ? tokens.accentColor.withValues(alpha: 0.16)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(
                                    tokens.cardRadius * 0.7),
                                border: Border.all(
                                  color: selected
                                      ? tokens.accentColor
                                      : tokens.borderColor
                                          .withValues(alpha: 0.5),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${st.chapterTitleFa} (هدف: ${st.targetScore} امتیاز)',
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                      color: tokens.textColor,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    st.storyIntroFa,
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                      color: tokens.textColor
                                          .withValues(alpha: 0.8),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                AdaptiveButton(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => GameScreen(
                          grade: widget.selectedGrade,
                          initialTopic: currentStage.preferredTopic,
                          stage: currentStage,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    'شروع ${currentStage.chapterTitleFa}',
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
