import 'package:material_ui/material_ui.dart';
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
  MathTopic? _selectedTopic;

  String _topicLabelFa(MathTopic topic) {
    switch (topic) {
      case MathTopic.multiplicationTable:
        return 'جدول ضرب';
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

  String _modeNameFa(GameVisualMode mode) {
    switch (mode) {
      case GameVisualMode.playful:
        return 'تم شاد و کودکانه';
      case GameVisualMode.dynamic:
        return 'تم پویا و انرژی‌بخش';
      case GameVisualMode.glassModern:
        return 'تم شیشه‌ای مدرن';
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = GameThemeTokens.of(context);
    final gradeInfo = GradeLevel.fromGrade(widget.selectedGrade);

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
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: tokens.accentColor.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              _modeNameFa(tokens.mode),
                              style: TextStyle(
                                color: tokens.accentColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${gradeInfo.titleFa} — ${gradeInfo.subtitleFa}',
                        style: TextStyle(
                          color: tokens.textColor.withValues(alpha: 0.85),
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
                        'انتخاب پایه تحصیلی (تغییر خودکار ظاهر و سوالات)',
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
                          final isSelected = g.grade == widget.selectedGrade;
                          return SizedBox(
                            width: 102,
                            child: AdaptiveButton(
                              isSecondary: !isSelected,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 10,
                              ),
                              onPressed: () {
                                widget.onGradeChanged(g.grade);
                                setState(() => _selectedTopic = null);
                              },
                              child: Text(
                                g.titleFa,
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
                const SizedBox(height: 16),
                AdaptiveCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'مبحث این دور',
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
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    'شروع بازی',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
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
