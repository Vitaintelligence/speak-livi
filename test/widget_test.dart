import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:livi_showcase/main.dart';

void main() {
  testWidgets('pick a friend, save a word, review it', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const LiviShowcase());
    await tester.tap(find.text('Mateo'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('bueno'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save word'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Words'));
    await tester.pumpAndSettle();
    expect(find.text('1 / 3'), findsOneWidget);
  });
}
