import 'package:flutter/material.dart';
import 'package:my_village/screens/user_content_list_screen.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color startColor = Colors.pinkAccent.shade200;
    final Color endColor = Colors.deepPurpleAccent.shade200;

    return UserContentListScreen(
      title: 'Events',
      gradientStart: startColor,
      gradientEnd: endColor,
      icon: Icons.event,
      fetchFunction: (service) => service.getEvents(),
    );
  }
}
