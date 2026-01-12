import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'register_height_page.dart';

class RegisterBirthPage extends StatefulWidget {
  final String email;
  final String password;
  final String name;
  final String gender;

  const RegisterBirthPage({
    super.key,
    required this.email,
    required this.password,
    required this.name,
    required this.gender,
  });

  @override
  State<RegisterBirthPage> createState() => _RegisterBirthPageState();
}

class _RegisterBirthPageState extends State<RegisterBirthPage> {
  DateTime selectedDate = DateTime(1997, 2, 14);

  void _goNext() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RegisterHeightPage(
          email: widget.email,
          password: widget.password,
          name: widget.name,
          gender: widget.gender,
          birth: selectedDate,
        ),
      ),
    );
  }

  String _format(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')} / ${d.month.toString().padLeft(2, '0')} / ${d.year}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E2140),
      body: SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _goNext,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),

                Text(
                  "Terima kasih!",
                  style: GoogleFonts.urbanist(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "Sekarang, kapan tanggal lahirmu?",
                  style: GoogleFonts.urbanist(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 80),

                Container(
                  width: double.infinity,
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFF272E49),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _format(selectedDate),
                    style: GoogleFonts.urbanist(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  height: 180,
                  child: CupertinoTheme(
                    data: const CupertinoThemeData(
                      brightness: Brightness.dark,
                      textTheme: CupertinoTextThemeData(
                        dateTimePickerTextStyle: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    child: CupertinoDatePicker(
                      mode: CupertinoDatePickerMode.date,
                      initialDateTime: selectedDate,
                      minimumDate: DateTime(1950, 1, 1),
                      maximumDate: DateTime.now(),
                      onDateTimeChanged: (date) {
                        setState(() => selectedDate = date);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}