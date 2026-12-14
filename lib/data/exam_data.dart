import 'package:exam_schedule/models/exam.dart';

/// Hardcoded exam schedule (static data).
///
/// The entries are deliberately not in chronological order: the home screen
/// sorts them by date before it shows them.
final List<Exam> exams = [
  Exam(
    subjectName: 'Мобилни информациски системи',
    dateTime: DateTime(2027, 1, 20, 9, 0),
    rooms: ['Лаб. 138', 'Лаб. 215'],
  ),
  Exam(
    subjectName: 'Бази на податоци',
    dateTime: DateTime(2026, 11, 18, 10, 0),
    rooms: ['Б 3.2', 'АМФ ТМФ'],
  ),
  Exam(
    subjectName: 'Веб програмирање',
    dateTime: DateTime(2027, 1, 21, 13, 0),
    rooms: ['Лаб. 200АБ', 'Лаб. 200В'],
  ),
  Exam(
    subjectName: 'Компјутерски мрежи и безбедност',
    dateTime: DateTime(2026, 12, 2, 14, 0),
    rooms: ['Б 2.2'],
  ),
  Exam(
    subjectName: 'Оперативни системи',
    dateTime: DateTime(2027, 1, 26, 8, 0),
    rooms: ['Лаб. 117', 'Лаб. 13', 'Лаб. 12'],
  ),
  Exam(
    subjectName: 'Интеракција човек-компјутер',
    dateTime: DateTime(2026, 12, 16, 9, 0),
    rooms: ['Лаб. 2', 'Лаб. 3'],
  ),
  Exam(
    subjectName: 'Вештачка интелигенција',
    dateTime: DateTime(2027, 2, 2, 11, 0),
    rooms: ['АМФ ТМФ'],
  ),
  Exam(
    subjectName: 'Дизајн и анализа на алгоритми',
    dateTime: DateTime(2026, 11, 25, 9, 0),
    rooms: ['Лаб. 138'],
  ),
  Exam(
    subjectName: 'Софтверско инженерство',
    dateTime: DateTime(2026, 12, 18, 12, 0),
    rooms: ['Лаб. 215', 'Б 3.2'],
  ),
  Exam(
    subjectName: 'Веројатност и статистика',
    dateTime: DateTime(2027, 1, 14, 15, 0),
    rooms: ['Б 1', 'Б 2.2'],
  ),
  Exam(
    subjectName: 'Објектно-ориентирано програмирање',
    dateTime: DateTime(2026, 12, 8, 10, 0),
    rooms: ['Лаб. 200АБ'],
  ),
  Exam(
    subjectName: 'Машинско учење',
    dateTime: DateTime(2027, 1, 29, 13, 0),
    rooms: ['Лаб. 215', 'Лаб. 117'],
  ),
];
