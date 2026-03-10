import 'package:flutter/material.dart';
import 'package:sportconnect1/utils/theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppTheme.themeNotifier,
      builder: (context, mode, _) {
        return Scaffold(
          appBar: AppBar(
        title: Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: AppTheme.textColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 8.0, bottom: 8.0),
              child: Text(
                'PREFERENCES',
                style: TextStyle(
                  color: AppTheme.secondaryTextColor,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: AppTheme.lighterBlack,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.borderColor),
              ),
              child: Column(
                children: [
                  _buildSettingTile(
                    icon: Icons.dark_mode_outlined,
                    title: 'Dark Mode',
                    trailing: ValueListenableBuilder<ThemeMode>(
                      valueListenable: AppTheme.themeNotifier,
                      builder: (context, mode, _) {
                        return Switch(
                          value: mode == ThemeMode.dark,
                          onChanged: (val) {
                            AppTheme.themeNotifier.value = val ? ThemeMode.dark : ThemeMode.light;
                          },
                          activeThumbColor: AppTheme.primaryGreen,
                        );
                      },
                    ),
                  ),
                  Divider(color: AppTheme.borderColor, height: 1),
                  _buildSettingTile(
                    icon: Icons.language_rounded,
                    title: 'Language',
                    trailing: Text(
                      'English',
                      style: TextStyle(color: AppTheme.secondaryTextColor),
                    ),
                  ),
                  Divider(color: AppTheme.borderColor, height: 1),
                  _buildSettingTile(
                    icon: Icons.notifications_none_rounded,
                    title: 'Push Notifications',
                    trailing: Switch(
                      value: true,
                      onChanged: (val) {},
                      activeThumbColor: AppTheme.primaryGreen,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32),
            Padding(
              padding: EdgeInsets.only(left: 8.0, bottom: 8.0),
              child: Text(
                'ACCOUNT',
                style: TextStyle(
                  color: AppTheme.secondaryTextColor,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: AppTheme.lighterBlack,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.borderColor),
              ),
              child: Column(
                children: [
                  _buildSettingTile(
                    icon: Icons.shield_outlined,
                    title: 'Privacy Settings',
                  ),
                  Divider(color: AppTheme.borderColor, height: 1),
                  _buildSettingTile(
                    icon: Icons.phone_android_rounded,
                    title: 'Connected Devices',
                  ),
                  Divider(color: AppTheme.borderColor, height: 1),
                  _buildSettingTile(
                    icon: Icons.info_outline_rounded,
                    title: 'About SportConnect',
                    trailing: Text(
                      'v1.0.0',
                      style: TextStyle(color: AppTheme.secondaryTextColor),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    });
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    Widget? trailing,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.secondaryTextColor),
      title: Text(title, style: TextStyle(color: AppTheme.textColor)),
      trailing: trailing,
      onTap: () {},
    );
  }
}
