import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;
  const ExamDetailScreen({super.key, required this.exam});

  String formatDate(DateTime date) {
    return DateFormat('dd.MM.yyyy HH:mm').format(date);
  }

  String getCountdown(DateTime examDate) {
    final now = DateTime.now();
    if (examDate.isBefore(now)) {
      return 'Поминат';
    } else {
      final difference = examDate.difference(now);
      final days = difference.inDays;
      final hours = difference.inHours % 24;
      return '$days дена, $hours часа';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPast = exam.date.isBefore(DateTime.now());

    return Scaffold(
      appBar: AppBar(title: Text(exam.subject)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.calendar_today),
                const SizedBox(width: 8),
                Text(
                  'Датум: ${formatDate(exam.date)}',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on),
                const SizedBox(width: 8),
                Text(
                  'Простории: ${exam.locations.join(', ')}',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Статус: ${getCountdown(exam.date)}',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isPast ? Colors.green : Colors.orange,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
