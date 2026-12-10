import 'package:flutter_test/flutter_test.dart';

import 'package:kanso/main.dart';
import 'package:kanso/state/kanso_controller.dart';
import 'package:kanso/theme/kanso_theme.dart';

void main() {
  testWidgets('Kanso renders Today, Focus, and Rhythm tabs cleanly', (
    WidgetTester tester,
  ) async {
    final controller = KansoController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(KansoApp(controller: controller));
    await tester.pumpAndSettle();

    // Today screen shows Essential Three and Daily Cadence
    expect(find.text('ESSENTIAL THREE'), findsOneWidget);
    expect(find.text('DAILY RITUALS'), findsOneWidget);
    expect(find.text('2 of 6 complete'), findsOneWidget);

    // Toggle an uncompleted intention
    await tester.tap(find.text('Twenty minutes of unhurried reading'));
    await tester.pumpAndSettle();
    expect(find.text('3 of 6 complete'), findsOneWidget);

    // Switch to Focus tab
    await tester.tap(find.text('Focus'));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('25:00'), findsOneWidget);
    await tester.tap(find.text('15m'));
    await tester.pump();
    expect(find.text('15:00'), findsOneWidget);

    // Switch to Rhythm tab and toggle theme
    await tester.tap(find.text('Rhythm'));
    await tester.pumpAndSettle();
    expect(find.text('Quiet Progress'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Warm Paper'), 200);
    await tester.pumpAndSettle();
    expect(find.text('Warm Paper'), findsOneWidget);

    await tester.tap(find.text('Warm Paper'));
    await tester.pumpAndSettle();
    expect(controller.isDarkMode, isTrue);
    expect(find.text('Deep Charcoal'), findsOneWidget);
  });

  test('KansoController enforces max 3 intentions', () {
    final controller = KansoController();
    addTearDown(controller.dispose);

    expect(controller.intentions.length, 3);
    final added = controller.addIntention('Extra item', RitualTone.sage);
    expect(added, isFalse);
    expect(controller.intentions.length, 3);
  });
}
