import 'package:flutter/material.dart';

import '../models/exam.dart';
import 'exam_info.dart';

class ExamCard extends StatelessWidget {
  const ExamCard({super.key, required this.exam, required this.now, required this.onTap});

  final Exam exam;
  final DateTime now;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final upcoming = exam.dateTime.isAfter(now);
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: upcoming ? colors.primaryContainer : colors.surfaceContainerHighest,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(upcoming ? 'Претстои' : 'Поминат', style: Theme.of(context).textTheme.labelMedium),
              const SizedBox(height: 4),
              Row(children: [
                Expanded(child: Text(exam.subject, style: Theme.of(context).textTheme.titleMedium)),
                const Icon(Icons.chevron_right),
              ]),
              const SizedBox(height: 8),
              ExamInfo(icon: Icons.calendar_today_outlined, label: '${exam.dateLabel}  ·  ${exam.timeLabel}'),
              const SizedBox(height: 4),
              ExamInfo(icon: Icons.meeting_room_outlined, label: exam.rooms.join(', ')),
            ],
          ),
        ),
      ),
    );
  }
}
