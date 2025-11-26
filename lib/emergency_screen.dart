import 'package:flutter/material.dart';
import 'package:my_village/screens/user_content_list_screen.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color startColor = Colors.redAccent.shade200;
    final Color endColor = Colors.deepOrangeAccent.shade200;

    return UserContentListScreen(
      title: 'Emergency & Health',
      gradientStart: startColor,
      gradientEnd: endColor,
      icon: Icons.local_hospital,
      fetchFunction: (service) => service.getHealth(),
    );
  }
}
