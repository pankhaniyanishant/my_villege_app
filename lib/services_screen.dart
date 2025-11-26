import 'package:flutter/material.dart';
import 'package:my_village/screens/user_content_list_screen.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color startColor = Colors.deepOrange.shade400;
    final Color endColor = Colors.red.shade400;

    return UserContentListScreen(
      title: 'Services',
      gradientStart: startColor,
      gradientEnd: endColor,
      icon: Icons.miscellaneous_services,
      fetchFunction: (service) => service.getServices(),
    );
  }
}
