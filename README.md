# Распоред за испити - 233134

Flutter апликација за распоред на испити, со статички (hardcoded) податоци.

## Функционалности

- Почетен екран со 12 испити прикажани во картички (`Card`), подредени хронолошки по датум.
- За секој испит: име на предмет, датум, време и простории, со соодветни икони.
- Различни бои за поминати (сиви) и претстојни (сини) испити.
- Беџ најдолу на екранот со вкупниот број на испити.
- Клик на картичка го отвора деталниот преглед на испитот, со преостанатото време
  до испитот во формат „X дена, Y часа“.

## Слики од екранот

<p>
  <img src="screenshots/exam_list.png" alt="Листа на испити" width="250">
  <img src="screenshots/exam_detail_upcoming.png" alt="Детали за претстоен испит" width="250">
  <img src="screenshots/exam_detail_past.png" alt="Детали за поминат испит" width="250">
</p>

## Структура

```
lib/
  main.dart                      апликација и тема
  models/exam.dart               класа Exam (subjectName, dateTime, rooms)
  data/exam_data.dart            hardcoded листа на испити
  screens/exam_list_screen.dart  почетен екран (листа)
  screens/exam_detail_screen.dart детален преглед
  widgets/                       ExamCard, ExamCountBadge, ExamStatusChip,
                                 DetailRow, TimeLeftCard
  utils/                         форматирање на датуми, бои за статус
test/widget_test.dart            тестови
```

## Стартување

```
flutter pub get
flutter run
flutter test
```
