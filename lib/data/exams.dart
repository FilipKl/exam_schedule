import '../models/exam.dart';

final List<Exam> exams = [
  Exam(subject: 'Мобилни информациски системи', dateTime: DateTime(2027, 1, 18, 10), rooms: ['Лаб. 2', 'Лаб. 3']),
  Exam(subject: 'Дискретна математика', dateTime: DateTime(2026, 11, 23, 9), rooms: ['Амф. 1']),
  Exam(subject: 'Бази на податоци', dateTime: DateTime(2027, 1, 20, 12, 30), rooms: ['Амф. 2', 'Сала 201']),
  Exam(subject: 'Компјутерски мрежи', dateTime: DateTime(2026, 12, 4, 11), rooms: ['Сала 101']),
  Exam(subject: 'Оперативни системи', dateTime: DateTime(2027, 1, 18, 14), rooms: ['Лаб. 1']),
  Exam(subject: 'Структурно програмирање', dateTime: DateTime(2026, 11, 19, 8, 30), rooms: ['Лаб. 1', 'Лаб. 2']),
  Exam(subject: 'Веб програмирање', dateTime: DateTime(2027, 1, 22, 9), rooms: ['Лаб. 3']),
  Exam(subject: 'Алгоритми и податочни структури', dateTime: DateTime(2026, 12, 15, 10), rooms: ['Амф. 1', 'Амф. 2']),
  Exam(subject: 'Софтверско инженерство', dateTime: DateTime(2027, 1, 26, 13), rooms: ['Сала 202']),
  Exam(subject: 'Вештачка интелигенција', dateTime: DateTime(2027, 1, 29, 10, 30), rooms: ['Амф. 2']),
]..sort((first, second) => first.dateTime.compareTo(second.dateTime));
