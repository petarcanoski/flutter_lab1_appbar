import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../utils/formatters.dart';
import '../widgets/info_row.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isPast = exam.isPast;
    final accentColor = isPast ? Colors.grey.shade600 : colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испитот'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildHeader(context, isPast, accentColor),
          const SizedBox(height: 16),
          _buildTimeRemaining(context, isPast),
          const SizedBox(height: 16),
          _buildDetails(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isPast, Color accentColor) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 34,
              backgroundColor: isPast
                  ? Colors.grey.shade200
                  : colorScheme.primaryContainer,
              child: Icon(Icons.school, size: 36, color: accentColor),
            ),
            const SizedBox(height: 12),
            Text(
              exam.subjectName,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Chip(
              avatar: Icon(
                isPast ? Icons.check_circle : Icons.upcoming,
                size: 18,
                color: accentColor,
              ),
              label: Text(isPast ? 'Поминат' : 'Претстоен'),
              labelStyle: TextStyle(
                color: accentColor,
                fontWeight: FontWeight.w600,
              ),
              side: BorderSide(color: accentColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeRemaining(BuildContext context, bool isPast) {
    final colorScheme = Theme.of(context).colorScheme;
    final timeText = formatTimeRemaining(exam.timeUntil);

    final backgroundColor = isPast ? Colors.grey.shade300 : colorScheme.primary;
    final foregroundColor = isPast
        ? Colors.grey.shade800
        : colorScheme.onPrimary;

    return Card(
      color: backgroundColor,
      elevation: isPast ? 0 : 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
        child: Row(
          children: [
            Icon(
              isPast ? Icons.history : Icons.hourglass_bottom,
              size: 40,
              color: foregroundColor,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isPast ? 'Испитот е поминат' : 'Преостанато време',
                    style: TextStyle(
                      fontSize: 14,
                      color: foregroundColor.withValues(alpha: 0.85),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isPast ? 'пред $timeText' : timeText,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: foregroundColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetails(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final roomCount = exam.rooms.length;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Детали',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(height: 20),
            InfoRow(
              icon: Icons.calendar_today,
              label: 'Датум',
              value: formatDate(exam.dateTime),
            ),
            InfoRow(
              icon: Icons.today,
              label: 'Ден',
              value: formatWeekday(exam.dateTime),
            ),
            InfoRow(
              icon: Icons.access_time,
              label: 'Време',
              value: formatTime(exam.dateTime),
            ),
            InfoRow(
              icon: Icons.meeting_room,
              label: 'Простории',
              value:
                  '$roomCount ${roomCount == 1 ? 'просторија' : 'простории'}',
            ),
            Padding(
              padding: const EdgeInsets.only(left: 54, top: 4),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final room in exam.rooms)
                    Chip(
                      avatar: Icon(
                        Icons.location_on,
                        size: 18,
                        color: colorScheme.primary,
                      ),
                      label: Text(room),
                      backgroundColor: colorScheme.primaryContainer,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
