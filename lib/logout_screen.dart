import 'package:flutter/material.dart';

class LogoutScreen extends StatelessWidget {
  final Route<dynamic> Function()? loginRouteBuilder;

  const LogoutScreen({super.key, this.loginRouteBuilder});

  void _performLogout(BuildContext context) {
    if (loginRouteBuilder != null) {
      Navigator.of(
        context,
      ).pushAndRemoveUntil(loginRouteBuilder!(), (route) => false);
      return;
    }

    // Default behavior: try named route '/login'. If you don't use named
    // routes, pass `loginRouteBuilder` when constructing this widget.
    Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
  }

  void _showConfirmDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) {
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
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(
                'CANCEL',
                style: TextStyle(
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(ctx).pop(); // close dialog
                _performLogout(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('LOGOUT'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Logout')),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.logout),
          label: const Text('Logout'),
          onPressed: () => _showConfirmDialog(context),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              vertical: 14.0,
              horizontal: 24.0,
            ),
          ),
        ),
      ),
    );
  }
}
