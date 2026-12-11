import 'dart:async';

import 'package:flutter/material.dart';

import 'models/exam.dart';
import 'screens/exam_details_screen.dart';
import 'screens/exam_list_screen.dart';

void main() => runApp(const ExamApp());

class ExamApp extends StatelessWidget {
  const ExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)),
      routes: {
        '/': (context) => _Clock(builder: (now) => ExamListScreen(now: now)),
        '/details': (context) {
          final exam = ModalRoute.of(context)!.settings.arguments as Exam;
          return _Clock(builder: (now) => ExamDetailsScreen(exam: exam, now: now));
        },
      },
    );
  }
}

class _Clock extends StatefulWidget {
  const _Clock({required this.builder});

  final Widget Function(DateTime now) builder;

  @override
  State<_Clock> createState() => _ClockState();
}

class _ClockState extends State<_Clock> {
  late final Timer timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(minutes: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(DateTime.now());
}
