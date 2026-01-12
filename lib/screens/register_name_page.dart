import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'register_gender_page.dart';

class RegisterNamePage extends StatefulWidget {
  final String email;
  final String password;

  const RegisterNamePage({
    super.key,
    required this.email,
    required this.password,
  });

  @override
  State<RegisterNamePage> createState() => _RegisterNamePageState();
}

class _RegisterNamePageState extends State<RegisterNamePage> {
  final TextEditingController nameController = TextEditingController();

  Future<void> _next() async {
    if (nameController.text.trim().isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('email', widget.email);
    await prefs.setString('password', widget.password);
    await prefs.setString('name', nameController.text.trim());

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RegisterGenderPage(
          email: widget.email,
          password: widget.password,
          name: nameController.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _next,
      child: Scaffold(
        backgroundColor: const Color(0xFF1E2140),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),

                Text(
                  'Selamat datang di Sleepy Panda!',
                  style: GoogleFonts.urbanist(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  'Kita kenalan dulu yuk! Siapa nama kamu?',
                  style: GoogleFonts.urbanist(
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 40),

                Container(
                  width: 306,
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF272E49),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    controller: nameController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Nama lengkap',
                      hintStyle: GoogleFonts.urbanist(color: Colors.white54),
                    ),
                    onSubmitted: (_) => _next(), // enter keyboard
                  ),
                ),

                const Spacer(),
                const SizedBox(height: 28),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
