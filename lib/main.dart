import 'package:material_ui/material_ui.dart';

import 'models/season.dart';

void main() {
  runApp(const LumeApp());
}

/// Costruisce il tema Material 3 a partire dal seedColor della stagione.
ThemeData buildLumeTheme(Season season) {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: season.seedColor),
  );
}

class LumeApp extends StatefulWidget {
  const LumeApp({super.key, this.initialSeason});

  final Season? initialSeason;

  @override
  State<LumeApp> createState() => _LumeAppState();
}

class _LumeAppState extends State<LumeApp> {
  late Season _season;

  @override
  void initState() {
    super.initState();
    _season = widget.initialSeason ?? Season.current;
  }

  void _selectSeason(Season season) {
    setState(() {
      _season = season;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lume',
      debugShowCheckedModeBanner: false,
      theme: buildLumeTheme(_season),
      home: _ThemePreviewPage(
        season: _season,
        onSeasonSelected: _selectSeason,
      ),
    );
  }
}

/// Schermata temporanea per verificare il cambio tema Material 3
/// (verrà sostituita da HomeShell nei prossimi commit).
class _ThemePreviewPage extends StatelessWidget {
  const _ThemePreviewPage({
    required this.season,
    required this.onSeasonSelected,
  });

  final Season season;
  final ValueChanged<Season> onSeasonSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lume'),
        backgroundColor: colors.surfaceContainerLow,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.onPrimaryContainer,
                  child: Icon(season.icon, size: 36),
                ),
                const SizedBox(height: 16),
                Text(
                  season.label,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  season.dailyQuote,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    for (final item in Season.values)
                      ChoiceChip(
                        avatar: Icon(item.icon, size: 18),
                        label: Text(item.label),
                        selected: item == season,
                        onSelected: (_) => onSeasonSelected(item),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
