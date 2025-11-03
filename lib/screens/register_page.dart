import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'register_name_page.dart';
import 'login_page.dart';
import 'forgot_password_popup.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // 🔹 Fungsi untuk menampilkan popup lupa password
  void _showForgotPasswordPopup() {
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

              // 🐼 Logo
              Image.asset(
                "images/sleepy_panda.png",
                height: 120,
              ),
              const SizedBox(height: 20),

              const SizedBox(height: 8),
              Text(
                'Daftar menggunakan email yang valid\nuntuk melanjutkan',
                textAlign: TextAlign.center,
                style: GoogleFonts.urbanist(color: Colors.white70),
              ),
              const SizedBox(height: 40),

              // Input Email
              _buildTextField("Email", Icons.email_outlined,
                  controller: _emailController),
              const SizedBox(height: 20),

              // Input Password
              _buildTextField("Password", Icons.lock_outline,
                  controller: _passwordController, obscure: true),
              const SizedBox(height: 12),

              // 🔹 Lupa Password (klik bisa munculkan popup)
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: _showForgotPasswordPopup,
                  child: Text(
                    "Lupa password?",
                    style: GoogleFonts.urbanist(
                      color: const Color(0xFF00A6A6),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Tombol Daftar
              _buildButton(context, "Daftar", () {
                String email = _emailController.text.trim();
                String password = _passwordController.text.trim();

                if (email.isNotEmpty && password.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          RegisterNamePage(email: email, password: password),
                    ),
                  );
                }
              }),
              const SizedBox(height: 25),

              // Sudah punya akun
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Sudah punya akun?",
                    style: GoogleFonts.urbanist(color: Colors.white70),
                  ),
                  const SizedBox(width: 5),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginPage()),
                      );
                    },
                    child: Text(
                      "Masuk sekarang",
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
  Widget _buildTextField(String hint, IconData icon,
      {bool obscure = false, TextEditingController? controller}) {
    return Container(
      width: 306,
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF272E49),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        controller: controller,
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
  Widget _buildButton(BuildContext context, String text, VoidCallback onPressed) {
    return SizedBox(
      width: 306,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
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
