# R8 Math Quest

An adaptive math game built with **Flutter & Dart** under the **MIT License**, designed to scale from elementary multiplication tables up to 9th-grade algebra, powers, roots, linear equations, and coordinate slopes—with dynamic visual themes that evolve alongside the learner's grade level.

---

## Key Features

- **Grade-Aware Curriculum (Grades 4–9):** Covers multiplication tables, signed integers, powers & roots, algebraic expressions, linear equations, and coordinate line evaluation.
- **Adaptive Session & Weak-Topic Focus:** Tracks score, combo multipliers, lives, and topic mistakes to prioritize weak concepts during play.
- **Dynamic Visual Themes (`GameThemeTokens`):** Smoothly transitions UI styling across grade ranges—from playful tactile cards and 3D-style pressable buttons in lower grades to sleek dark glassmorphic surfaces (`BackdropFilter`) for 8th and 9th grades.
- **Adaptive Keypad:** Adjusts available symbols (`-`, `x`, `²`, `/`) based on grade level and active math topic.
- **Zero-Asset WAV Synthesis (`WavSynth`):** Generates 16-bit mono PCM WAV tone buffers in code without external audio files.
- **Automated CI/CD via GitHub Actions:** Runs `flutter analyze`, `flutter test`, and builds a release APK artifact automatically on pushes and pull requests to `main`.

---

## Project Structure

```text
r8-math-quest/
├── .github/
│   └── workflows/
│       └── build-apk.yml          # Automated analyze, test & release APK build
├── lib/
│   ├── main.dart                  # App entry point & AnimatedTheme integration
│   ├── core/
│   │   ├── audio/
│   │   │   └── wav_synth.dart     # Procedural 16-bit PCM WAV byte generator
│   │   ├── math/
│   │   │   └── question_generator.dart # Question & distractor generator (Grades 4–9)
│   │   ├── models/
│   │   │   ├── game_session.dart  # Score, combo, lives & weak-topic tracking
│   │   │   ├── grade_level.dart   # Grade definitions & topic mappings
│   │   │   └── math_question.dart # Question, answer & step-by-step hint model
│   │   └── theme/
│   │       └── game_theme_tokens.dart # Playful, dynamic & glassmorphic theme tokens
│   └── ui/
│       ├── screens/
│       │   ├── game_screen.dart   # Active gameplay loop & step hints
│       │   └── home_screen.dart   # Grade selector, topic filter & live theme preview
│       └── widgets/
│           ├── adaptive_button.dart # Tactile 3D / glassmorphic button
│           ├── adaptive_card.dart   # Grade-adaptive card container
│           └── adaptive_keypad.dart # Numeric-to-algebraic input pad
└── test/
    └── math/
        └── question_generator_test.dart # Unit tests for question generation
