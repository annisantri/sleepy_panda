import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';

import 'sleep_page.dart';

class SleepRunningPage extends StatefulWidget {
  final DateTime wakeTime;

  const SleepRunningPage({
    super.key,
    required this.wakeTime,
  });

  @override
  State<SleepRunningPage> createState() => _SleepRunningPageState();
}

class _SleepRunningPageState extends State<SleepRunningPage> {
  late Timer _timer;
  DateTime now = DateTime.now();
  String name = "";

  @override
  void initState() {
    super.initState();
    _loadName();
    _startClock();
  }

  void _loadName() {
    final box = Hive.box('userBox');
    name = box.get('name', defaultValue: '');
  }

  void _startClock() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => now = DateTime.now());
    });
  }

  void _onSwipeUp(DragEndDetails details) {
    if (details.primaryVelocity != null &&
        details.primaryVelocity! < -300) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const SleepPage(),
        ),
      );
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E2140),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onVerticalDragEnd: _onSwipeUp,
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 40),

              Text(
                "Selamat tidur${name.isNotEmpty ? ', $name' : ''}",
                style: GoogleFonts.urbanist(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const Spacer(),

              Text(
                DateFormat("HH:mm").format(now),
                style: GoogleFonts.urbanist(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                "Waktu bangun: ${DateFormat("HH:mm").format(widget.wakeTime)}",
                style: GoogleFonts.urbanist(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 40),

              SizedBox(
                height: 80,
                width: double.infinity,
                child: Stack(
                  alignment: Alignment.center,
                  children: const [
                    CustomPaint(painter: WavePainter(0.25)),
                    CustomPaint(painter: WavePainter(0.45)),
                    CustomPaint(painter: WavePainter(0.7)),
                  ],
                ),
              ),

              const Spacer(),

              Column(
                children: [
                  const Icon(Icons.keyboard_arrow_up,
                      color: Colors.white54),
                  const Icon(Icons.keyboard_arrow_up,
                      color: Colors.white54),
                  const SizedBox(height: 6),
                  Text(
                    "Geser ke atas untuk bangun",
                    style: GoogleFonts.urbanist(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

class WavePainter extends CustomPainter {
  final double opacity;
  const WavePainter(this.opacity);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final path = Path();
    final midY = size.height / 2;
    final waveLength = size.width / 1.2;

    path.moveTo(0, midY);
    for (double x = 0; x <= size.width; x++) {
      path.lineTo(
        x,
        midY + 10 * math.sin((2 * math.pi / waveLength) * x),
      );
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
