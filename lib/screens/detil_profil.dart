import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'home_page.dart';
import 'sleep_page.dart';
import 'profile_page.dart';

class DetilProfilPage extends StatefulWidget {
  const DetilProfilPage({super.key});

  @override
  State<DetilProfilPage> createState() => _DetilProfilPageState();
}

class _DetilProfilPageState extends State<DetilProfilPage> {
  final emailC = TextEditingController();
  final passwordC = TextEditingController();
  final nameC = TextEditingController();

  bool _obscurePassword = true;

  String gender = "Wanita";
  DateTime? birthDate;
  int height = 160;
  int weight = 50;

  int currentIndex = 2;

  final userBox = Hive.box('userBox');

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    setState(() {
      emailC.text = userBox.get('user_email', defaultValue: '');
      passwordC.text = userBox.get('user_password', defaultValue: '');
      nameC.text = userBox.get('name', defaultValue: '');
      gender = userBox.get('gender', defaultValue: 'Wanita');
      height = userBox.get('height', defaultValue: 160);
      weight = userBox.get('weight', defaultValue: 50);

      final birth = userBox.get('birth');
      if (birth != null && birth.toString().isNotEmpty) {
        birthDate = DateTime.parse(birth);
      }
    });
  }

  Future<void> _pickBirth() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: birthDate ?? DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(data: ThemeData.dark(), child: child!);
      },
    );

    if (picked != null) {
      setState(() => birthDate = picked);
    }
  }

  void _pickNumber({
    required String title,
    required int start,
    required int end,
    required int value,
    required Function(int) onSave,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF272E49),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        int temp = value;
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: GoogleFonts.urbanist(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 150,
                child: ListWheelScrollView.useDelegate(
                  itemExtent: 40,
                  physics: const FixedExtentScrollPhysics(),
                  onSelectedItemChanged: (i) => temp = start + i,
                  childDelegate: ListWheelChildBuilderDelegate(
                    builder: (_, i) => Center(
                      child: Text(
                        "${start + i}",
                        style: GoogleFonts.urbanist(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    childCount: end - start + 1,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  onSave(temp);
                  Navigator.pop(context);
                },
                child: const Text("OK"),
              )
            ],
          ),
        );
      },
    );
  }

  Future<void> _save() async {
    userBox.put('user_email', emailC.text);
    userBox.put('user_password', passwordC.text);
    userBox.put('name', nameC.text);
    userBox.put('gender', gender);
    userBox.put(
      'birth',
      birthDate?.toIso8601String() ?? '',
    );
    userBox.put('height', height);
    userBox.put('weight', weight);

    if (!mounted) return;
    Navigator.pop(context);
  }

  void _onNavTap(int index) {
    if (index == currentIndex) return;

    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    } else if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const SleepPage()),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ProfilePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E2140),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text("Detail Profil"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 45,
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, size: 45, color: Colors.white),
            ),
            const SizedBox(height: 30),

            _field(Icons.email, "Email", emailC),
            _passwordField(),
            _field(Icons.person, "Nama", nameC),

            const SizedBox(height: 14),
            _genderPicker(),

            const SizedBox(height: 14),
            _pickerTile(
              icon: Icons.cake,
              title: "Date of Birth",
              value: birthDate == null
                  ? "-"
                  : DateFormat('dd MMM yyyy').format(birthDate!),
              onTap: _pickBirth,
            ),

            _pickerTile(
              icon: Icons.height,
              title: "Height",
              value: "$height cm",
              onTap: () => _pickNumber(
                title: "Pilih Tinggi Badan",
                start: 120,
                end: 220,
                value: height,
                onSave: (v) => setState(() => height = v),
              ),
            ),

            _pickerTile(
              icon: Icons.monitor_weight,
              title: "Weight",
              value: "$weight kg",
              onTap: () => _pickNumber(
                title: "Pilih Berat Badan",
                start: 30,
                end: 150,
                value: weight,
                onSave: (v) => setState(() => weight = v),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00A6A6),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  "Save",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        backgroundColor: const Color(0xFF272E49),
        selectedItemColor: const Color(0xFFFFC94A),
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        onTap: _onNavTap,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_rounded),
            label: "Jurnal Tidur",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.nightlight_round),
            label: "Sleep",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }

  Widget _field(IconData icon, String label, TextEditingController c) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: c,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.white54),
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white54),
          filled: true,
          fillColor: const Color(0xFF272E49),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget _passwordField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: passwordC,
        obscureText: _obscurePassword,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.lock, color: Colors.white54),
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword ? Icons.visibility_off : Icons.visibility,
              color: Colors.white54,
            ),
            onPressed: () {
              setState(() {
                _obscurePassword = !_obscurePassword;
              });
            },
          ),
          labelText: "Password",
          labelStyle: const TextStyle(color: Colors.white54),
          filled: true,
          fillColor: const Color(0xFF272E49),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget _genderPicker() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF272E49),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.wc, color: Colors.white54),
          const SizedBox(width: 10),
          const Text("Gender", style: TextStyle(color: Colors.white)),
          const Spacer(),
          _radio("Wanita"),
          _radio("Pria"),
        ],
      ),
    );
  }

  Widget _radio(String v) {
    return Row(
      children: [
        Radio<String>(
          value: v,
          groupValue: gender,
          onChanged: (val) => setState(() => gender = val!),
          activeColor: const Color(0xFF00A6A6),
        ),
        Text(v, style: const TextStyle(color: Colors.white)),
      ],
    );
  }

  Widget _pickerTile({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFF272E49),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.white54),
              const SizedBox(width: 12),
              Text(title, style: const TextStyle(color: Colors.white)),
              const Spacer(),
              Text(value, style: const TextStyle(color: Colors.white70)),
              const SizedBox(width: 6),
              const Icon(Icons.chevron_right, color: Colors.white54),
            ],
          ),
        ),
      ),
    );
  }
}
