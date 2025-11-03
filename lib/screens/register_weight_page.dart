import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_page.dart';

class RegisterWeightPage extends StatefulWidget {
  final String email;
  final String password;
  final String name;
  final String gender;
  final DateTime birth;
  final int heightCm;
  const RegisterWeightPage({required this.email, required this.password, required this.name, required this.gender, required this.birth, required this.heightCm, super.key});

  @override
  State<RegisterWeightPage> createState() => _RegisterWeightPageState();
}

class _RegisterWeightPageState extends State<RegisterWeightPage> {
  final TextEditingController weightController = TextEditingController(text: '60');

  void _finish() {
    // For now we simply navigate to Home and optionally pass user data.
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => HomePage(
          // if your HomePage accepts args, you can pass them; otherwise leave empty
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
              Align(alignment: Alignment.topLeft, child: Text('Terakhir,', style: GoogleFonts.urbanist(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white))),
              const SizedBox(height: 6),
              Align(alignment: Alignment.topLeft, child: Text('Berapa berat badan mu?', style: GoogleFonts.urbanist(fontSize: 12, color: Colors.white70))),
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
                        controller: weightController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                        decoration: const InputDecoration(border: InputBorder.none),
                        onSubmitted: (_) => _finish(),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text('Kg', style: GoogleFonts.urbanist(color: Colors.white70)),
                  ],
                ),
              ),

              const Spacer(),

              SizedBox(
                width: 306,
                height: 50,
                child: ElevatedButton(
                  onPressed: _finish,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF009090),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text('Selesai', style: GoogleFonts.urbanist(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}