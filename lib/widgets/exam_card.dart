import 'package:material_ui/material_ui.dart';

import 'package:exam_schedule/models/exam.dart';
import 'package:exam_schedule/utils/date_formatter.dart';
import 'package:exam_schedule/utils/exam_colors.dart';
import 'package:exam_schedule/widgets/exam_status_chip.dart';

/// Card with the subject, date, time and rooms of one exam.
///
/// Past and upcoming exams get different colors (see [ExamColors]).
class ExamCard extends StatelessWidget {
  const ExamCard({
    super.key,
    required this.exam,
    required this.isPast,
    required this.onTap,
  });

  final Exam exam;
  final bool isPast;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = ExamColors.of(context, isPast: isPast);
    final textTheme = Theme.of(context).textTheme;

    return Card(
      color: colors.background,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              _DateBox(date: exam.dateTime, colors: colors),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ExamStatusChip(isPast: isPast),
                    const SizedBox(height: 6),
                    Text(
                      exam.subjectName,
                      style: textTheme.titleMedium?.copyWith(
                        color: colors.foreground,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 16,
                      runSpacing: 4,
                      children: [
                        _InfoRow(
                          icon: Icons.calendar_today,
                          text: formatDate(exam.dateTime),
                          color: colors.foreground,
                        ),
                        _InfoRow(
                          icon: Icons.access_time,
                          text: formatTime(exam.dateTime),
                          color: colors.foreground,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    _InfoRow(
                      icon: Icons.meeting_room_outlined,
                      text: exam.rooms.join(', '),
                      color: colors.foreground,
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: colors.foreground),
            ],
          ),
        ),
      ),
    );
  }
}

/// Day and short month of the exam, filled with the status color.
class _DateBox extends StatelessWidget {
  const _DateBox({required this.date, required this.colors});

  final DateTime date;
  final ExamColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: colors.accent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${date.day}',
            style: TextStyle(
              color: colors.onAccent,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              height: 1.1,
            ),
          ),
          Text(
            formatShortMonth(date),
            style: TextStyle(color: colors.onAccent, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

/// An icon followed by a short text.
class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text, required this.color});

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 6),
        Flexible(
          child: Text(text, style: TextStyle(color: color)),
        ),
      ],
    );
  }
}
