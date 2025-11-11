import 'package:flutter/material.dart';
import '../models/exam.dart';
import 'package:intl/intl.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = exam.isPassed ? Colors.green[100] : Colors.orange[100];

    return Card(
      color: color,
      margin: const EdgeInsets.all(8),
      child: ListTile(
        leading: const Icon(Icons.school),
        title: Text(
          exam.subject,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${DateFormat('dd.MM.yyyy – HH:mm').format(exam.dateTime)}\nПростории: ${exam.rooms.join(', ')}',
        ),
        trailing: Icon(
          exam.isPassed ? Icons.check_circle : Icons.access_time,
          color: exam.isPassed ? Colors.green : Colors.orange,
        ),
        onTap: onTap,
      ),
    );
  }
}
