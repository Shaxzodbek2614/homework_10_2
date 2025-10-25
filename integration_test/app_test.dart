import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homework_10_2/main.dart';
import 'package:integration_test/integration_test.dart';

Future<void> waitForText(
    WidgetTester tester,
    String text, {
      Duration timeout = const Duration(seconds: 5),
      Duration pollInterval = const Duration(milliseconds: 50),
    }) async {
  final sw = Stopwatch()..start();
  while (sw.elapsed < timeout) {
    await tester.pump(); // UI-ni yangilash
    if (find.text(text).evaluate().isNotEmpty) return;
    await Future.delayed(pollInterval); // real vaqtni kutish
  }
  fail('Timed out waiting for "$text"');
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('3 ta tick sodir bo‘ladi va so‘ng STOP qilinadi', (tester) async {
    // Testni ishonchli qilish uchun 150ms period
    await tester.pumpWidget(const MaterialApp(
      home: TimerPage(tickPeriod: Duration(milliseconds: 150)),
    ));

    // START
    await tester.tap(find.byKey(const Key('start-btn')));
    await tester.pump();

    // '00 : 00 : 03' chiqishini kutamiz (poll)
    await waitForText(tester, '00 : 00 : 03');

    // STOP
    await tester.tap(find.byKey(const Key('start-btn')));
    await tester.pump();

    // To‘xtagani tekshiramiz — biroz vaqt o‘tadi, lekin qiymat o‘zgarmasligi kerak
    await Future.delayed(const Duration(milliseconds: 400));
    await tester.pump();
    expect(find.text('00 : 00 : 03'), findsOneWidget);
  });
}
