import 'package:flutter/material.dart';
import 'package:sportconnect1/utils/theme.dart';
import 'package:sportconnect1/widgets/custom_textfield.dart';
import 'package:sportconnect1/screens/main_screen.dart';
import 'package:sportconnect1/models/user_profile.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  String? _selectedGender;
  String? _selectedDate;

  @override
  void initState() {
    super.initState();
    _nameController.text = UserProfile.current.name;
    _ageController.text = UserProfile.current.age;
    _cityController.text = UserProfile.current.city;
    _phoneController.text = UserProfile.current.phone;
    _selectedGender = UserProfile.current.gender.isEmpty
        ? null
        : UserProfile.current.gender;
    _selectedDate = UserProfile.current.dob.isEmpty
        ? null
        : UserProfile.current.dob;
  }

  void _selectDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.dark(
              primary: AppTheme.primaryGreen,
              onPrimary: AppTheme.darkBackground,
              surface: AppTheme.lighterBlack,
              onSurface: AppTheme.textColor,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedDate = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  void _saveProfile() async {
    if (_nameController.text.isNotEmpty &&
        _ageController.text.isNotEmpty &&
        _cityController.text.isNotEmpty &&
        _phoneController.text.length == 10 &&
        _selectedGender != null &&
        _selectedDate != null) {
      UserProfile.current.name = _nameController.text;
      UserProfile.current.age = _ageController.text;
      UserProfile.current.city = _cityController.text;
      UserProfile.current.phone = _phoneController.text;
      UserProfile.current.gender = _selectedGender!;
      UserProfile.current.dob = _selectedDate!;

      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'name': _nameController.text,
          'age': _ageController.text,
          'city': _cityController.text,
          'phone': _phoneController.text,
          'gender': _selectedGender,
          'dob': _selectedDate,
        }, SetOptions(merge: true));
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile saved successfully!'),
          backgroundColor: AppTheme.primaryGreen,
        ),
      );
      if (Navigator.canPop(context)) {
        Navigator.pop(context, true);
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MainScreen()),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all details correctly.'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Complete Your Profile'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomTextField(
                controller: _nameController,
                hintText: 'Full Name',
                prefixIcon: Icons.person_rounded,
              ),
              SizedBox(height: 8),

              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: CustomTextField(
                      controller: _ageController,
                      hintText: 'Age',
                      prefixIcon: Icons.cake_rounded,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: InkWell(
                      onTap: _selectDate,
                      borderRadius: BorderRadius.circular(15),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 19,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.lighterBlack,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _selectedDate ?? 'DOB',
                              style: TextStyle(
                                color: _selectedDate == null
                                    ? AppTheme.secondaryTextColor
                                    : AppTheme.textColor,
                                fontSize: 16,
                              ),
                            ),
                            Icon(
                              Icons.calendar_today_rounded,
                              color: AppTheme.secondaryTextColor,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.lighterBlack,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedGender,
                    hint: Text(
                      'Gender',
                      style: TextStyle(color: AppTheme.secondaryTextColor),
                    ),
                    dropdownColor: AppTheme.lighterBlack,
                    icon: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: AppTheme.secondaryTextColor,
                    ),
                    isExpanded: true,
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedGender = newValue;
                      });
                    },
                    items: <String>['Male', 'Female', 'Other']
                        .map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(
                              value,
                              style: TextStyle(color: AppTheme.textColor),
                            ),
                          );
                        })
                        .toList(),
                  ),
                ),
              ),
              SizedBox(height: 16),

              CustomTextField(
                controller: _cityController,
                hintText: 'City',
                prefixIcon: Icons.location_city_rounded,
              ),
              SizedBox(height: 8),

              CustomTextField(
                controller: _phoneController,
                hintText: 'Phone No. (10 digits)',
                prefixIcon: Icons.phone_android_rounded,
                keyboardType: TextInputType.phone,
                maxLength: 10,
              ),

              SizedBox(height: 40),
              ElevatedButton(
                onPressed: _saveProfile,
                child: Text('SAVE PROFILE'),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
