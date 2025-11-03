import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'register_height_page.dart';

class RegisterBirthPage extends StatefulWidget {
  final String email;
  final String password;
  final String name;
  final String gender;
  const RegisterBirthPage({required this.email, required this.password, required this.name, required this.gender, super.key});

  @override
  State<RegisterBirthPage> createState() => _RegisterBirthPageState();
}

class _RegisterBirthPageState extends State<RegisterBirthPage> {
  DateTime? picked;

  Future<void> _pickDate() async {
    DateTime initial = DateTime(1994, 1, 1);
    DateTime? d = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(dialogBackgroundColor: const Color(0xFF1E2140), colorScheme: ColorScheme.dark()),
        child: child!,
      ),
    );
    if (d != null) {
      setState(() => picked = d);
      // auto next after short delay for UX
      Future.delayed(const Duration(milliseconds: 300), () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => RegisterHeightPage(
              email: widget.email,
              password: widget.password,
              name: widget.name,
              gender: widget.gender,
              birth: picked!,
            ),
          ),
        );
      });
    }
  }

  String _format(DateTime d) {
    return '${d.day.toString().padLeft(2,'0')} / ${d.month.toString().padLeft(2,'0')} / ${d.year}';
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
              Align(alignment: Alignment.topLeft, child: Text('Terima kasih!', style: GoogleFonts.urbanist(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white))),
              const SizedBox(height: 6),
              Align(alignment: Alignment.topLeft, child: Text('Sekarang, kapan tanggal lahir mu?', style: GoogleFonts.urbanist(fontSize: 12, color: Colors.white70))),
              const SizedBox(height: 60),

              InkWell(
                onTap: _pickDate,
                child: Container(
                  width: 306,
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: const Color(0xFF272E49), borderRadius: BorderRadius.circular(12)),
                  child: Text(
                    picked == null ? '01 / 01 / 1994' : _format(picked!),
                    style: GoogleFonts.urbanist(color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}