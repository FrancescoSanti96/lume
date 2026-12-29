import 'package:flutter_test/flutter_test.dart';

import 'package:lume/main.dart';

void main() {
  testWidgets('LumeApp builds without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const LumeApp());

    expect(find.text('Lume'), findsOneWidget);
  });
}
