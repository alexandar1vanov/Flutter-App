import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:exam_schedule/data/exam_data.dart';
import 'package:exam_schedule/main.dart';
import 'package:exam_schedule/models/exam.dart';
import 'package:exam_schedule/screens/exam_list_screen.dart';
import 'package:exam_schedule/utils/date_formatter.dart';
import 'package:exam_schedule/widgets/exam_card.dart';
import 'package:exam_schedule/widgets/exam_count_badge.dart';

Widget _listScreen(List<Exam> exams) => MaterialApp(
  home: ExamListScreen(exams: exams, indexNumber: '233134'),
);

void main() {
  test('hardcoded schedule has at least 10 exams', () {
    expect(exams.length, greaterThanOrEqualTo(10));
  });

  test('formatDaysHours uses the "X дена, Y часа" format', () {
    expect(
      formatDaysHours(const Duration(days: 3, hours: 5, minutes: 40)),
      '3 дена, 5 часа',
    );
    expect(formatDaysHours(const Duration(days: 1, hours: 1)), '1 ден, 1 час');
    expect(
      formatDaysHours(const Duration(days: 11, hours: 21)),
      '11 дена, 21 час',
    );
    expect(formatDaysHours(Duration.zero), '0 дена, 0 часа');
  });

  testWidgets('home screen shows the title and the total exam badge', (
    tester,
  ) async {
    await tester.pumpWidget(const ExamScheduleApp());

    expect(find.text('Распоред за испити - 233134'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(ExamCountBadge),
        matching: find.text('${exams.length}'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('exams are sorted by date and past ones are marked', (
    tester,
  ) async {
    final now = DateTime.now();
    await tester.pumpWidget(
      _listScreen([
        Exam(
          subjectName: 'Трет',
          dateTime: now.add(const Duration(days: 20)),
          rooms: const ['Лаб. 3'],
        ),
        Exam(
          subjectName: 'Прв',
          dateTime: now.subtract(const Duration(days: 5)),
          rooms: const ['Лаб. 1'],
        ),
        Exam(
          subjectName: 'Втор',
          dateTime: now.add(const Duration(days: 2)),
          rooms: const ['Лаб. 2'],
        ),
      ]),
    );

    final order = tester
        .widgetList<ExamCard>(find.byType(ExamCard))
        .map((card) => card.exam.subjectName)
        .toList();
    expect(order, ['Прв', 'Втор', 'Трет']);
    expect(find.text('Поминат'), findsOneWidget);
    expect(find.text('Претстоен'), findsNWidgets(2));
  });

  testWidgets('tapping a card opens its details with the time left', (
    tester,
  ) async {
    final examTime = DateTime.now().add(
      const Duration(days: 3, hours: 5, minutes: 30),
    );
    await tester.pumpWidget(
      _listScreen([
        Exam(
          subjectName: 'Мобилни информациски системи',
          dateTime: examTime,
          rooms: const ['Лаб. 138', 'Лаб. 215'],
        ),
      ]),
    );

    await tester.tap(find.byType(ExamCard));
    await tester.pumpAndSettle();

    expect(find.text('Детали за испит'), findsOneWidget);
    expect(find.text('3 дена, 5 часа'), findsOneWidget);
    expect(find.text('Лаб. 215'), findsOneWidget);
  });
}
