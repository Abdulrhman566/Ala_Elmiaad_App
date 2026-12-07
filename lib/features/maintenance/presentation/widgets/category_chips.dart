import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/category_labels.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../domain/entities/maintenance_entry_entity.dart';
import 'category_ui.dart';

/// اختيار نوع الصيانة بأزرار.
class CategoryPicker extends StatelessWidget {
  const CategoryPicker({super.key, required this.value, required this.onChanged});

  final MaintenanceCategory value;
  final ValueChanged<MaintenanceCategory> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        for (final c in MaintenanceCategory.values)
          ChoiceChip(
            avatar: Icon(c.icon, size: 18),
            label: Text(c.label(l10n)),
            selected: c == value,
            onSelected: (_) => onChanged(c),
          ),
      ],
    );
  }
}
