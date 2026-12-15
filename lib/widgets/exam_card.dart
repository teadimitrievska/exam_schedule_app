import 'package:material_ui/material_ui.dart';
import '../models/exam_model.dart';
import '../helpers/date_time_format.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final bool isFinished = exam.isFinished(DateTime.now());

    return GestureDetector(
      onTap: (){
        Navigator.pushNamed(context, "/details", arguments: exam);
      },
      child: Card(
          color: isFinished ? const Color(0xFFF3F4FB) : Colors.white,
          elevation: isFinished ? 0 : 2,
          shadowColor: Color(0xFF4F3FF0).withValues(alpha: 0.15),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
            side:BorderSide(
              color: isFinished ? const Color(0xFFD0D1D6) : const Color(0xFF3F51B5),
              width: 1,
            ),
          ),
          child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: isFinished ? const Color(0xFFE6E8F3) : const Color(0xFFD9F8E6),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text (
                              isFinished ? 'ПОМИНАТ ИСПИТ' : 'ИДЕН ИСПИТ',
                              style: TextStyle(
                                color: isFinished ? const Color(0xFF6B7490) : const Color(0xFF15803D),
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            exam.subject,
                            style: TextStyle(
                                color: isFinished ? const Color(0xFF6B7490) : const Color(0xFF0F1226),
                                fontSize: 20,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 14,
                            runSpacing: 6,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.calendar_today_outlined, size: 17, color: isFinished ? const Color(0xFF9AA1B8) : Colors.indigo[900]),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      formatDate(exam.dateTime),
                                      style: TextStyle(
                                          color: isFinished ? const Color(0xFF6B7490) : const Color(0xFF0F1226),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.access_time, size: 17, color: isFinished ? const Color(0xFF9AA1B8) : const Color(0xFFF59E0B)),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      formatTime(exam.dateTime),
                                      style: TextStyle(
                                          color: isFinished ? const Color(0xFF6B7490) : const Color(0xFF0F1226),
                                          fontSize: 14, fontWeight:
                                      FontWeight.w500),
                                    ),
                                  ),
                                ],
                              ),Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.meeting_room_outlined, size: 17, color: isFinished ? const Color(0xFF9AA1B8) : const Color(0xFF4F3FF0)),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      exam.rooms.join(' / '),
                                      style: TextStyle(
                                          color: isFinished ? const Color(0xFF6B7490) : const Color(0xFF0F1226),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                  ),
                  Icon(Icons.chevron_right, color: Colors.grey.shade400),
                ],
              ),
          ),
      ),
    );
  }
}