import 'package:flutter_test/flutter_test.dart';

import 'package:open_aqua_mobile/main.dart';

void main() {
  testWidgets('App starts with splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const OpenAquaApp());
    expect(find.text('Open Aqua'), findsOneWidget);
  });
}
