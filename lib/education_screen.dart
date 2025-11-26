import 'package:flutter/material.dart';
import 'package:my_village/screens/user_content_list_screen.dart';

class EducationHealthScreen extends StatelessWidget {
  const EducationHealthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color startColor = Colors.blue.shade400;
    final Color endColor = Colors.teal.shade400;

    return UserContentListScreen(
      title: 'Education',
      gradientStart: startColor,
      gradientEnd: endColor,
      icon: Icons.school,
      fetchFunction: (service) => service.getEducation(),
    );
  }
}
