import 'package:material_ui/material_ui.dart';

/// Colors that tell past exams apart from upcoming ones.
///
/// Upcoming exams use the app's primary (indigo) colors. Past exams are grey.
class ExamColors {
  const ExamColors({
    required this.accent,
    required this.onAccent,
    required this.background,
    required this.foreground,
  });

  /// Colors for a past exam if [isPast] is `true`, else for an upcoming one.
  factory ExamColors.of(BuildContext context, {required bool isPast}) {
    if (isPast) {
      return ExamColors(
        accent: Colors.grey.shade600,
        onAccent: Colors.white,
        background: Colors.grey.shade200,
        foreground: Colors.grey.shade800,
      );
    }
    final scheme = Theme.of(context).colorScheme;
    return ExamColors(
      accent: scheme.primary,
      onAccent: scheme.onPrimary,
      background: scheme.primaryContainer,
      foreground: scheme.onPrimaryContainer,
    );
  }

  /// Strong color for the date box, status chip and icons.
  final Color accent;

  /// Text and icon color on top of [accent].
  final Color onAccent;

  /// Card background.
  final Color background;

  /// Text and icon color on top of [background].
  final Color foreground;
}
