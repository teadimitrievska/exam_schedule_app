import 'package:material_ui/material_ui.dart';
import '../models/exam_model.dart';
import '../widgets/exams_badge.dart';
import '../widgets/exam_list.dart';


class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<Exam> exams = [
    Exam(
      subject: 'Калкулус',
      dateTime: DateTime(2026, 12, 21, 9, 0),
      rooms: ['Амф. ФИНКИ'],
    ),
    Exam(
      subject: 'Објектно-ориентирано програмирање',
      dateTime: DateTime(2026, 12, 30, 12, 0), //
      rooms: ['Лаб. 2', 'Лаб. 3'],
    ),
    Exam(
      subject: 'Компјутерски мрежи',
      dateTime: DateTime(2026, 12, 6, 10, 30),
      rooms: ['Лаб. 117'],
    ),
    Exam(
      subject: 'Бази на податоци',
      dateTime: DateTime(2026, 11, 11, 9, 0),
      rooms: ['Лаб. 215', 'Лаб. 117'],
    ),
    Exam(
      subject: 'Алгоритми и податочни структури',
      dateTime: DateTime(2026, 12, 17, 13, 0), //
      rooms: ['Лаб. 138', 'Лаб. 215'],
    ),
    Exam(
      subject: 'Веб програмирање',
      dateTime: DateTime(2026, 12, 23, 11, 0),
      rooms: ['Лаб. 12', 'Лаб. 13'],
    ),
    Exam(
      subject: 'Оперативни системи',
      dateTime: DateTime(2026, 12, 25, 8, 30), //
      rooms: ['Лаб. 200а'],
    ),
    Exam(
      subject: 'Основи на роботиката',
      dateTime: DateTime(2027, 1, 28, 10, 0),
      rooms: ['Амф. ФИНКИ', 'Барака 3.2'],
    ),
    Exam(
      subject: 'Вештачка интелигенција',
      dateTime: DateTime(2027, 1, 8, 14, 0),
      rooms: ['Лаб. 3', 'Лаб. 138'],
    ),
    Exam(
      subject: 'Машинско учење',
      dateTime: DateTime(2027, 1, 12, 9, 30),
      rooms: ['Лаб. 117'],
    ),
    Exam(
      subject: 'Мобилни информациски системи',
      dateTime: DateTime(2027, 1, 15, 12, 0),
      rooms: ['Лаб. 215', 'Лаб. 200в'],
    ),
    Exam(
      subject: 'Веројатност и статистика',
      dateTime: DateTime(2027, 1, 20, 16, 0),
      rooms: ['Барака 3.2'],
    ),
  ];

  @override
  void initState() {
    super.initState();
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B0D1E),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          widget.title,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: Stack(
        children: [
          ExamList(exams: exams),
          Positioned(
            left: 0,
            right: 0,
            bottom: 20,
            child: Center(child: ExamCountBadge(count: exams.length)),
          ),
        ],
      ),
    );
  }
}
