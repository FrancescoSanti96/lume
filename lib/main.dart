import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'models/season.dart';
import 'pages/home_shell.dart';
import 'providers/lume_provider.dart';

void main() {
  runApp(const LumeApp());
}

/// Costruisce il tema Material 3 a partire dal seedColor della stagione.
ThemeData buildLumeTheme(Season season) {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: season.seedColor),
  );
}

class LumeApp extends StatelessWidget {
  const LumeApp({super.key, this.initialSeason});

  final Season? initialSeason;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LumeProvider(initialSeason: initialSeason),
      child: Consumer<LumeProvider>(
        builder: (context, lume, _) {
          return MaterialApp(
            title: 'Lume',
            debugShowCheckedModeBanner: false,
            theme: buildLumeTheme(lume.season),
            home: const HomeShell(),
          );
        },
      ),
    );
  }
}
