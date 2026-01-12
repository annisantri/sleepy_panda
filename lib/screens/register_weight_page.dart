import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive/hive.dart';
import 'home_page.dart';

class RegisterWeightPage extends StatefulWidget {
  final String email;
  final String password;
  final String name;
  final String gender;
  final DateTime birth;
  final int heightCm;

  const RegisterWeightPage({
    super.key,
    required this.email,
    required this.password,
    required this.name,
    required this.gender,
    required this.birth,
    required this.heightCm,
  });

  @override
  State<RegisterWeightPage> createState() => _RegisterWeightPageState();
}

class _RegisterWeightPageState extends State<RegisterWeightPage> {
  int selectedWeight = 60;
  bool _isSubmitting = false;

  Future<void> _finish() async {
    if (_isSubmitting) return;
    _isSubmitting = true;

    final box = Hive.box('userBox');

    await box.put('email', widget.email);
    await box.put('password', widget.password);
    await box.put('name', widget.name);
    await box.put('gender', widget.gender);
    await box.put('birth', widget.birth.toIso8601String());
    await box.put('height', widget.heightCm);
    await box.put('weight', selectedWeight);
    await box.put('isLogin', true);

    if (!mounted) return;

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
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _finish, // 👈 TAP DI LUAR PICKER
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),

                Text(
                  "Terakhir,",
                  style: GoogleFonts.urbanist(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "Berapa berat badanmu?",
                  style: GoogleFonts.urbanist(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 80),

                Container(
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFF272E49),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '$selectedWeight Kg',
                    style: GoogleFonts.urbanist(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                GestureDetector(
                  onTap: () {},
                  behavior: HitTestBehavior.opaque,
                  child: SizedBox(
                    height: 180,
                    child: CupertinoPicker(
                      itemExtent: 42,
                      scrollController: FixedExtentScrollController(
                        initialItem: selectedWeight - 1,
                      ),
                      onSelectedItemChanged: (i) {
                        setState(() {
                          selectedWeight = i + 1;
                        });
                      },
                      children: List.generate(
                        300,
                            (i) => Center(
                          child: Text(
                            '${i + 1}',
                            style: GoogleFonts.urbanist(
                              color: Colors.white,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ),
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
