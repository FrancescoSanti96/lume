import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/season.dart';
import '../providers/lume_provider.dart';
import '../widgets/season_card.dart';

/// Schermata Stagioni: permette di scegliere la stagione/tema (o ripristinare
/// quella automatica dalla data), regolare le durate di Focus e Pausa e
/// attivare o nascondere la frase del giorno.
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
              const SizedBox(height: 28),
              Text(
                'Timer e atmosfera',
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              Card(
                elevation: 0,
                color: colors.surfaceContainerLow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: colors.outlineVariant),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _DurationSlider(
                        icon: Icons.timer_outlined,
                        title: 'Durata Focus',
                        value: lume.focusMinutes,
                        min: LumeProvider.minFocusMinutes,
                        max: LumeProvider.maxFocusMinutes,
                        divisions: 9, // 15..60 a passi di 5 min
                        onChanged: (minutes) {
                          context.read<LumeProvider>().setFocusMinutes(minutes);
                        },
                      ),
                      const Divider(height: 24),
                      _DurationSlider(
                        icon: Icons.coffee_outlined,
                        title: 'Durata Pausa',
                        value: lume.breakMinutes,
                        min: LumeProvider.minBreakMinutes,
                        max: LumeProvider.maxBreakMinutes,
                        divisions: 10, // 5..15 a passi di 1 min
                        onChanged: (minutes) {
                          context.read<LumeProvider>().setBreakMinutes(minutes);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                elevation: 0,
                clipBehavior: Clip.antiAlias,
                color: colors.surfaceContainerLow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: colors.outlineVariant),
                ),
                child: SwitchListTile(
                  secondary: const Icon(Icons.format_quote_rounded),
                  title: const Text('Frase del giorno'),
                  subtitle: const Text(
                    'Mostra una frase rilassante nella schermata Focus',
                  ),
                  value: lume.showDailyQuote,
                  onChanged: (value) {
                    context.read<LumeProvider>().setShowDailyQuote(value);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DurationSlider extends StatelessWidget {
  const _DurationSlider({
    required this.icon,
    required this.title,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final int value;
  final int min;
  final int max;
  final int divisions;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: colors.onSurfaceVariant),
            const SizedBox(width: 10),
            Expanded(
              child: Text(title, style: theme.textTheme.titleMedium),
            ),
            Text(
              '$value min',
              style: theme.textTheme.titleMedium?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        Slider(
          value: value.toDouble(),
          min: min.toDouble(),
          max: max.toDouble(),
          divisions: divisions,
          label: '$value min',
          onChanged: (rawValue) => onChanged(rawValue.round()),
        ),
      ],
    );
  }
}
