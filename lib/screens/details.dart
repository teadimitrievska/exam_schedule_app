import 'package:material_ui/material_ui.dart';
import '../models/exam_model.dart';
import '../helpers/date_time_format.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final exam = ModalRoute.of(context)!.settings.arguments as Exam;

    final bool isFinished = exam.isFinished(DateTime.now());
    final Duration diff = exam.dateTime.difference(DateTime.now());

    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B0D1E),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0B0D1E), Color(0xFF2E2A7A)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(26),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exam.subject,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color:
                    isFinished ? Colors.white24 : const Color(0xFF34D399),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    isFinished ? 'ЗАВРШЕН ИСПИТ' : 'СЛЕДЕН ТЕРМИН',
                    style: TextStyle(
                      color: isFinished ? Colors.white : const Color(0xFF064E3B),
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 2,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  _InfoRow(
                    icon: Icons.calendar_today_outlined,
                    color: const Color(0xFF1A237E),
                    label: 'ДАТУМ',
                    value: formatDate(exam.dateTime),
                  ),
                  const Divider(height: 28),
                  _InfoRow(
                    icon: Icons.access_time,
                    color: const Color(0xFFF59E0B),
                    label: 'ВРЕМЕ',
                    value: '${formatTime(exam.dateTime)} часот',
                  ),
                  const Divider(height: 28),
                  _InfoRow(
                    icon: Icons.meeting_room_outlined,
                    color: const Color(0xFF4F3FF0),
                    label: 'ПРОСТОРИИ',
                    value: exam.rooms.join(' / '),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: isFinished ? const Color(0xFFD9DCE8) : Colors.indigo,
              borderRadius: BorderRadius.circular(26),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      isFinished ? 'СТАТУС' : 'ВРЕМЕ ДО ИСПИТОТ',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8,
                        color:
                        isFinished ? const Color(0xFF475069) : Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  isFinished ? 'Испитот е завршен' : formatRemaining(diff),
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: isFinished ? const Color(0xFF2B3047) : Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String value;

  const _InfoRow({required this.icon, required this.color, required this.label, required this.value,});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: color),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF8A91AB),
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0F1226),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
