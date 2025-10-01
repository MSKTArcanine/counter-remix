import 'package:counter_remix/counter_remix.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CounterRemixApp());

    // Verify that our counter starts at 0.
    expect(find.text('0 + 2 ='), findsOneWidget);
    expect(find.text('0'), findsOne);
    expect(find.text('2'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.text('+2'));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('2'), findsOne);
    expect(find.text('2 + 2 ='), findsOne);
  });
}
