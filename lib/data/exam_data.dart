import '../models/exam.dart';

final List<Exam> exams = [
  Exam(
    subject: 'Математика 1',
    date: DateTime.now().subtract(Duration(days: 10, hours: 3)),
    locations: ['Сала 101'],
  ),
  Exam(
    subject: 'Физика 1',
    date: DateTime.now().subtract(Duration(days: 2, hours: 5)),
    locations: ['Сала 102', 'Сала 103'],
  ),
  Exam(
    subject: 'Програмирање 1',
    date: DateTime.now().add(Duration(days: 1, hours: 4)),
    locations: ['Сала 201'],
  ),
  Exam(
    subject: 'Информатика',
    date: DateTime.now().add(Duration(days: 3, hours: 2)),
    locations: ['Сала 202'],
  ),
  Exam(
    subject: 'Англиски јазик',
    date: DateTime.now().add(Duration(days: 5, hours: 1)),
    locations: ['Сала 301'],
  ),
  Exam(
    subject: 'Филозофија',
    date: DateTime.now().add(Duration(days: 7, hours: 3)),
    locations: ['Сала 302'],
  ),
  Exam(
    subject: 'Биологија',
    date: DateTime.now().add(Duration(days: 9, hours: 2)),
    locations: ['Сала 401'],
  ),
  Exam(
    subject: 'Хемија',
    date: DateTime.now().subtract(Duration(days: 1, hours: 2)),
    locations: ['Сала 402'],
  ),
  Exam(
    subject: 'Историја',
    date: DateTime.now().add(Duration(days: 12)),
    locations: ['Сала 501'],
  ),
  Exam(
    subject: 'Географија',
    date: DateTime.now().add(Duration(days: 15, hours: 5)),
    locations: ['Сала 502'],
  ),
];
