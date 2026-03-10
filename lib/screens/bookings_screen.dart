import 'package:flutter/material.dart';
import 'package:sportconnect1/utils/theme.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My Bookings',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: AppTheme.textColor),
          onPressed: () => Navigator.pop(context),
        ),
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
                Icons.emoji_events_outlined,
                size: 60,
                color: AppTheme.secondaryTextColor,
              ),
            ),
            SizedBox(height: 24),
            Text(
              'No Bookings Yet',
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
                'Book a ground from the home page to see your bookings here',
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
