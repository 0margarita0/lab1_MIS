import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  List<Exam> get exams => [
    Exam(
      subject: 'Алгоритми и податочни структури',
      dateTime: DateTime(2025, 2, 10, 9, 0),
      rooms: ['201', '202'],
      isPassed: false,
    ),
    Exam(
      subject: 'Бази на податоци',
      dateTime: DateTime(2025, 1, 25, 11, 0),
      rooms: ['301'],
      isPassed: true,
    ),
    Exam(
      subject: 'Оперативни системи',
      dateTime: DateTime(2025, 2, 15, 10, 0),
      rooms: ['101'],
      isPassed: false,
    ),
    Exam(
      subject: 'Мрежи и комуникации',
      dateTime: DateTime(2025, 2, 20, 8, 0),
      rooms: ['102', '103'],
      isPassed: false,
    ),
    Exam(
      subject: 'Вештачка интелигенција',
      dateTime: DateTime(2025, 3, 1, 12, 0),
      rooms: ['105'],
      isPassed: false,
    ),
    Exam(
      subject: 'Веб програмирање',
      dateTime: DateTime(2025, 2, 5, 9, 0),
      rooms: ['401'],
      isPassed: true,
    ),
    Exam(
      subject: 'Информациски системи',
      dateTime: DateTime(2025, 2, 12, 10, 0),
      rooms: ['205'],
      isPassed: false,
    ),
    Exam(
      subject: 'Компјутерска архитектура',
      dateTime: DateTime(2025, 1, 28, 9, 0),
      rooms: ['303'],
      isPassed: true,
    ),
    Exam(
      subject: 'Менаџмент во ИТ',
      dateTime: DateTime(2025, 3, 5, 13, 0),
      rooms: ['501'],
      isPassed: false,
    ),
    Exam(
      subject: 'Мобилни апликации',
      dateTime: DateTime(2025, 3, 10, 9, 30),
      rooms: ['601'],
      isPassed: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final sortedExams = [...exams]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(title: const Text('Распоред за испити - 221060')),
      body: ListView.builder(
        itemCount: sortedExams.length,
        itemBuilder: (context, index) {
          final exam = sortedExams[index];
          return ExamCard(
            exam: exam,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: exam)),
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.blue,
        child: Text(
          'Вкупно испити: ${exams.length}',
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
