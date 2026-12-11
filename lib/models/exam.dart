class Exam {
  const Exam({
    required this.subject,
    required this.dateTime,
    required this.rooms,
  });

  final String subject;
  final DateTime dateTime;
  final List<String> rooms;

  String get dateLabel {
    return '${_twoDigits(dateTime.day)}.${_twoDigits(dateTime.month)}.${dateTime.year}';
  }

  String get timeLabel {
    return '${_twoDigits(dateTime.hour)}:${_twoDigits(dateTime.minute)}';
  }

  String _twoDigits(int value) => value.toString().padLeft(2, '0');
}
