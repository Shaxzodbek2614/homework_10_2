import 'dart:async';
import 'package:flutter/material.dart';

import 'format_hms.dart';

void main() => runApp(const TimerApp());

class TimerApp extends StatelessWidget {
  const TimerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TimerPage(),
    );
  }
}

class TimerPage extends StatefulWidget {
  /// Testlarda tezroq ishlashi uchun o‘zgartirish mumkin.
  final Duration tickPeriod;

  const TimerPage({super.key, this.tickPeriod = const Duration(seconds: 1)});

  @override
  State<TimerPage> createState() => _TimerPageState();
}

class _TimerPageState extends State<TimerPage> {
  int _elapsed = 0;
  bool _running = false;
  Timer? _timer;

  void _toggle() {
    if (_running) {
      _timer?.cancel();
      setState(() => _running = false);
    } else {
      _timer = Timer.periodic(widget.tickPeriod, (_) {
        setState(() => _elapsed++);
      });
      setState(() => _running = true);
    }
  }


  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFF2F2E5E); // chuqur ko‘k
    const accent = Color(0xFFFF4D6D); // pushti-qizil

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        centerTitle: true,
        title: const Text('Timer', style: TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Doira
            Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: accent, width: 4),
              ),
              alignment: Alignment.center,
              child: Text(
                formatHMS(_elapsed),
                key: const Key('time-text'),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 48),
            // START / STOP
            ElevatedButton(
              key: const Key('start-btn'),
              onPressed: _toggle,
              style: ElevatedButton.styleFrom(
                backgroundColor: accent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                shape: const StadiumBorder(),
                elevation: 2,
              ),
              child: Text(_running ? 'STOP' : 'START'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
