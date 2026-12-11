import 'package:flutter/material.dart';

import '../data/exams.dart';
import '../widgets/exam_card.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key, required this.now});

  final DateTime now;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Распоред за испити - 233119')),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];
          return ExamCard(
            exam: exam,
            now: now,
            onTap: () => Navigator.pushNamed(context, '/details', arguments: exam),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Center(heightFactor: 1, child: Chip(
            avatar: const Icon(Icons.event_note),
            label: Text('Вкупно испити: ${exams.length}'),
          )),
        ),
      ),
    );
  }
}
