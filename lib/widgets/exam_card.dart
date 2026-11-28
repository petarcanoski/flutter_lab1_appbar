import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../utils/formatters.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isPast = exam.isPast;

    final backgroundColor = isPast
        ? Colors.grey.shade200
        : colorScheme.primaryContainer;
    final accentColor = isPast ? Colors.grey.shade500 : colorScheme.primary;
    final textColor = isPast
        ? Colors.grey.shade700
        : colorScheme.onPrimaryContainer;

    return Card(
      color: backgroundColor,
      elevation: isPast ? 0 : 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 6, color: accentColor),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              exam.subjectName,
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: textColor,
                                decoration: isPast
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                decorationColor: textColor,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          _StatusChip(isPast: isPast, color: accentColor),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: _IconText(
                              icon: Icons.calendar_today,
                              text: formatDate(exam.dateTime),
                              color: textColor,
                            ),
                          ),
                          Expanded(
                            child: _IconText(
                              icon: Icons.access_time,
                              text: formatTime(exam.dateTime),
                              color: textColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      _IconText(
                        icon: Icons.meeting_room,
                        text: exam.rooms.join(', '),
                        color: textColor,
                      ),
                    ],
                  ),
                ),
              ),
              Icon(Icons.chevron_right, color: accentColor),
              const SizedBox(width: 4),
            ],
          ),
        ),
      ),
    );
  }
}

class _IconText extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const _IconText({
    required this.icon,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 6),
        Flexible(
          child: Text(text, style: TextStyle(fontSize: 14, color: color)),
        ),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  final bool isPast;
  final Color color;

  const _StatusChip({required this.isPast, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isPast ? Icons.check_circle : Icons.upcoming,
            size: 14,
            color: color,
          ),
          const SizedBox(width: 4),
          Text(
            isPast ? 'Поминат' : 'Претстоен',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
