import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

import 'sleep_profile_page.dart';
import 'sleep_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  String sleepTime = "--:--";
  String sleepDurationText = "0 jam 0 menit";
  String todayDate = "";

  @override
  void initState() {
    super.initState();
    _loadSleepData();
    _loadTodayDate();
  }

  void _loadTodayDate() {
    final now = DateTime.now();
    todayDate = DateFormat('dd MMMM yyyy', 'id_ID').format(now);
  }

  void _loadSleepData() {
    final sleepBox = Hive.box('sleepBox');

    final String? startIso = sleepBox.get('sleep_start');
    final int? durationMinutes = sleepBox.get('sleep_duration');

    if (startIso != null && durationMinutes != null) {
      final startTime = DateTime.parse(startIso);

      final hours = durationMinutes ~/ 60;
      final minutes = durationMinutes % 60;

      setState(() {
        sleepTime = DateFormat('HH:mm').format(startTime);
        sleepDurationText = "$hours jam $minutes menit";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E2140),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  "Jurnal Tidur",
                  style: GoogleFonts.urbanist(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _tab("Daily", true),
                  _tab("Week", false),
                  _tab("Month", false),
                ],
              ),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF272E49),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Untuk hasil analisa yang lebih baik, akurat, dan bermanfaat. "
                          "Profil tidur hanya bisa diakses setelah kamu melakukan pelacakan tidur paling tidak 30 hari.",
                      style: GoogleFonts.urbanist(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SleepProfilePage(),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF00A6A6),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "Lihat profil tidur",
                            style: GoogleFonts.urbanist(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF272E49),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      todayDate,
                      style: GoogleFonts.urbanist(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _infoItem("⏱️", "Durasi tidur", sleepDurationText),
                        _infoItem("🌙", "Waktu tidur", sleepTime),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        backgroundColor: const Color(0xFF272E49),
        selectedItemColor: const Color(0xFFFFC94A),
        unselectedItemColor: Colors.white54,
        selectedLabelStyle: GoogleFonts.urbanist(fontSize: 11),
        unselectedLabelStyle: GoogleFonts.urbanist(fontSize: 11),
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == currentIndex) return;

          if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const SleepPage()),
            );
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const ProfilePage()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_rounded),
            label: "Jurnal Tidur",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.nightlight_round),
            label: "Sleep",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }

  Widget _tab(String text, bool active) {
    return Text(
      text,
      style: GoogleFonts.urbanist(
        color: active ? Colors.white : Colors.white38,
        fontWeight: active ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }

  Widget _infoItem(String icon, String title, String value) {
    return Row(
      children: [
        Text(icon),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.urbanist(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
            Text(
              value,
              style: GoogleFonts.urbanist(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        )
      ],
    );
  }
}
