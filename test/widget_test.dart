import 'package:flutter_test/flutter_test.dart';

import 'package:pavilion/src/app.dart';

void main() {
  testWidgets('Pavillion splash renders', (tester) async {
    await tester.pumpWidget(const PavillionApp());

    expect(find.text('Pavillion'), findsOneWidget);
    expect(find.text('LIVE CROWD RATINGS'), findsOneWidget);
  });
}
