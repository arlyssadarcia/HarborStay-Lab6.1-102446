import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/main.dart';

void main() {
  testWidgets('App starts on Login', (WidgetTester tester) async {
    await tester.pumpWidget(const HarborStayApp());
    expect(find.text('Harbor Stay'), findsOneWidget);
  });
}
