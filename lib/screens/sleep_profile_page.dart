import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SleepProfilePage extends StatelessWidget {
  const SleepProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E2140),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                "Profil Tidur Kamu",
                style: GoogleFonts.urbanist(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF272E49),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "🚀  Baik",
                          style: GoogleFonts.urbanist(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "Selamat, kamu memiliki profil tidur yang baik!\n\n"
                              "Kamu dapat tidur dengan nyenyak dan tanpa atau dengan sedikit gangguan. "
                              "Durasi tidur kamu memadai dan berkualitas. "
                              "Profil tidur baik mengindikasikan kesehatan fisik dan mental yang stabil.",
                          style: GoogleFonts.urbanist(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),

                        const SizedBox(height: 20),

                        Text(
                          "Saran untuk kamu,",
                          style: GoogleFonts.urbanist(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),

                        _checkItem("Tetap jaga rutinitas tidur yang konsisten."),
                        _checkItem(
                            "Pastikan lingkungan tidur nyaman, gelap, sejuk, dan tenang."),
                        _checkItem(
                            "Hindari penggunaan smartphone atau komputer di tempat tidur."),
                        _checkItem(
                            "Lakukan aktivitas fisik/olahraga secara teratur."),
                        _checkItem(
                            "Atur pola makan yang tepat, hindari makan besar sebelum tidur."),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00A6A6),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    "Kembali ke Jurnal Tidur",
                    style: GoogleFonts.urbanist(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _checkItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle,
              color: Colors.greenAccent, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.urbanist(
                color: Colors.white70,
                fontSize: 13,
              ),
            ),
          )
        ],
      ),
    );
  }
}