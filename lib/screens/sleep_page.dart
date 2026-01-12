import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:hive/hive.dart';
import 'sleep_running_page.dart';
import 'home_page.dart';

class SleepPage extends StatefulWidget {
  const SleepPage({super.key});

  @override
  State<SleepPage> createState() => _SleepPageState();
}

class _SleepPageState extends State<SleepPage> {
  int hour = 7;
  int minute = 30;

  String get wakeTime =>
      "${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}";

  Duration get sleepDuration {
    final now = DateTime.now();
    final wake = _wakeDateTime(now);
    return wake.difference(now);
  }

  DateTime _wakeDateTime(DateTime now) {
    final todayWake = DateTime(
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );

    return todayWake.isBefore(now)
        ? todayWake.add(const Duration(days: 1))
        : todayWake;
  }

  Future<void> _sleepNow() async {
    final box = Hive.box('sleepBox');
    final now = DateTime.now();
    final wake = _wakeDateTime(now);

    await box.put('sleep_start', now.toIso8601String());
    await box.put('sleep_alarm', wake.toIso8601String());
    await box.put('sleep_duration', wake.difference(now).inMinutes);

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => SleepRunningPage(
          wakeTime: wake,
        ),
      ),
    );
  }

  Future<void> _skip() async {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E2140),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const SizedBox(height: 40),

              Text(
                "Pilih waktu bangun tidur mu",
                style: GoogleFonts.urbanist(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 50),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _wheel(24, (v) => setState(() => hour = v)),
                  const SizedBox(width: 12),
                  Text(":", style: GoogleFonts.urbanist(fontSize: 28, color: Colors.white)),
                  const SizedBox(width: 12),
                  _wheel(60, (v) => setState(() => minute = v)),
                ],
              ),

              const SizedBox(height: 30),

              Text(
                "Waktu tidur ideal yang cukup adalah\nselama ${sleepDuration.inHours} jam",
                textAlign: TextAlign.center,
                style: GoogleFonts.urbanist(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),

              const Spacer(),

              _button("Tidur sekarang", _sleepNow),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: _skip,
                child: Text(
                  "Nanti saja",
                  style: GoogleFonts.urbanist(color: Colors.white70, fontSize: 13),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _wheel(int max, Function(int) onChanged) {
    return SizedBox(
      height: 160,
      width: 70,
      child: ListWheelScrollView.useDelegate(
        itemExtent: 50,
        physics: const FixedExtentScrollPhysics(),
        onSelectedItemChanged: onChanged,
        childDelegate: ListWheelChildBuilderDelegate(
          childCount: max,
          builder: (_, index) {
            return Center(
              child: Text(
                index.toString().padLeft(2, '0'),
                style: GoogleFonts.urbanist(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _button(String text, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF00A6A6),
            borderRadius: BorderRadius.circular(30),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: GoogleFonts.urbanist(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
