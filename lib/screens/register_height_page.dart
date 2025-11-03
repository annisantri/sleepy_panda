import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'register_weight_page.dart';

class RegisterHeightPage extends StatefulWidget {
  final String email;
  final String password;
  final String name;
  final String gender;
  final DateTime birth;
  const RegisterHeightPage({required this.email, required this.password, required this.name, required this.gender, required this.birth, super.key});

  @override
  State<RegisterHeightPage> createState() => _RegisterHeightPageState();
}

class _RegisterHeightPageState extends State<RegisterHeightPage> {
  final TextEditingController heightController = TextEditingController(text: '165');

  void _next() {
    if (heightController.text.trim().isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => RegisterWeightPage(
            email: widget.email,
            password: widget.password,
            name: widget.name,
            gender: widget.gender,
            birth: widget.birth,
            heightCm: int.tryParse(heightController.text) ?? 165,
          ),
        ),
      );
    }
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
              Align(alignment: Alignment.topLeft, child: Text('Selanjutnya,', style: GoogleFonts.urbanist(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white))),
              const SizedBox(height: 6),
              Align(alignment: Alignment.topLeft, child: Text('Berapa tinggi badan mu?', style: GoogleFonts.urbanist(fontSize: 12, color: Colors.white70))),
              const SizedBox(height: 60),

              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 70,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: const Color(0xFF272E49), borderRadius: BorderRadius.circular(8)),
                      child: TextField(
                        controller: heightController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                        decoration: const InputDecoration(border: InputBorder.none),
                        onSubmitted: (_) => _next(),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text('Cm', style: GoogleFonts.urbanist(color: Colors.white70)),
                  ],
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