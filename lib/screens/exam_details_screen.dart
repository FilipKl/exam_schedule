import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../widgets/exam_info.dart';

class ExamDetailsScreen extends StatelessWidget {
  const ExamDetailsScreen({super.key, required this.exam, required this.now});

  final Exam exam;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final difference = exam.dateTime.difference(now);
    final remaining = difference.isNegative ? Duration.zero : difference;
    return Scaffold(
      appBar: AppBar(title: const Text('Детали за испитот')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(exam.subject, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          Card(child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              ExamInfo(icon: Icons.calendar_today_outlined, label: 'Датум: ${exam.dateLabel}'),
              const Divider(height: 24),
              ExamInfo(icon: Icons.schedule, label: 'Време: ${exam.timeLabel}'),
              const Divider(height: 24),
              ExamInfo(icon: Icons.meeting_room_outlined, label: 'Простории: ${exam.rooms.join(', ')}'),
            ]),
          )),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.hourglass_bottom),
            title: Text(exam.dateTime.isAfter(now) ? 'Преостанато време' : 'Испитот е поминат'),
            subtitle: Text('${remaining.inDays} дена, ${remaining.inHours % 24} часа'),
          ),
        ],
      ),
    );
  }
}
