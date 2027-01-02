import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/season.dart';
import '../providers/lume_provider.dart';
import '../widgets/season_card.dart';

/// Schermata Stagioni: permette di scegliere manualmente la stagione/tema
/// (o ripristinare quella automatica dalla data) e, dal prossimo commit,
/// configurare timer e frase del giorno.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final lume = context.watch<LumeProvider>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Stagione e tema',
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          lume.isSeasonManual
                              ? 'Selezione manuale (${lume.season.label})'
                              : 'Automatica dalla data di oggi (${lume.season.label})',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (lume.isSeasonManual)
                    TextButton.icon(
                      onPressed: () {
                        context.read<LumeProvider>().resetSeasonToAuto();
                      },
                      icon: const Icon(Icons.auto_awesome_outlined, size: 18),
                      label: const Text('Auto'),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.2,
                children: [
                  for (final season in Season.values)
                    SeasonCard(
                      season: season,
                      selected: season == lume.season,
                      onTap: () {
                        context.read<LumeProvider>().setSeason(season);
                      },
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
