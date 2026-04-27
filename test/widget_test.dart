import 'package:flutter_test/flutter_test.dart';
import 'package:haai/main.dart';

void main() {
  testWidgets('Splash screen shows app name', (WidgetTester tester) async {
    await tester.pumpWidget(const HaaiApp());
    expect(find.text('HAAI'), findsOneWidget);
  });
}
