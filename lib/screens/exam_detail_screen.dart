import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'package:exam_schedule/models/exam.dart';
import 'package:exam_schedule/utils/date_formatter.dart';
import 'package:exam_schedule/utils/exam_colors.dart';
import 'package:exam_schedule/widgets/detail_row.dart';
import 'package:exam_schedule/widgets/exam_status_chip.dart';
import 'package:exam_schedule/widgets/time_left_card.dart';

/// Shows all details of one exam and the time left until it starts.
class ExamDetailScreen extends StatefulWidget {
  const ExamDetailScreen({super.key, required this.exam});

  final Exam exam;

  @override
  State<ExamDetailScreen> createState() => _ExamDetailScreenState();
}

class _ExamDetailScreenState extends State<ExamDetailScreen> {
  DateTime _now = DateTime.now();
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    // Keep the countdown up to date while the screen is open.
    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final exam = widget.exam;
    final isPast = exam.isPast(_now);
    final colors = ExamColors.of(context, isPast: isPast);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Детали за испит')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: colors.background,
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ExamStatusChip(isPast: isPast),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.menu_book, color: colors.foreground),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          exam.subjectName,
                          style: textTheme.headlineSmall?.copyWith(
                            color: colors.foreground,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          TimeLeftCard(timeLeft: exam.timeLeft(_now)),
          const SizedBox(height: 12),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                DetailRow(
                  icon: Icons.calendar_today,
                  label: 'Датум',
                  color: colors.accent,
                  child: Text(formatLongDate(exam.dateTime)),
                ),
                const Divider(height: 1, indent: 76),
                DetailRow(
                  icon: Icons.access_time,
                  label: 'Време',
                  color: colors.accent,
                  child: Text('${formatTime(exam.dateTime)} ч.'),
                ),
                const Divider(height: 1, indent: 76),
                DetailRow(
                  icon: Icons.meeting_room_outlined,
                  label: exam.rooms.length == 1 ? 'Просторија' : 'Простории',
                  color: colors.accent,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final room in exam.rooms)
                        Chip(
                          avatar: Icon(
                            Icons.location_on,
                            size: 18,
                            color: colors.accent,
                          ),
                          label: Text(room),
                          visualDensity: VisualDensity.compact,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
