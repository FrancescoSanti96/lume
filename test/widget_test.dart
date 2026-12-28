import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lume/main.dart';
import 'package:lume/models/season.dart';

void main() {
  testWidgets('LumeApp loads initial season and switches Material 3 theme', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const LumeApp(initialSeason: Season.winter));

    expect(find.text('Lume'), findsOneWidget);
    expect(find.text(Season.winter.dailyQuote), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, Season.autumn.label));
    await tester.pumpAndSettle();

    expect(find.text(Season.autumn.dailyQuote), findsOneWidget);
  });
}
