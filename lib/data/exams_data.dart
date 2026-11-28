import '../models/exam.dart';

/// Static (hardcoded) list of exams. Intentionally not in chronological
/// order – the home screen sorts it by date.
final List<Exam> exams = [
  Exam(
    subjectName: 'Мобилни информациски системи',
    dateTime: DateTime(2027, 1, 20, 9, 0),
    rooms: ['Лаб 215', 'Лаб 200АБ'],
  ),
  Exam(
    subjectName: 'Веб програмирање',
    dateTime: DateTime(2027, 1, 15, 13, 0),
    rooms: ['Лаб 138', 'Лаб 117'],
  ),
  Exam(
    subjectName: 'Бази на податоци',
    dateTime: DateTime(2026, 9, 12, 10, 0),
    rooms: ['Амфитеатар МФ'],
  ),
  Exam(
    subjectName: 'Оперативни системи',
    dateTime: DateTime(2027, 1, 27, 8, 0),
    rooms: ['Лаб 200АБ', 'Лаб 200В', 'Лаб 215'],
  ),
  Exam(
    subjectName: 'Компјутерски мрежи',
    dateTime: DateTime(2026, 11, 21, 12, 30),
    rooms: ['Лаб 3', 'Лаб 12'],
  ),
  Exam(
    subjectName: 'Алгоритми и податочни структури',
    dateTime: DateTime(2027, 2, 3, 9, 0),
    rooms: ['Бараки 2.2', 'Бараки 3.2'],
  ),
  Exam(
    subjectName: 'Објектно-ориентирано програмирање',
    dateTime: DateTime(2026, 9, 5, 14, 0),
    rooms: ['Лаб 138'],
  ),
  Exam(
    subjectName: 'Дискретна математика',
    dateTime: DateTime(2026, 12, 18, 10, 0),
    rooms: ['Амфитеатар ФИНКИ', 'Просторија 223'],
  ),
  Exam(
    subjectName: 'Вештачка интелигенција',
    dateTime: DateTime(2027, 1, 22, 15, 0),
    rooms: ['Лаб 117'],
  ),
  Exam(
    subjectName: 'Софтверско инженерство',
    dateTime: DateTime(2026, 11, 14, 11, 0),
    rooms: ['Просторија 315', 'Просторија 302'],
  ),
  Exam(
    subjectName: 'Електронска и мобилна трговија',
    dateTime: DateTime(2027, 2, 6, 12, 0),
    rooms: ['Лаб 215'],
  ),
  Exam(
    subjectName: 'Менаџмент на информациски системи',
    dateTime: DateTime(2026, 12, 9, 16, 0),
    rooms: ['Амфитеатар МФ', 'Просторија 223'],
  ),
];
