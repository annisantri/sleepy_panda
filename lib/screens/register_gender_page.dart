import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'register_birth_page.dart';

class RegisterGenderPage extends StatefulWidget {
  final String email;
  final String password;
  final String name;
  const RegisterGenderPage({required this.email, required this.password, required this.name, super.key});

  @override
  State<RegisterGenderPage> createState() => _RegisterGenderPageState();
}

class _RegisterGenderPageState extends State<RegisterGenderPage> {
  String selected = 'Wanita';

  void _next() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RegisterBirthPage(
          email: widget.email,
          password: widget.password,
          name: widget.name,
          gender: selected,
        ),
      ),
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
              Align(
                alignment: Alignment.topLeft,
                child: Text('Hi${widget.name.split(' ').first}!', style: GoogleFonts.urbanist(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
              ),
              const SizedBox(height: 6),
              Align(
                alignment: Alignment.topLeft,
                child: Text('Pilih gender kamu, agar kami bisa mengenal kamu lebih baik.', style: GoogleFonts.urbanist(fontSize: 12, color: Colors.white70)),
              ),
              const SizedBox(height: 40),

              // option 1
              GestureDetector(
                onTap: () {
                  setState(() => selected = 'Wanita');
                  _next();
                },
                child: Container(
                  width: 306,
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: selected == 'Wanita' ? const Color(0xFF1E4E48) : const Color(0xFF272E49),
                    borderRadius: BorderRadius.circular(12),
                    border: selected == 'Wanita' ? Border.all(color: const Color(0xFF00C6B9), width: 2) : null,
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.female, color: Colors.white70),
                      const SizedBox(width: 12),
                      Text('Wanita', style: GoogleFonts.urbanist(color: Colors.white)),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              GestureDetector(
                onTap: () {
                  setState(() => selected = 'Pria');
                  _next();
                },
                child: Container(
                  width: 306,
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: selected == 'Pria' ? const Color(0xFF1E4E48) : const Color(0xFF272E49),
                    borderRadius: BorderRadius.circular(12),
                    border: selected == 'Pria' ? Border.all(color: const Color(0xFF00C6B9), width: 2) : null,
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.male, color: Colors.white70),
                      const SizedBox(width: 12),
                      Text('Pria', style: GoogleFonts.urbanist(color: Colors.white)),
                    ],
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