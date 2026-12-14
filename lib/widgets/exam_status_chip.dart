import 'package:material_ui/material_ui.dart';

import 'package:exam_schedule/utils/exam_colors.dart';

/// Small pill that says whether an exam is upcoming or already past.
class ExamStatusChip extends StatelessWidget {
  const ExamStatusChip({super.key, required this.isPast});

  final bool isPast;

  @override
  Widget build(BuildContext context) {
    final colors = ExamColors.of(context, isPast: isPast);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: colors.accent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isPast ? Icons.history : Icons.hourglass_top,
            size: 14,
            color: colors.onAccent,
          ),
          const SizedBox(width: 4),
          Text(
            isPast ? 'Поминат' : 'Претстоен',
            style: TextStyle(
              color: colors.onAccent,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
