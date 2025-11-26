import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Import all your existing screens here
import 'agricultural_screen.dart';
import 'education_screen.dart';
import 'emergency_screen.dart';
import 'event_screen.dart';
import 'home_screen.dart';
import 'jobs&business_screen.dart';
import 'login_screen.dart';
import 'new_announcements_screen.dart';
import 'profile_screen.dart';
import 'services_screen.dart';
import 'signup_screen.dart';
import 'village_info_screen.dart';

class AdminPanel extends StatelessWidget {
  const AdminPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> screens = [
      {
        "title": "Agriculture",
        "icon": Icons.agriculture,
        "screen": const AgriculturalSupportScreen()
      },
      {
        "title": "Education",
        "icon": Icons.school,
        "screen": const EducationHealthScreen()
      },
      {
        "title": "Emergency",
        "icon": Icons.emergency,
        "screen": const EmergencyScreen()
      },
      {"title": "Events", "icon": Icons.event, "screen": const EventsScreen()},
      {"title": "Home", "icon": Icons.home, "screen": const HomeScreen()},
      {
        "title": "Jobs & Business",
        "icon": Icons.work,
        "screen": const JobsBusinessScreen()
      },
      {"title": "Login", "icon": Icons.login, "screen": const LoginScreen()},
      {
        "title": "Announcements",
        "icon": Icons.campaign,
        "screen": const NewsAnnouncementsScreen()
      },
      {
        "title": "Profile",
        "icon": Icons.person,
        "screen": const ProfileScreen()
      },
      {
        "title": "Services",
        "icon": Icons.miscellaneous_services,
        "screen": const ServicesScreen()
      },
      {
        "title": "Sign Up",
        "icon": Icons.app_registration,
        "screen": const SignupScreen()
      },
      {
        "title": "Village Info",
        "icon": Icons.info,
        "screen": const VillageInfoScreen()
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Village Admin Panel",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 5,
        backgroundColor: Colors.green[700],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE8F5E9), Color(0xFFF1F8E9)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: GridView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: screens.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Two columns
            childAspectRatio: 1.1,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            final item = screens[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => item["screen"]),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [
                      Colors.green.shade600,
                      Colors.green.shade300,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(2, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item["icon"], size: 50, color: Colors.white),
                    const SizedBox(height: 10),
                    Text(
                      item["title"],
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
