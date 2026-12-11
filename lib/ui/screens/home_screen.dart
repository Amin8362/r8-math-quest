import 'package:flutter/material.dart';
import '../../core/audio/sound_engine.dart';
import '../../core/models/grade_level.dart';
import '../../core/theme/game_theme_tokens.dart';
import '../widgets/adaptive_button.dart';
import '../widgets/adaptive_card.dart';
import '../widgets/circuit_background.dart';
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
  MathTopic? _selectedTopic;
  int _selectedStageIndex = 0;
  final ScrollController _scroll = ScrollController();

  static const Map<int, String> _faGrade = {
    1: '۱', 2: '۲', 3: '۳', 4: '۴', 5: '۵', 6: '۶',
    7: '۷', 8: '۸', 9: '۹', 10: '۱۰', 11: '۱۱', 12: '۱۲',
  };

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  String _topicLabelFa(MathTopic topic) {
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
    final stages = gradeInfo.stages;
    final stage = stages[_selectedStageIndex.clamp(0, stages.length - 1)];

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: tokens.backgroundGradient,
                ),
              ),
            ),
          ),
          const Positioned.fill(child: CircuitBackground()),
          SafeArea(
            child: RawScrollbar(
              controller: _scroll,
              thumbVisibility: true,
              interactive: true,
              thickness: 6,
              radius: const Radius.circular(3),
              thumbColor: tokens.accentColor.withValues(alpha: 0.55),
              child: SingleChildScrollView(
                controller: _scroll,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AdaptiveCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'R8 Math Quest',
                                style: TextStyle(
                                  color: tokens.textColor,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              IconButton(
                                onPressed: () =>
                                    setState(() => SoundEngine.toggleMute()),
                                icon: Icon(
                                  SoundEngine.muted
                                      ? Icons.volume_off_rounded
                                      : Icons.volume_up_rounded,
                                  color: tokens.accentColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${gradeInfo.titleFa} — ${gradeInfo.subtitleFa}',
                            style: TextStyle(
                              color: tokens.mutedTextColor,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    AdaptiveCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'انتخاب پایه تحصیلی',
                            style: TextStyle(
                              color: tokens.textColor,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: GradeLevel.supportedGrades.map((g) {
                              final isSelected =
                                  g.grade == widget.selectedGrade;
                              return SizedBox(
                                width: 56,
                                child: AdaptiveButton(
                                  isSecondary: !isSelected,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 10,
                                  ),
                                  onPressed: () {
                                    widget.onGradeChanged(g.grade);
                                    setState(() {
                                      _selectedTopic = null;
                                      _selectedStageIndex = 0;
                                    });
                                  },
                                  child: Text(
                                    _faGrade[g.grade]!,
                                    style: TextStyle(
                                      fontSize: 15,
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
                    const SizedBox(height: 16),
                    AdaptiveCard(
                      customBorderColor: tokens.secondaryAccentColor,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'مسئله‌ها — مسیر داستانی',
                            style: TextStyle(
                              color: tokens.secondaryAccentColor,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          ...stages.asMap().entries.map((e) {
                            final idx = e.key;
                            final st = e.value;
                            final isSelected = idx == _selectedStageIndex;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: AdaptiveButton(
                                isSecondary: !isSelected,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                onPressed: () =>
                                    setState(() => _selectedStageIndex = idx),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      st.chapterTitleFa,
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: isSelected
                                            ? Colors.white
                                            : tokens.textColor,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      st.storyIntroFa,
                                      textDirection: TextDirection.rtl,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: isSelected
                                            ? Colors.white70
                                            : tokens.mutedTextColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    AdaptiveCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'مبحث این دور (اختیاری)',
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
                            children: [
                              ChoiceChip(
                                label: const Text('ترکیبی پایه'),
                                selected: _selectedTopic == null,
                                onSelected: (_) =>
                                    setState(() => _selectedTopic = null),
                              ),
                              ...gradeInfo.topics.map((t) {
                                return ChoiceChip(
                                  label: Text(_topicLabelFa(t)),
                                  selected: _selectedTopic == t,
                                  onSelected: (_) =>
                                      setState(() => _selectedTopic = t),
                                );
                              }),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    AdaptiveButton(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => GameScreen(
                              grade: widget.selectedGrade,
                              initialTopic: _selectedTopic,
                              stage: stage,
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        'شروع بازی',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: tokens.accentColor.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: tokens.accentColor.withValues(alpha: 0.25),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.code_rounded,
                              size: 16,
                              color: tokens.secondaryAccentColor,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'طراحی و توسعه: امین شیردلی',
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                color: tokens.mutedTextColor,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
