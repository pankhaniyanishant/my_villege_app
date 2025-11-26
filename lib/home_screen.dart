import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:my_village/agricultural_screen.dart';
import 'package:my_village/education_screen.dart';
import 'package:my_village/emergency_screen.dart';
import 'package:my_village/event_screen.dart';
import 'package:my_village/jobs&business_screen.dart';
import 'package:my_village/new_announcements_screen.dart';
import 'package:my_village/profile_screen.dart';
import 'package:my_village/services_screen.dart';
import 'package:my_village/firebase_service.dart';
import 'package:my_village/providers/theme_provider.dart';
import 'package:my_village/login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _handleLogout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return AlertDialog(
          backgroundColor: Theme.of(context).cardColor,
          title: Text(
            'Confirm Logout',
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          content: Text(
            'Are you sure you want to logout?',
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      try {
        await FirebaseService().signOut();
        if (context.mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const LoginScreen()),
          );
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Logout failed: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 3,
        centerTitle: true,
        title: Text(
          'My Village',
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isDark ? Icons.light_mode : Icons.dark_mode,
              color: isDark ? Colors.white : Colors.black,
            ),
            onPressed: () {
              context.read<ThemeProvider>().toggleDarkMode();
            },
            tooltip: isDark ? 'Light Mode' : 'Dark Mode',
          ),
          IconButton(
            icon: Icon(Icons.logout, color: isDark ? Colors.white : Colors.black),
            onPressed: () => _handleLogout(context),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          childAspectRatio: 1.1,
          crossAxisSpacing: 16.0,
          mainAxisSpacing: 16.0,
          children: [
            _buildHomeCard(
              context,
              Icons.campaign,
              'News & Announcements',
              const NewsAnnouncementsScreen(),
              Colors.blueAccent,
              Colors.lightBlue,
            ),
            _buildHomeCard(
              context,
              Icons.school,
              'Education & Health',
              const EducationHealthScreen(),
              Colors.purpleAccent,
              Colors.deepPurple,
            ),
            _buildHomeCard(
              context,
              Icons.business_center,
              'Jobs & Business',
              const JobsBusinessScreen(),
              Colors.greenAccent,
              Colors.green,
            ),
            _buildHomeCard(
              context,
              Icons.agriculture,
              'Agriculture',
              const AgriculturalSupportScreen(),
              Colors.orangeAccent,
              Colors.deepOrange,
            ),
            _buildHomeCard(
              context,
              Icons.room_service,
              'Services',
              const ServicesScreen(),
              Colors.tealAccent,
              Colors.teal,
            ),
            _buildHomeCard(
              context,
              Icons.event,
              'Events',
              const EventsScreen(),
              Colors.pinkAccent,
              Colors.pink,
            ),
            _buildHomeCard(
              context,
              Icons.local_fire_department,
              'Emergency',
              const EmergencyScreen(),
              Colors.redAccent,
              Colors.deepOrange,
            ),
            _buildHomeCard(
              context,
              Icons.person,
              'Profile',
              const ProfileScreen(),
              Colors.indigoAccent,
              Colors.indigo,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeCard(
    BuildContext context,
    IconData icon,
    String title,
    Widget destination,
    Color startColor,
    Color endColor,
  ) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => destination),
        );
      },
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [startColor.withValues(alpha: 0.9), endColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: endColor.withValues(alpha: 0.4),
              blurRadius: 8,
              offset: const Offset(3, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48.0, color: Colors.white),
            const SizedBox(height: 10.0),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
