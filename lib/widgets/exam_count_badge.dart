import 'package:material_ui/material_ui.dart';

/// Bar at the bottom of the home screen with a badge that shows the total
/// number of exams.
class ExamCountBadge extends StatelessWidget {
  const ExamCountBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: scheme.surfaceContainer,
      elevation: 8,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.assignment_outlined, color: scheme.primary),
              const SizedBox(width: 8),
              Text('Вкупно испити', style: textTheme.titleMedium),
              const SizedBox(width: 10),
              Badge.count(
                count: count,
                largeSize: 28,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                backgroundColor: scheme.primary,
                textColor: scheme.onPrimary,
                textStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
