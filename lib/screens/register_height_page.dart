import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'register_weight_page.dart';

class RegisterHeightPage extends StatefulWidget {
  final String email;
  final String password;
  final String name;
  final String gender;
  final DateTime birth;

  const RegisterHeightPage({
    super.key,
    required this.email,
    required this.password,
    required this.name,
    required this.gender,
    required this.birth,
  });

  @override
  State<RegisterHeightPage> createState() => _RegisterHeightPageState();
}

class _RegisterHeightPageState extends State<RegisterHeightPage> {
  int selectedHeight = 165;

  Future<void> _goNext() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('height', selectedHeight);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RegisterWeightPage(
          email: widget.email,
          password: widget.password,
          name: widget.name,
          gender: widget.gender,
          birth: widget.birth,
          heightCm: selectedHeight,
        ),
      ),
    );
  }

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
                Text("Selanjutnya,", style: GoogleFonts.urbanist(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(height: 6),
                Text("Berapa tinggi badanmu?", style: GoogleFonts.urbanist(fontSize: 14, color: Colors.white70)),
                const SizedBox(height: 80),

                Container(
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFF272E49),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('$selectedHeight Cm', style: GoogleFonts.urbanist(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                ),
                const SizedBox(height: 24),

                SizedBox(
                  height: 180,
                  child: CupertinoPicker(
                    itemExtent: 42,
                    scrollController: FixedExtentScrollController(initialItem: selectedHeight - 150),
                    onSelectedItemChanged: (i) => setState(() => selectedHeight = i + 150),
                    children: List.generate(101, (i) => Center(child: Text('${i + 150}', style: GoogleFonts.urbanist(color: Colors.white, fontSize: 20)))) ,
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