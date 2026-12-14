import 'package:material_ui/material_ui.dart';

import 'package:exam_schedule/models/exam.dart';
import 'package:exam_schedule/screens/exam_detail_screen.dart';
import 'package:exam_schedule/widgets/exam_card.dart';
import 'package:exam_schedule/widgets/exam_count_badge.dart';

/// Home screen: all exams as cards, in chronological order.
class ExamListScreen extends StatelessWidget {
  const ExamListScreen({
    super.key,
    required this.exams,
    required this.indexNumber,
  });

  final List<Exam> exams;

  /// Student index number, shown in the app bar title.
  final String indexNumber;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final sortedExams = [...exams]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(title: Text('Распоред за испити - $indexNumber')),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: sortedExams.length,
        itemBuilder: (context, index) {
          final exam = sortedExams[index];
          return ExamCard(
            exam: exam,
            isPast: exam.isPast(now),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => ExamDetailScreen(exam: exam),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: ExamCountBadge(count: sortedExams.length),
    );
  }
}
