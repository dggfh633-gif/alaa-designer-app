import 'package:flutter_test/flutter_test.dart';
import 'package:alaa_designer_fresh/main.dart';

void main() {
  testWidgets('ALAA DESIGNER app starts in Arabic RTL', (tester) async {
    await tester.pumpWidget(const AlaaDesignerApp());
    expect(find.text('ALAA DESIGNER'), findsOneWidget);
    expect(find.textDirection, findsNothing);
  });
}
