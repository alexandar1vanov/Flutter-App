/// One exam in the schedule.
class Exam {
  const Exam({
    required this.subjectName,
    required this.dateTime,
    required this.rooms,
  });

  /// Name of the subject (course).
  final String subjectName;

  /// Date and start time of the exam.
  final DateTime dateTime;

  /// Rooms in which the exam takes place.
  final List<String> rooms;

  /// Whether the exam started before [now].
  bool isPast(DateTime now) => dateTime.isBefore(now);

  /// Time from [now] until the exam starts. Negative once the exam is past.
  Duration timeLeft(DateTime now) => dateTime.difference(now);
}
