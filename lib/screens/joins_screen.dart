import 'package:flutter/material.dart';
import 'package:sportconnect1/utils/theme.dart';

class JoinsScreen extends StatelessWidget {
  const JoinsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My Clubs',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                color: AppTheme.lighterBlack,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Icon(
                Icons.groups_rounded,
                size: 60,
                color: AppTheme.secondaryTextColor,
              ),
            ),
            SizedBox(height: 24),
            Text(
              'No Clubs Joined Yet',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppTheme.textColor,
              ),
            ),
            SizedBox(height: 12),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.0),
              child: Text(
                'You have not joined any club yet. Explore the home page to find popular clubs in your area.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: AppTheme.secondaryTextColor,
                ),
              ),
            ),
            SizedBox(height: 80), // offset slightly upward
          ],
        ),
      ),
    );
  }
}
