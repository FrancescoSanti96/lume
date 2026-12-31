import 'package:flutter/foundation.dart';

import '../models/season.dart';

/// Stato condiviso principale dell'app Lume (basato su ChangeNotifier).
/// Gestisce la stagione attiva e le impostazioni di timer e frase del giorno.
class LumeProvider extends ChangeNotifier {
  LumeProvider({Season? initialSeason}) : _manualSeason = initialSeason;

  static const int minFocusMinutes = 15;
  static const int maxFocusMinutes = 60;
  static const int minBreakMinutes = 5;
  static const int maxBreakMinutes = 15;

  Season? _manualSeason;
  int _focusMinutes = 25;
  int _breakMinutes = 5;
  bool _showDailyQuote = true;

  /// Stagione attiva: segue la data reale finché l'utente non la modifica.
  Season get season => _manualSeason ?? Season.current;

  /// Indica se la stagione è stata scelta manualmente dall'utente.
  bool get isSeasonManual => _manualSeason != null;

  int get focusMinutes => _focusMinutes;
  int get breakMinutes => _breakMinutes;
  bool get showDailyQuote => _showDailyQuote;

  void setSeason(Season newSeason) {
    if (_manualSeason == newSeason) return;
    _manualSeason = newSeason;
    notifyListeners();
  }

  /// Riporta la stagione alla modalità automatica basata sulla data odierna.
  void resetSeasonToAuto() {
    if (_manualSeason == null) return;
    _manualSeason = null;
    notifyListeners();
  }

  void setFocusMinutes(int minutes) {
    final clamped = minutes.clamp(minFocusMinutes, maxFocusMinutes);
    if (_focusMinutes == clamped) return;
    _focusMinutes = clamped;
    notifyListeners();
  }

  void setBreakMinutes(int minutes) {
    final clamped = minutes.clamp(minBreakMinutes, maxBreakMinutes);
    if (_breakMinutes == clamped) return;
    _breakMinutes = clamped;
    notifyListeners();
  }

  void setShowDailyQuote(bool value) {
    if (_showDailyQuote == value) return;
    _showDailyQuote = value;
    notifyListeners();
  }
}
