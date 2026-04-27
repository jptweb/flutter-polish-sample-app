# IGME-340 polish packages showcase

A live-demo Flutter app for the final week of IGME-340 (Spring 2026, "Multi-platform Media App Dev"). Each page demonstrates one pub.dev package that students can drop into their final project to polish it up — without restructuring their code.

## Packages demoed

| Page | Package | What it does |
|---|---|---|
| 1 | [`flutter_animate`](https://pub.dev/packages/flutter_animate) | Chainable animations on any widget. |
| 2 | [`skeletonizer`](https://pub.dev/packages/skeletonizer) | Auto-generated loading skeletons. |
| 3 | [`lottie`](https://pub.dev/packages/lottie) | Designer-made vector animations from JSON. |
| 4 | [`confetti`](https://pub.dev/packages/confetti) | Burst of celebratory particles. |
| 5 | [`share_plus`](https://pub.dev/packages/share_plus) | Native share sheet in one line. |

## Run

```bash
flutter pub get
flutter run
```

## Project layout

```
lib/
  main.dart                  # MaterialApp + named routes
  pages/
    home_page.dart           # ListView of the 5 packages
    animate_page.dart
    skeletonizer_page.dart
    lottie_page.dart
    confetti_page.dart
    share_page.dart
  widgets/
    code_block.dart          # Shared dark monospace snippet display
```

Every demo page follows the same structure: header → working interactive demo → minimal code snippet at the bottom that students can copy.
