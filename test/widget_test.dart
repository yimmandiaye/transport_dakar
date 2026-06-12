import 'package:flutter_test/flutter_test.dart';
import 'package:transport_dakar/main.dart';

void main() {
  testWidgets('Transport Dakar app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TransportDakarApp());
    expect(find.text('Transport Dakar'), findsOneWidget);
    expect(find.text('TER · BRT · Bus'), findsOneWidget);
  });
}
