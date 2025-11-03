import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  final String? userName; // nama dari register
  const HomePage({super.key, this.userName});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // Kalender slider horizontal
  final List<Map<String, String>> _weekDays = [
    {"day": "Wed", "date": "10"},
    {"day": "Thu", "date": "11"},
    {"day": "Fri", "date": "12"},
    {"day": "Sat", "date": "13"},
    {"day": "Sun", "date": "14"},
    {"day": "Mon", "date": "15"},
    {"day": "Tue", "date": "16"},
  ];
  int _selectedDayIndex = 3; // default hari yang dipilih (Sat)

  // Aktivitas dan toggle state
  final List<Map<String, String>> _activities = [
    {
      "title": "No phone before bed,",
      "time": "08:00pm",
      "subtitle": "Avoid screen time before sleep",
    },
    {
      "title": "Meditation,",
      "time": "08:00pm",
      "subtitle": "In 20 minutes",
    },
  ];
  List<bool> _activityToggles = [false, true]; // toggle state

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E2140),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Text(
                "Good Morning!",
                style: GoogleFonts.urbanist(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 25),

              //Card Ideal Hours for Sleep
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF009090),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Ideal hours for sleep",
                            style: GoogleFonts.urbanist(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "8 hours 30 minutes",
                            style: GoogleFonts.urbanist(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE84C3D),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Text(
                              "Start Tracking",
                              style: GoogleFonts.urbanist(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Image.asset(
                      "images/sleepy_panda.png",
                      height: 80,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              //Your Schedule
              Text(
                "Your Schedule",
                style: GoogleFonts.urbanist(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              // Kalender slider horizontal
              SizedBox(
                height: 70,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _weekDays.length,
                  itemBuilder: (context, index) {
                    final day = _weekDays[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedDayIndex = index;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 14),
                          decoration: BoxDecoration(
                            color: _selectedDayIndex == index
                                ? const Color(0xFF00A6A6)
                                : const Color(0xFF272E49),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            children: [
                              Text(
                                day["day"]!,
                                style: GoogleFonts.urbanist(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                day["date"]!,
                                style: GoogleFonts.urbanist(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),

              // Aktivitas dengan toggle ON/OFF
              Column(
                children: List.generate(_activities.length, (index) {
                  final activity = _activities[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _buildActivityCard(
                      title: activity["title"]!,
                      time: activity["time"]!,
                      subtitle: activity["subtitle"]!,
                      toggle: _activityToggles[index],
                      onToggle: (value) {
                        setState(() {
                          _activityToggles[index] = value;
                        });
                      },
                    ),
                  );
                }),
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),

      //Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1E2140),
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.yellowAccent[700],
        unselectedItemColor: Colors.white60,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.schedule), label: "Program"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Statistic"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  // Widget aktivitas dengan toggle
  Widget _buildActivityCard({
    required String title,
    required String time,
    required String subtitle,
    required bool toggle,
    required Function(bool) onToggle,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF272E49),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Image.asset(
            "images/sleepy_panda.png",
            height: 40,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "$title $time",
                  style: GoogleFonts.urbanist(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.urbanist(
                    color: Colors.white54,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: toggle,
            onChanged: onToggle,
            activeColor: const Color(0xFF00A6A6),
          ),
        ],
      ),
    );
  }
}
