import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:price_calc/main.dart';

void main() {
  test('splitBill math', () {
    expect(splitBill(100, 4, 0), 25);
    expect(splitBill(100, 2, 10), closeTo(55, 1e-9));
    expect(() => splitBill(10, 0, 0), throwsArgumentError);
  });

  testWidgets('UI updates the share', (t) async {
    await t.pumpWidget(const App());
    await t.enterText(find.byKey(const Key('total')), '90');
    await t.pump();
    expect(find.text('نصيب كل شخص: 45.00'), findsOneWidget);
    await t.tap(find.byKey(const Key('plus')));
    await t.pump();
    expect(find.text('نصيب كل شخص: 30.00'), findsOneWidget);
  });
}
