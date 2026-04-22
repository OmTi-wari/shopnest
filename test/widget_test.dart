import 'package:flutter_test/flutter_test.dart';

import 'package:shopnest/main.dart';

void main() {
  testWidgets('ShopNest home screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const ShopNestApp());

    expect(find.text('ShopNest'), findsOneWidget);
    expect(find.textContaining('Elevate Your Style'), findsOneWidget);
    expect(find.text('Start Shopping'), findsOneWidget);
  });
}
