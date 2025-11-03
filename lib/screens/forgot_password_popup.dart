import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgotPasswordPopup extends StatelessWidget {
  const ForgotPasswordPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 24,
        right: 24,
        top: 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Garis kecil di atas popup
          Container(
            height: 5,
            width: 60,
            decoration: BoxDecoration(
              color: const Color(0xFF009090),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 30),

          // Judul
          Text(
            "Lupa password?",
            style: GoogleFonts.urbanist(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          // Deskripsi
          Text(
            "Instruksi untuk melakukan reset password akan dikirim melalui email yang kamu gunakan untuk mendaftar.",
            textAlign: TextAlign.center,
            style: GoogleFonts.urbanist(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 30),

          // Input email
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xFF272E49),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextField(
              style: const TextStyle(color: Colors.white, height: 1.2),
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.only(top: 14),
                hintText: "Email",
                hintStyle: TextStyle(color: Colors.white54),
                prefixIcon: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Icon(Icons.email_outlined, color: Colors.white54, size: 22),
                ),
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 25),

          // Tombol reset password
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // tutup popup
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Instruksi reset password telah dikirim melalui email'),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF009090),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "Reset Password",
                style: GoogleFonts.urbanist(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 25),
        ],
      ),
    );
  }
}
