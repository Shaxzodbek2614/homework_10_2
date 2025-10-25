import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homework_10_2/main.dart';

void main() {
  testWidgets('START bosilganda vaqt oshadi, STOP bosilganda to‘xtaydi',
          (tester) async {
        await tester.pumpWidget(const MaterialApp(
          home: TimerPage(tickPeriod: Duration(milliseconds: 100)),
        ));

        expect(find.byKey(const Key('time-text')), findsOneWidget);
        expect(find.text('00 : 00 : 00'), findsOneWidget);

        // START
        await tester.tap(find.byKey(const Key('start-btn')));
        await tester.pump(); // frame

        // ~3 tick kutiladi
        await tester.pump(const Duration(milliseconds: 350));
        expect(find.text('00 : 00 : 03'), findsOneWidget);
        expect(find.text('STOP'), findsOneWidget);

        // STOP
        await tester.tap(find.byKey(const Key('start-btn')));
        await tester.pump();

        // To‘xtagani tekshiriladi (yana 300ms o‘tsa ham o‘zgarmasin)
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.text('00 : 00 : 03'), findsOneWidget);
        expect(find.text('START'), findsOneWidget);
      });
}
