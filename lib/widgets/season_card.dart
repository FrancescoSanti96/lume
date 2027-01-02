import 'package:material_ui/material_ui.dart';

import '../models/season.dart';

/// Card riutilizzabile che rappresenta una singola stagione selezionabile
/// nella griglia delle impostazioni.
class SeasonCard extends StatelessWidget {
  const SeasonCard({
    super.key,
    required this.season,
    required this.selected,
    required this.onTap,
  });

  final Season season;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Anteprima cromatica Material 3 della singola stagione.
    final previewColors = ColorScheme.fromSeed(seedColor: season.seedColor);

    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      color: selected
          ? previewColors.primaryContainer
          : theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: selected
              ? previewColors.primary
              : theme.colorScheme.outlineVariant,
          width: selected ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: selected
                        ? previewColors.primary
                        : previewColors.primaryContainer,
                    foregroundColor: selected
                        ? previewColors.onPrimary
                        : previewColors.onPrimaryContainer,
                    child: Icon(season.icon, size: 20),
                  ),
                  if (selected)
                    Icon(
                      Icons.check_circle_rounded,
                      color: previewColors.primary,
                      size: 22,
                    ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    season.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: selected
                          ? previewColors.onPrimaryContainer
                          : theme.colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    selected ? 'Attiva' : 'Tocca per attivare',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: selected
                          ? previewColors.onPrimaryContainer
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
