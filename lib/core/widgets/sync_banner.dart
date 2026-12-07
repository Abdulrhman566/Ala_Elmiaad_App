import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../sync/sync_cubit.dart';
import '../theme/app_spacing.dart';
import '../utils/l10n_extension.dart';

/// شريط صغير بيظهر لما التطبيق أوفلاين أو في تغييرات مستنية المزامنة.
class SyncBanner extends StatelessWidget {
  const SyncBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return BlocBuilder<SyncCubit, SyncState>(
      builder: (context, state) {
        if (!state.offline && state.pending == 0 && !state.isSyncing) {
          return const SizedBox.shrink();
        }
        final text = state.offline
            ? (state.pending > 0
                ? l10n.offlinePending(state.pending)
                : l10n.offlineNoPending)
            : (state.isSyncing ? l10n.syncing : l10n.pendingSync(state.pending));
        return Material(
          color: state.offline ? scheme.errorContainer : scheme.secondaryContainer,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            child: Row(
              children: [
                Icon(
                  state.offline ? Icons.cloud_off_rounded : Icons.sync_rounded,
                  size: 18,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(text, style: Theme.of(context).textTheme.bodySmall),
                ),
                if (!state.isSyncing)
                  TextButton(
                    onPressed: () => context.read<SyncCubit>().syncNow(),
                    child: Text(l10n.syncNow),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
