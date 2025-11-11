import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../screens/exam_detail_screen.dart';
import 'package:intl/intl.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  const ExamCard({super.key, required this.exam});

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
      final minutes = difference.inMinutes % 60;
      return 'За $days дена, $hours ч., $minutes мин.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPast = exam.date.isBefore(DateTime.now());

    return Card(
      color: isPast ? Colors.green[50] : Colors.orange[50],
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ExamDetailScreen(exam: exam),
            ),
          );
        },
        leading: const Icon(Icons.school, color: Colors.blue),
        title: Text(exam.subject, style: const TextStyle(fontSize: 18)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(formatDate(exam.date)),
              ],
            ),
            Row(
              children: [
                const Icon(Icons.location_on, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(exam.locations.join(', ')),
              ],
            ),
          ],
        ),
        trailing: Text(
          getCountdown(exam.date),
          style: TextStyle(
            color: isPast ? Colors.green : Colors.orange,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
