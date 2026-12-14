import 'package:material_ui/material_ui.dart';

import 'package:exam_schedule/utils/date_formatter.dart';
import 'package:exam_schedule/utils/exam_colors.dart';

/// Highlighted card with the time left until the exam, as `X дена, Y часа`.
///
/// [timeLeft] is negative when the exam is already past. The card then says
/// how long ago the exam took place.
class TimeLeftCard extends StatelessWidget {
  const TimeLeftCard({super.key, required this.timeLeft});

  final Duration timeLeft;

  @override
  Widget build(BuildContext context) {
    final isPast = timeLeft.isNegative;
    final colors = ExamColors.of(context, isPast: isPast);
    final textTheme = Theme.of(context).textTheme;

    return Card(
      color: colors.accent,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(
              isPast ? Icons.history : Icons.hourglass_bottom,
              size: 40,
              color: colors.onAccent,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isPast
                        ? 'Испитот се одржа пред'
                        : 'Преостанато време до испитот',
                    style: textTheme.titleSmall?.copyWith(
                      color: colors.onAccent,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    formatDaysHours(timeLeft.abs()),
                    style: textTheme.headlineSmall?.copyWith(
                      color: colors.onAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
