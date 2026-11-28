import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:appbar/data/exams_data.dart';
import 'package:appbar/main.dart';
import 'package:appbar/models/exam.dart';
import 'package:appbar/screens/exam_detail_screen.dart';
import 'package:appbar/utils/formatters.dart';

void main() {
  group('Exam list screen', () {
    testWidgets('shows the title with the student index', (tester) async {
      await tester.pumpWidget(const MyApp());

      expect(find.text('Exam Schedule - 233053'), findsOneWidget);
    });

    testWidgets('has at least 10 exams and shows the total in a badge', (
      tester,
    ) async {
      await tester.pumpWidget(const MyApp());

      expect(exams.length, greaterThanOrEqualTo(10));
      expect(find.byType(Badge), findsOneWidget);
      expect(find.text('${exams.length}'), findsOneWidget);
      expect(find.text('Total exams: ${exams.length}'), findsOneWidget);
    });

    testWidgets('lists exams in chronological order', (tester) async {
      await tester.pumpWidget(const MyApp());

      final sorted = [...exams]
        ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
      final first = tester.getTopLeft(find.text(sorted[0].subjectName));
      final second = tester.getTopLeft(find.text(sorted[1].subjectName));

      expect(first.dy, lessThan(second.dy));
    });

    testWidgets('tapping a card opens the detail screen', (tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.tap(find.byType(Card).first);
      await tester.pumpAndSettle();

      expect(find.text('Exam Details'), findsOneWidget);
      expect(find.byType(ExamDetailScreen), findsOneWidget);
    });
  });

  group('Exam detail screen', () {
    Widget wrap(Exam exam) => MaterialApp(home: ExamDetailScreen(exam: exam));

    testWidgets('shows time remaining for an upcoming exam', (tester) async {
      final exam = Exam(
        subjectName: 'Test Subject',
        dateTime: DateTime.now().add(
          const Duration(days: 3, hours: 5, minutes: 30),
        ),
        rooms: const ['Lab 215', 'Lab 138'],
      );
      await tester.pumpWidget(wrap(exam));

      expect(find.text('Time remaining'), findsOneWidget);
      expect(find.text('3 days, 5 hours'), findsOneWidget);
      expect(find.text('Lab 215'), findsOneWidget);
      expect(find.text('Lab 138'), findsOneWidget);
    });

    testWidgets('marks a past exam as passed', (tester) async {
      final exam = Exam(
        subjectName: 'Old Subject',
        dateTime: DateTime.now().subtract(
          const Duration(days: 2, hours: 1, minutes: 30),
        ),
        rooms: const ['Room 223'],
      );
      await tester.pumpWidget(wrap(exam));

      expect(find.text('Exam has passed'), findsOneWidget);
      expect(find.text('2 days, 1 hour ago'), findsOneWidget);
    });
  });

  group('Formatters', () {
    test('formatTimeRemaining uses the "X days, Y hours" format', () {
      expect(
        formatTimeRemaining(const Duration(days: 3, hours: 5, minutes: 10)),
        '3 days, 5 hours',
      );
      expect(formatTimeRemaining(const Duration(hours: 26)), '1 day, 2 hours');
    });

    test('formatDate and formatTime pad with zeros', () {
      final date = DateTime(2027, 1, 5, 9, 5);
      expect(formatDate(date), '05.01.2027');
      expect(formatTime(date), '09:05');
    });
  });
}
