import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/theme/game_theme_tokens.dart';
import 'ui/screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const R8MathQuestApp());
}

class R8MathQuestApp extends StatefulWidget {
  const R8MathQuestApp({super.key});

  @override
  State<R8MathQuestApp> createState() => _R8MathQuestAppState();
}

class _R8MathQuestAppState extends State<R8MathQuestApp> {
  int _selectedGrade = 1;

  void _onGradeChanged(int newGrade) {
    setState(() => _selectedGrade = newGrade);
  }

  @override
  Widget build(BuildContext context) {
    final tokens = GameThemeTokens.forGrade(_selectedGrade);
    final isDark = tokens.mode != GameVisualMode.playful;

    final baseTheme = ThemeData(
      useMaterial3: true,
      brightness: isDark ? Brightness.dark : Brightness.light,
      extensions: [tokens],
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: AnimatedTheme(
          data: baseTheme,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOutCubic,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'R8 Math Quest',
            theme: baseTheme,
            home: HomeScreen(
              selectedGrade: _selectedGrade,
              onGradeChanged: _onGradeChanged,
            ),
          ),
        ),
      ),
    );
  }
}
