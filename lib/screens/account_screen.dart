import 'package:flutter/material.dart';
import 'package:sportconnect1/utils/theme.dart';
import 'package:sportconnect1/screens/profile_screen.dart';

import 'package:sportconnect1/models/user_profile.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My Account',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () async {
              bool? updated = await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
              if (updated == true) {
                setState(() {});
              }
            },
            child: Text(
              'Edit',
              style: TextStyle(
                color: AppTheme.primaryGreen,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        child: Column(
          children: [
            // User Avatar Section
            Center(
              child: Column(
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      color: AppTheme.lighterBlack,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppTheme.primaryGreen,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      Icons.person_outline_rounded,
                      size: 50,
                      color: AppTheme.secondaryTextColor,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    UserProfile.current.name,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textColor,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    UserProfile.current.email.isEmpty
                        ? 'user@example.com'
                        : UserProfile.current.email,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.secondaryTextColor,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),

            // User Details Card
            Container(
              decoration: BoxDecoration(
                color: AppTheme.lighterBlack,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.borderColor),
              ),
              child: Column(
                children: [
                  _buildAccountDetail(
                    icon: Icons.cake_outlined,
                    label: 'Age',
                    value: UserProfile.current.age.isEmpty
                        ? '-'
                        : UserProfile.current.age,
                  ),
                  Divider(color: AppTheme.borderColor, height: 1),
                  _buildAccountDetail(
                    icon: Icons.calendar_month_outlined,
                    label: 'Date of Birth',
                    value: UserProfile.current.dob.isEmpty
                        ? '-'
                        : UserProfile.current.dob,
                  ),
                  Divider(color: AppTheme.borderColor, height: 1),
                  _buildAccountDetail(
                    icon: Icons.male_outlined,
                    label: 'Gender',
                    value: UserProfile.current.gender.isEmpty
                        ? '-'
                        : UserProfile.current.gender,
                  ),
                  Divider(color: AppTheme.borderColor, height: 1),
                  _buildAccountDetail(
                    icon: Icons.location_city_outlined,
                    label: 'City',
                    value: UserProfile.current.city.isEmpty
                        ? '-'
                        : UserProfile.current.city,
                  ),
                  Divider(color: AppTheme.borderColor, height: 1),
                  _buildAccountDetail(
                    icon: Icons.phone_android_outlined,
                    label: 'Phone',
                    value: UserProfile.current.phone.isEmpty
                        ? '-'
                        : '+91 ${UserProfile.current.phone}',
                  ),
                ],
              ),
            ),

            SizedBox(height: 40),

            // Logout
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.logout_rounded, color: Colors.redAccent),
                label: Text(
                  'Log Out',
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.redAccent),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountDetail({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.secondaryTextColor, size: 22),
          SizedBox(width: 16),
          Text(
            label,
            style: TextStyle(
              color: AppTheme.secondaryTextColor,
              fontSize: 15,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              color: AppTheme.textColor,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
