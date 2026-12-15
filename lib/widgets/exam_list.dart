import 'package:material_ui/material_ui.dart';
import '../models/exam_model.dart';
import 'exam_card.dart';

class ExamList extends StatelessWidget {
  final List<Exam> exams;

  const ExamList({super.key, required this.exams});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 100),
      physics: const BouncingScrollPhysics(),
      itemCount: exams.length,
      itemBuilder: (context, index) {
        return ExamCard(exam: exams[index]);
      },
    );
  }
}
