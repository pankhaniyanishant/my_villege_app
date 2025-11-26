import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:my_village/firebase_service.dart';
import 'package:my_village/models/user_model.dart';
import 'package:my_village/providers/theme_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final FirebaseService _firebaseService = FirebaseService();
  bool _notificationsEnabled = true;
  bool _emailNotifications = true;
  bool _pushNotifications = true;
  bool _darkModeEnabled = false;
  bool _isLoading = false;
  UserModel? _userProfile;

  @override
  void initState() {
    super.initState();
    _loadUserSettings();
  }

  Future<void> _loadUserSettings() async {
    try {
      setState(() {
        _isLoading = true;
      });

      // Load user profile to get current settings
      UserModel? userProfile = await _firebaseService.getCurrentUserProfile();
      if (userProfile != null) {
        setState(() {
          _userProfile = userProfile;
        });
      }

      // Load user preferences from Firestore
      if (_firebaseService.currentUser != null) {
        Map<String, dynamic>? preferences =
            await _firebaseService.getUserPreferences(
          _firebaseService.currentUser!.uid,
        );

        if (preferences != null) {
          setState(() {
            _notificationsEnabled = preferences['notificationsEnabled'] ?? true;
            _emailNotifications = preferences['emailNotifications'] ?? true;
            _pushNotifications = preferences['pushNotifications'] ?? true;
            _darkModeEnabled = preferences['darkModeEnabled'] ?? false;
          });

          // Apply dark mode setting
          if (mounted) {
            final themeProvider =
                Provider.of<ThemeProvider>(context, listen: false);
            themeProvider.setDarkMode(_darkModeEnabled);
          }
        }
      }
    } catch (e) {
      if (mounted) {
        _showSnackBar('Error loading settings: $e', Colors.red);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showSnackBar(String message, Color backgroundColor) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Future<void> _savePreferences() async {
    try {
      if (_firebaseService.currentUser != null) {
        await _firebaseService.saveUserPreferences(
          userId: _firebaseService.currentUser!.uid,
          preferences: {
            'notificationsEnabled': _notificationsEnabled,
            'emailNotifications': _emailNotifications,
            'pushNotifications': _pushNotifications,
            'darkModeEnabled': _darkModeEnabled,
          },
        );
      }
    } catch (e) {
      _showSnackBar('Failed to save preferences: $e', Colors.orange);
    }
  }

  Future<void> _changePassword() async {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return AlertDialog(
          backgroundColor: Theme.of(context).cardColor,
          title: Text(
            'Change Password',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: currentPasswordController,
                  obscureText: true,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Current Password',
                    labelStyle: TextStyle(
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                    filled: true,
                    fillColor: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: isDark ? Colors.grey[600]! : Colors.grey,
                      ),
                    ),
                    prefixIcon: Icon(
                      Icons.lock_outline,
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: newPasswordController,
                  obscureText: true,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  decoration: InputDecoration(
                    labelText: 'New Password',
                    labelStyle: TextStyle(
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                    filled: true,
                    fillColor: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: isDark ? Colors.grey[600]! : Colors.grey,
                      ),
                    ),
                    prefixIcon: Icon(
                      Icons.lock,
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: confirmPasswordController,
                  obscureText: true,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Confirm Password',
                    labelStyle: TextStyle(
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                    filled: true,
                    fillColor: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: isDark ? Colors.grey[600]! : Colors.grey,
                      ),
                    ),
                    prefixIcon: Icon(
                      Icons.lock,
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'CANCEL',
                style: TextStyle(
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                if (newPasswordController.text !=
                    confirmPasswordController.text) {
                  _showSnackBar('Passwords do not match', Colors.red);
                  return;
                }

                if (newPasswordController.text.length < 6) {
                  _showSnackBar(
                      'Password must be at least 6 characters', Colors.red);
                  return;
                }

                try {
                  // Implement password change with current password verification
                  await _firebaseService.changePassword(
                    currentPassword: currentPasswordController.text.trim(),
                    newPassword: newPasswordController.text.trim(),
                  );

                  Navigator.pop(context);
                  _showSnackBar('Password updated successfully!', Colors.green);
                } catch (e) {
                  Navigator.pop(context);
                  _showSnackBar('Failed to update password: $e', Colors.red);
                }
              },
              style:
                  ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
              child: const Text('UPDATE'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _updateAccountInfo() async {
    final phoneController =
        TextEditingController(text: _userProfile?.phone ?? '');
    final addressController =
        TextEditingController(text: _userProfile?.address ?? '');

    showDialog(
      context: context,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return AlertDialog(
          backgroundColor: Theme.of(context).cardColor,
          title: Text(
            'Update Account Information',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Phone Number',
                    labelStyle: TextStyle(
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                    filled: true,
                    fillColor: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: isDark ? Colors.grey[600]! : Colors.grey,
                      ),
                    ),
                    prefixIcon: Icon(
                      Icons.phone,
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: addressController,
                  maxLines: 3,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Address',
                    labelStyle: TextStyle(
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                    filled: true,
                    fillColor: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: isDark ? Colors.grey[600]! : Colors.grey,
                      ),
                    ),
                    prefixIcon: Icon(
                      Icons.location_on,
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'CANCEL',
                style: TextStyle(
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                try {
                  if (_firebaseService.currentUser != null) {
                    await _firebaseService.updateUserProfile(
                      uid: _firebaseService.currentUser!.uid,
                      data: {
                        'phone': phoneController.text.trim(),
                        'address': addressController.text.trim(),
                      },
                    );

                    Navigator.pop(context);
                    _showSnackBar('Account information updated', Colors.green);
                    _loadUserSettings(); // Refresh data
                  }
                } catch (e) {
                  _showSnackBar('Failed to update information: $e', Colors.red);
                }
              },
              style:
                  ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
              child: const Text('UPDATE'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _deleteAccount() async {
    final passwordController = TextEditingController();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return AlertDialog(
          backgroundColor: Theme.of(context).cardColor,
          title: Text(
            'Delete Account',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: Colors.red,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'This will permanently delete your account and all associated data. This action cannot be undone.',
                  style: TextStyle(
                    fontSize: 16,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Enter your password to confirm',
                    labelStyle: TextStyle(
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: isDark ? Colors.grey[600]! : Colors.grey,
                      ),
                    ),
                    prefixIcon: Icon(
                      Icons.lock_outline,
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(
                'CANCEL',
                style: TextStyle(
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (passwordController.text.trim().isEmpty) {
                  _showSnackBar('Please enter your password', Colors.red);
                  return;
                }
                Navigator.pop(context, true);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('DELETE ACCOUNT'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && passwordController.text.trim().isNotEmpty) {
      try {
        // Show loading
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const Center(
            child: CircularProgressIndicator(),
          ),
        );

        await _firebaseService.deleteAccount(passwordController.text.trim());

        // Navigate back to login (AuthWrapper will handle this automatically)
        if (mounted) {
          Navigator.of(context).pop(); // Remove loading dialog
          _showSnackBar('Account deleted successfully', Colors.green);
        }
      } catch (e) {
        if (mounted) {
          Navigator.of(context).pop(); // Remove loading dialog
          _showSnackBar('Failed to delete account: $e', Colors.red);
        }
      }
    }
  }

  Widget _buildSettingsSection({
    required String title,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 0,
      color: Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).textTheme.titleLarge?.color ??
                    Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(icon, color: Colors.blueAccent, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: isDark ? Colors.grey[400] : Colors.grey[600],
                      ),
                    ),
                ],
              ),
            ),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return _buildSettingsItem(
      icon: icon,
      title: title,
      subtitle: subtitle,
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeTrackColor: Colors.blueAccent.withValues(alpha: 0.5),
        thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.blueAccent;
          }
          return null;
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            elevation: 0,
            iconTheme: IconThemeData(
              color: themeProvider.isDarkMode ? Colors.white : Colors.black,
            ),
            title: Text(
              'Settings',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                color: themeProvider.isDarkMode ? Colors.white : Colors.black,
                fontSize: 20,
              ),
            ),
          ),
          body: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Account Settings
                      _buildSettingsSection(
                        title: 'Account',
                        children: [
                          _buildSettingsItem(
                            icon: Icons.person_outline,
                            title: 'Account Information',
                            subtitle: 'Update phone number and address',
                            trailing: const Icon(Icons.chevron_right,
                                color: Colors.grey),
                            onTap: _updateAccountInfo,
                          ),
                          const Divider(height: 1),
                          _buildSettingsItem(
                            icon: Icons.lock_outline,
                            title: 'Change Password',
                            subtitle: 'Update your password',
                            trailing: const Icon(Icons.chevron_right,
                                color: Colors.grey),
                            onTap: _changePassword,
                          ),
                        ],
                      ),

                      // Notification Settings
                      _buildSettingsSection(
                        title: 'Notifications',
                        children: [
                          _buildSwitchItem(
                            icon: Icons.notifications_outlined,
                            title: 'All Notifications',
                            subtitle: 'Enable or disable all notifications',
                            value: _notificationsEnabled,
                            onChanged: (value) {
                              setState(() {
                                _notificationsEnabled = value;
                                if (!value) {
                                  _emailNotifications = false;
                                  _pushNotifications = false;
                                }
                              });
                              _savePreferences();
                            },
                          ),
                          const Divider(height: 1),
                          _buildSwitchItem(
                            icon: Icons.email_outlined,
                            title: 'Email Notifications',
                            subtitle: 'Receive notifications via email',
                            value: _emailNotifications && _notificationsEnabled,
                            onChanged: (value) {
                              if (_notificationsEnabled) {
                                setState(() => _emailNotifications = value);
                                _savePreferences();
                              }
                            },
                          ),
                          const Divider(height: 1),
                          _buildSwitchItem(
                            icon: Icons.phone_android,
                            title: 'Push Notifications',
                            subtitle: 'Receive push notifications on device',
                            value: _pushNotifications && _notificationsEnabled,
                            onChanged: (value) {
                              if (_notificationsEnabled) {
                                setState(() => _pushNotifications = value);
                                _savePreferences();
                              }
                            },
                          ),
                        ],
                      ),

                      // App Settings
                      _buildSettingsSection(
                        title: 'App Preferences',
                        children: [
                          _buildSwitchItem(
                            icon: Icons.dark_mode_outlined,
                            title: 'Dark Mode',
                            subtitle: 'Toggle dark theme',
                            value: _darkModeEnabled,
                            onChanged: (value) async {
                              setState(() => _darkModeEnabled = value);

                              // Update theme provider
                              final themeProvider = Provider.of<ThemeProvider>(
                                  context,
                                  listen: false);
                              themeProvider.setDarkMode(value);

                              // Save preference to Firestore
                              await _savePreferences();

                              _showSnackBar(
                                value
                                    ? 'Dark mode enabled'
                                    : 'Light mode enabled',
                                Colors.green,
                              );
                            },
                          ),
                        ],
                      ),

                      // Danger Zone
                      _buildSettingsSection(
                        title: 'Danger Zone',
                        children: [
                          _buildSettingsItem(
                            icon: Icons.delete_outline,
                            title: 'Delete Account',
                            subtitle: 'Permanently delete your account',
                            trailing:
                                const Icon(Icons.warning, color: Colors.red),
                            onTap: _deleteAccount,
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
        );
      },
    );
  }
}
