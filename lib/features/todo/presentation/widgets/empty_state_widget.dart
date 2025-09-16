import 'package:flutter/material.dart';
import '../../../../generated/l10n/app_localizations.dart';

/// A widget to display when a list of tasks is empty.
class EmptyStateWidget extends StatelessWidget {
  /// Creates an [EmptyStateWidget].
  const EmptyStateWidget({
    required this.hasFilters,
    super.key,
    this.onClearFilters,
  });

  /// Whether the empty state is due to active filters.
  final bool hasFilters;

  /// A callback to clear the active filters.
  final VoidCallback? onClearFilters;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: colorScheme.primary..withAlpha((0.1 * 255).round()),
                shape: BoxShape.circle,
              ),
              child: Icon(
                hasFilters ? Icons.filter_list_off : Icons.task_alt,
                size: 60,
                color: colorScheme.primary..withAlpha((0.6 * 255).round()),
              ),
            ),

            const SizedBox(height: 24),

            // Título
            Text(
              hasFilters ? l10n.noTasksFound : l10n.noTasksYet,
              style: theme.textTheme.headlineSmall?.copyWith(
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 12),

            // Descrição
            Text(
              hasFilters
                  ? l10n.noTasksFoundDescription
                  : l10n.noTasksYetDescription,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 32),

            // Botão de ação
            if (hasFilters && onClearFilters != null)
              ElevatedButton.icon(
                onPressed: onClearFilters,
                icon: const Icon(Icons.clear_all),
                label: Text(l10n.clearFilters),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
              )
            else
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colorScheme.primary..withAlpha((0.1 * 255).round()),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: colorScheme.primary..withAlpha((0.2 * 255).round()),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.lightbulb_outline,
                      color: colorScheme.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      l10n.tip,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w500,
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
}
