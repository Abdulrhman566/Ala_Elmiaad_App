import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../domain/entities/reminder_view.dart';

extension ReminderStatusUi on ReminderStatus {
  Color get color => switch (this) {
        ReminderStatus.ok => AppColors.statusOk,
        ReminderStatus.soon => AppColors.statusSoon,
        ReminderStatus.late => AppColors.statusLate,
      };

  IconData get icon => switch (this) {
        ReminderStatus.ok => Icons.check_circle_rounded,
        ReminderStatus.soon => Icons.access_time_filled_rounded,
        ReminderStatus.late => Icons.warning_rounded,
      };

  String label(BuildContext context) => switch (this) {
        ReminderStatus.ok => context.l10n.statusOk,
        ReminderStatus.soon => context.l10n.statusSoon,
        ReminderStatus.late => context.l10n.statusLate,
      };
}

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final ReminderStatus status;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(status.icon, size: 18, color: status.color),
      label: Text(status.label(context)),
      side: BorderSide(color: status.color),
      visualDensity: VisualDensity.compact,
    );
  }
}

/// نص المتبقي: "باقي 12 يوم · باقي 340 كم" أو "متأخر 3 أيام".
String remainingText(BuildContext context, ReminderView view) {
  final l10n = context.l10n;
  final fmt = context.fmt;
  final parts = <String>[];
  final days = view.daysLeft;
  if (days != null) {
    parts.add(days < 0 ? l10n.overdueDays(-days) : l10n.daysLeft(days));
  }
  final km = view.kmLeft;
  if (km != null) {
    parts.add(km < 0
        ? l10n.overdueKm(fmt.number(-km))
        : l10n.kmLeft(fmt.number(km)));
  }
  return parts.join(' · ');
}
