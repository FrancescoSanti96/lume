import 'package:material_ui/material_ui.dart';

/// Le quattro stagioni di Lume, ciascuna con palette Material 3, icona,
/// illustrazione e frasi rilassanti dedicate.
enum Season {
  winter(
    label: 'Inverno',
    icon: Icons.ac_unit_rounded,
    seedColor: Color(0xFF3F6B99),
    assetPath: 'assets/images/winter.png',
    quotes: [
      'Il silenzio dell’inverno lascia spazio ai pensieri chiari.',
      'Un passo alla volta, senza fretta: il ritmo lento va lontano.',
      'Anche nelle giornate fredde, una luce calma basta per concentrarsi.',
    ],
  ),
  spring(
    label: 'Primavera',
    icon: Icons.local_florist_rounded,
    seedColor: Color(0xFF4F8A6B),
    assetPath: 'assets/images/spring.png',
    quotes: [
      'Ogni sessione di studio è un piccolo seme che cresce con calma.',
      'Respira a fondo: la chiarezza arriva quando smetti di forzarla.',
      'Piccoli progressi costanti costruiscono grandi risultati.',
    ],
  ),
  summer(
    label: 'Estate',
    icon: Icons.wb_sunny_rounded,
    seedColor: Color(0xFFC98A2E),
    assetPath: 'assets/images/summer.png',
    quotes: [
      'Dedica energia a una cosa sola: il resto può aspettare.',
      'La luce lunga del pomeriggio premia chi resta presente.',
      'Fai una pausa vera quando serve: la mente lavora meglio riposata.',
    ],
  ),
  autumn(
    label: 'Autunno',
    icon: Icons.eco_rounded,
    seedColor: Color(0xFFA85432),
    assetPath: 'assets/images/autumn.png',
    quotes: [
      'Lascia andare il superfluo e tieni solo ciò che conta davvero.',
      'Un ritmo raccolto e regolare vale più di mille corse.',
      'Raccogli le idee con calma: ogni appunto è un tassello in più.',
    ],
  );

  const Season({
    required this.label,
    required this.icon,
    required this.seedColor,
    required this.assetPath,
    required this.quotes,
  });

  final String label;
  final IconData icon;
  final Color seedColor;
  final String assetPath;
  final List<String> quotes;

  /// Restituisce una frase stabile per l'intera giornata, evitando cambi
  /// casuali ad ogni rebuild dell'interfaccia.
  String quoteForDate(DateTime date) => quotes[date.day % quotes.length];

  /// Frase del giorno calcolata sulla data corrente.
  String get dailyQuote => quoteForDate(DateTime.now());

  /// Stagione corrispondente a [date] (21 mar, 21 giu, 23 set, 21 dic).
  static Season fromDate(DateTime date) {
    final monthDay = date.month * 100 + date.day;
    if (monthDay >= 321 && monthDay < 621) return Season.spring;
    if (monthDay >= 621 && monthDay < 923) return Season.summer;
    if (monthDay >= 923 && monthDay < 1221) return Season.autumn;
    return Season.winter;
  }

  /// Stagione reale della data odierna.
  static Season get current => fromDate(DateTime.now());
}
