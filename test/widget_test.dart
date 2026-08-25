import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:butce_yonet/app.dart';

void main() {
  testWidgets('App boots to the login screen when logged out', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: ButceYonetApp()));
    await tester.pumpAndSettle();

    expect(find.text('Bütçe Yönet'), findsWidgets);
  });
}
