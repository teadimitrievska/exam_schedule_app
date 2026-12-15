class Exam {
  String subject;
  DateTime dateTime;
  List<String> rooms;

  Exam({required this.subject, required this.dateTime, required this.rooms});

  bool isFinished(DateTime now) {
    return dateTime.isBefore(now);
  }
}