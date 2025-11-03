import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'forgot_password_popup.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  void _showForgotPasswordPopup(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1F223D),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) => const ForgotPasswordPopup(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF20223F),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              Image.asset(
                "images/sleepy_panda.png",
                height: 120,
              ),
              const SizedBox(height: 20),

              const SizedBox(height: 8),
              Text(
                'Masuk menggunakan akun yang\nsudah kamu daftarkan',
                textAlign: TextAlign.center,
                style: GoogleFonts.urbanist(color: Colors.white70),
              ),
              const SizedBox(height: 40),

              // Input Email
              _buildTextField("Email", Icons.email_outlined),
              const SizedBox(height: 20),

              // Input Password
              _buildTextField("Password", Icons.lock_outline, obscure: true),
              const SizedBox(height: 12),

              // Lupa Password
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => _showForgotPasswordPopup(context),
                  child: Text(
                    "Lupa Password?",
                    style: GoogleFonts.urbanist(
                      color: const Color(0xFF00A6A6),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Tombol Masuk
              _buildButton(context, "Masuk", "/home"),
              const SizedBox(height: 25),

              // Teks bawah
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Belum punya akun?",
                    style: GoogleFonts.urbanist(color: Colors.white70),
                  ),
                  const SizedBox(width: 5),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, "/register"),
                    child: Text(
                      "Daftar",
                      style: GoogleFonts.urbanist(
                        color: const Color(0xFF00A6A6),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  // Widget Input
  Widget _buildTextField(String hint, IconData icon, {bool obscure = false}) {
    return Container(
      width: 306,
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF272E49),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        obscureText: obscure,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          icon: Icon(icon, color: Colors.white54),
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white54),
          border: InputBorder.none,
        ),
      ),
    );
  }

  // Widget Tombol
  Widget _buildButton(BuildContext context, String text, String route) {
    return SizedBox(
      width: 306,
      height: 50,
      child: ElevatedButton(
        onPressed: () => Navigator.pushNamed(context, route),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF009090),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.urbanist(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}