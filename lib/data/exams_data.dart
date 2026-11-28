import '../models/exam.dart';

/// Static (hardcoded) list of exams. Intentionally not in chronological
/// order – the home screen sorts it by date.
final List<Exam> exams = [
  Exam(
    subjectName: 'Mobile Information Systems',
    dateTime: DateTime(2027, 1, 20, 9, 0),
    rooms: ['Lab 215', 'Lab 200AB'],
  ),
  Exam(
    subjectName: 'Web Programming',
    dateTime: DateTime(2027, 1, 15, 13, 0),
    rooms: ['Lab 138', 'Lab 117'],
  ),
  Exam(
    subjectName: 'Databases',
    dateTime: DateTime(2026, 9, 12, 10, 0),
    rooms: ['Amphitheater MF'],
  ),
  Exam(
    subjectName: 'Operating Systems',
    dateTime: DateTime(2027, 1, 27, 8, 0),
    rooms: ['Lab 200AB', 'Lab 200C', 'Lab 215'],
  ),
  Exam(
    subjectName: 'Computer Networks',
    dateTime: DateTime(2026, 11, 21, 12, 30),
    rooms: ['Lab 3', 'Lab 12'],
  ),
  Exam(
    subjectName: 'Algorithms and Data Structures',
    dateTime: DateTime(2027, 2, 3, 9, 0),
    rooms: ['Barracks 2.2', 'Barracks 3.2'],
  ),
  Exam(
    subjectName: 'Object-Oriented Programming',
    dateTime: DateTime(2026, 9, 5, 14, 0),
    rooms: ['Lab 138'],
  ),
  Exam(
    subjectName: 'Discrete Mathematics',
    dateTime: DateTime(2026, 12, 18, 10, 0),
    rooms: ['Amphitheater FINKI', 'Room 223'],
  ),
  Exam(
    subjectName: 'Artificial Intelligence',
    dateTime: DateTime(2027, 1, 22, 15, 0),
    rooms: ['Lab 117'],
  ),
  Exam(
    subjectName: 'Software Engineering',
    dateTime: DateTime(2026, 11, 14, 11, 0),
    rooms: ['Room 315', 'Room 302'],
  ),
  Exam(
    subjectName: 'E-Commerce',
    dateTime: DateTime(2027, 2, 6, 12, 0),
    rooms: ['Lab 215'],
  ),
  Exam(
    subjectName: 'Management of Information Systems',
    dateTime: DateTime(2026, 12, 9, 16, 0),
    rooms: ['Amphitheater MF', 'Room 223'],
  ),
];
