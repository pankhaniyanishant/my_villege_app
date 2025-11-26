import 'package:flutter/material.dart';
import 'package:my_village/screens/user_content_list_screen.dart';

class JobsBusinessScreen extends StatelessWidget {
  const JobsBusinessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color startColor = Colors.teal.shade400;
    final Color endColor = Colors.green.shade400;

    return UserContentListScreen(
      title: 'Jobs & Business',
      gradientStart: startColor,
      gradientEnd: endColor,
      icon: Icons.work,
      fetchFunction: (service) => service.getJobsBusiness(),
    );
  }
}
