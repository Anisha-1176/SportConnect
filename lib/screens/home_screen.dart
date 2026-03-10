import 'package:flutter/material.dart';
import 'package:sportconnect1/utils/theme.dart';
import 'package:sportconnect1/screens/settings_screen.dart';
import 'package:sportconnect1/screens/bookings_screen.dart';
import 'package:sportconnect1/screens/joins_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isSearching = false;
  String _searchQuery = '';

  bool _matchesSearch(String text) {
    if (_searchQuery.isEmpty) return true;
    return text.toLowerCase().contains(_searchQuery);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppTheme.themeNotifier,
      builder: (context, mode, child) {
        return Scaffold(
      appBar: AppBar(
        title: _isSearching
            ? TextField(
                autofocus: true,
                style: TextStyle(color: AppTheme.textColor),
                onChanged: (val) {
                  setState(() {
                    _searchQuery = val.toLowerCase();
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search grounds, shops, clubs...',
                  hintStyle: TextStyle(color: AppTheme.secondaryTextColor),
                  border: InputBorder.none,
                  filled: true,
                  fillColor: AppTheme.lighterBlack,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: AppTheme.primaryGreen,
                      width: 1.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                ),
              )
            : Text(
                'SportConnect',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search_rounded),
            onPressed: () {
              setState(() {
                if (_isSearching) {
                  _searchQuery = '';
                }
                _isSearching = !_isSearching;
              });
            },
          ),
          IconButton(
            icon: Icon(Icons.settings_rounded),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_searchQuery.isEmpty) _buildSportsActivity(),
            if (_searchQuery.isEmpty || _matchesSearch('City Cricket Tournament') || _matchesSearch('Sunday Football League'))
              _buildSectionHeader('Upcoming Events'),
            _buildUpcomingEvents(),
            if (_searchQuery.isEmpty || _matchesSearch('Thunder Cricket Club') || _matchesSearch('City Football FC'))
              _buildSectionHeader('Popular Clubs', isClubs: true),
            _buildPopularClubs(),
            if (_searchQuery.isEmpty || _matchesSearch('Green Valley Cricket Ground') || _matchesSearch('Metro Football Arena'))
              _buildSectionHeader('Vacant Grounds'),
            _buildVacantGrounds(),
            if (_searchQuery.isEmpty || _matchesSearch('CricketZone') || _matchesSearch('FitGear Store'))
              _buildSectionHeader('Equipment Shop'),
            _buildEquipmentShop(),
          ],
        ),
      ),
    );
      },
    );
  }

  Widget _buildSectionHeader(String title, {bool isClubs = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          TextButton(
            onPressed: () {
              if (isClubs) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const JoinsScreen()),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('More items coming soon!')),
                );
              }
            },
            child: Text(
              'View All >',
              style: TextStyle(
                color: AppTheme.primaryGreen,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSportsActivity() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      decoration: BoxDecoration(
        color: AppTheme.primaryGreen.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.primaryGreen.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              'Your Sports Activity',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.textColor,
              ),
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const BookingsScreen()),
                  );
                },
                child: _buildActivityStat('0', 'Bookings'),
              ),
              Container(width: 1, height: 40, color: AppTheme.borderColor),
              _buildActivityStat('0', 'Clubs Joined'),
              Container(width: 1, height: 40, color: AppTheme.borderColor),
              _buildActivityStat('0', 'Connections'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActivityStat(String count, String label) {
    return Column(
      children: [
        Text(
          count,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppTheme.textColor,
          ),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppTheme.secondaryTextColor,
          ),
        ),
      ],
    );
  }

  Widget _buildUpcomingEvents() {
    return Column(
      children: [
        if (_matchesSearch('City Cricket Tournament') || _matchesSearch('Cricket') || _matchesSearch('Gandhinagar'))
          _buildEventCard(
            'City Cricket Tournament',
            '₹200',
            'Mar 15, 2026 • 8:00 AM',
            'Green Valley Ground, Gandhinagar',
            '48/64',
            Icons.sports_cricket_rounded,
            false,
          ),
        if (_matchesSearch('Sunday Football League') || _matchesSearch('Football') || _matchesSearch('Pune'))
          _buildEventCard(
            'Sunday Football League',
            'Free',
            'Mar 17, 2026 • 6:00 AM',
            'Metro Football Arena, Pune',
            '22/30',
            Icons.sports_soccer_rounded,
            true,
          ),
      ],
    );
  }

  Widget _buildEventCard(
    String title,
    String price,
    String date,
    String location,
    String spots,
    IconData iconData,
    bool isFree,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.lighterBlack,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppTheme.darkBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(iconData, color: AppTheme.secondaryTextColor, size: 40),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textColor,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isFree
                            ? AppTheme.primaryGreen.withValues(alpha: 0.15)
                            : Colors.orange.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        price,
                        style: TextStyle(
                          color: isFree ? AppTheme.primaryGreen : Colors.orange,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      size: 14,
                      color: AppTheme.secondaryTextColor,
                    ),
                    SizedBox(width: 6),
                    Text(
                      date,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.secondaryTextColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_rounded,
                      size: 14,
                      color: AppTheme.secondaryTextColor,
                    ),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        location,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.secondaryTextColor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.group_rounded,
                          size: 14,
                          color: AppTheme.secondaryTextColor,
                        ),
                        SizedBox(width: 6),
                        Text(
                          spots,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.secondaryTextColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Register →',
                      style: TextStyle(
                        color: AppTheme.primaryGreen,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopularClubs() {
    return Column(
      children: [
        if (_matchesSearch('Thunder Cricket Club') || _matchesSearch('Cricket'))
          _buildClubCard(
            'Thunder Cricket Club',
            'Cricket',
            '128 members',
            Icons.sports_cricket_rounded,
            Colors.blueAccent,
          ),
        if (_matchesSearch('City Football FC') || _matchesSearch('Football'))
          _buildClubCard(
            'City Football FC',
            'Football',
            '256 members',
            Icons.sports_soccer_rounded,
            AppTheme.primaryGreen,
          ),
      ],
    );
  }

  Widget _buildClubCard(
    String title,
    String sport,
    String members,
    IconData iconData,
    Color tagColor,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.lighterBlack,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: AppTheme.darkBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(iconData, color: AppTheme.secondaryTextColor, size: 36),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textColor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: tagColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        sport,
                        style: TextStyle(
                          color: tagColor,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.group_rounded,
                      size: 14,
                      color: AppTheme.secondaryTextColor,
                    ),
                    SizedBox(width: 6),
                    Text(
                      members,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppTheme.secondaryTextColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: 12),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              backgroundColor: AppTheme.primaryGreen.withValues(alpha: 0.2),
              foregroundColor: AppTheme.primaryGreen,
              elevation: 0,
            ),
            child: Text('Join'),
          ),
        ],
      ),
    );
  }

  Widget _buildVacantGrounds() {
    final items = <Widget>[
      if (_matchesSearch('Green Valley Cricket Ground') || _matchesSearch('Cricket') || _matchesSearch('Gandhinagar'))
        _buildGroundCard(
          'Green Valley Cricket Ground',
          '₹500/hr',
          'Sector 21, Gandhinagar',
          '6 AM - 10 PM',
          'Cricket',
          Icons.sports_cricket_rounded,
        ),
      if (_matchesSearch('Metro Football Arena') || _matchesSearch('Football') || _matchesSearch('Pune'))
        _buildGroundCard(
          'Metro Football Arena',
          '₹800/hr',
          'MG Road, Pune',
          '5 AM - 11 PM',
          'Football',
          Icons.sports_soccer_rounded,
        ),
    ];
    if (items.isEmpty) return SizedBox.shrink();
    return SizedBox(
      height: 250,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        children: items,
      ),
    );
  }

  Widget _buildGroundCard(
    String title,
    String price,
    String location,
    String hours,
    String tag,
    IconData iconData,
  ) {
    return Container(
      width: 240,
      margin: const EdgeInsets.symmetric(horizontal: 8.0),
      decoration: BoxDecoration(
        color: AppTheme.lighterBlack,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 100,
                decoration: BoxDecoration(
                  color: AppTheme.darkBackground,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                child: Center(
                  child: Icon(iconData, color: AppTheme.borderColor, size: 50),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryGreen,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    tag,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    price,
                    style: TextStyle(
                      color: AppTheme.textColor,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_rounded,
                      size: 12,
                      color: AppTheme.secondaryTextColor,
                    ),
                    SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        location,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.secondaryTextColor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.access_time_rounded,
                      size: 12,
                      color: AppTheme.secondaryTextColor,
                    ),
                    SizedBox(width: 4),
                    Text(
                      hours,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.secondaryTextColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 36,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      textStyle: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Book Now'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEquipmentShop() {
    final items = <Widget>[
      if (_matchesSearch('CricketZone') || _matchesSearch('Cricket Gear'))
        _buildShopCard(
          'CricketZone',
          'Cricket Gear',
          '15% Off',
          Icons.shopping_bag_rounded,
        ),
      if (_matchesSearch('FitGear Store') || _matchesSearch('Fitness Equipment'))
        _buildShopCard(
          'FitGear Store',
          'Fitness Equipment',
          '10% Off',
          Icons.fitness_center_rounded,
        ),
    ];
    if (items.isEmpty) return SizedBox.shrink();
    return SizedBox(
      height: 180,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        children: items,
      ),
    );
  }

  Widget _buildShopCard(
    String title,
    String category,
    String discount,
    IconData iconData,
  ) {
    return Container(
      width: 180,
      margin: const EdgeInsets.symmetric(horizontal: 8.0),
      decoration: BoxDecoration(
        color: AppTheme.lighterBlack,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 100,
                decoration: BoxDecoration(
                  color: AppTheme.darkBackground,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                child: Center(
                  child: Icon(iconData, color: AppTheme.borderColor, size: 40),
                ),
              ),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    discount,
                    style: TextStyle(
                      color: AppTheme.textColor,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4),
                Text(
                  category,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.secondaryTextColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
