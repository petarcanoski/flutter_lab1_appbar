import 'package:material_ui/material_ui.dart';

class ExamCountBadge extends StatelessWidget {
  final int count;

  const ExamCountBadge({
    super.key,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHigh,
        border: Border(top: BorderSide(color: colorScheme.outlineVariant)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Badge(
            label: Text(
              '$count',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            backgroundColor: colorScheme.primary,
            textColor: colorScheme.onPrimary,
            largeSize: 20,
            offset: const Offset(10, -8),
            child: Icon(Icons.event_note, size: 30, color: colorScheme.primary),
          ),
          const SizedBox(width: 18),
          Text(
            'Total exams: $count',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
