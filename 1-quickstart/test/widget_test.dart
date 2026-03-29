import 'package:flutter_test/flutter_test.dart';

import 'package:myiam_flutter_quickstart/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();
  });
}
