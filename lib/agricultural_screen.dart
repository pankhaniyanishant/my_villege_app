import 'package:flutter/material.dart';
import 'package:my_village/screens/user_content_list_screen.dart';

class AgriculturalSupportScreen extends StatelessWidget {
  const AgriculturalSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color startColor = Colors.green.shade600;
    final Color endColor = Colors.teal.shade400;

    return UserContentListScreen(
      title: 'Agriculture Support',
      gradientStart: startColor,
      gradientEnd: endColor,
      icon: Icons.agriculture,
      fetchFunction: (service) => service.getAgriculture(),
    );
  }
}
