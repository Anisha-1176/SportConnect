import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sportconnect1/utils/theme.dart';
import 'package:sportconnect1/widgets/custom_textfield.dart';
import 'package:sportconnect1/screens/profile_screen.dart';
import 'package:sportconnect1/models/user_profile.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  
  bool _isLoading = false;
  String? _selectedGender;
  bool _isPasswordVisible = false;

  String? _selectedDate;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: AppTheme.textColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Create Account',
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.textColor,
                  letterSpacing: 0.5,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Join the sports community. Fill in your details below.',
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontSize: 16,
                  color: AppTheme.secondaryTextColor,
                ),
              ),
              SizedBox(height: 30),
              // Full Name
              CustomTextField(
                controller: _nameController,
                hintText: 'Full Name',
                prefixIcon: Icons.person_rounded,
              ),
              SizedBox(height: 8),

              CustomTextField(
                controller: _emailController,
                hintText: 'Email Address',
                prefixIcon: Icons.email_rounded,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 8),
              // Password
              CustomTextField(
                controller: _passwordController,
                hintText: 'Password',
                prefixIcon: Icons.lock_rounded,
                isPassword: !_isPasswordVisible,
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: AppTheme.secondaryTextColor,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                ),
              ),
              SizedBox(height: 8),
              // Phone & City
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: CustomTextField(
                      controller: _phoneController,
                      hintText: 'Phone',
                      prefixIcon: Icons.phone_android_rounded,
                      keyboardType: TextInputType.phone,
                      maxLength: 10,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: CustomTextField(
                      controller: _cityController,
                      hintText: 'City',
                      prefixIcon: Icons.location_city_rounded,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),

              // Gender and DOB
              Row(
                children: [
                  Expanded(
                    child: Container(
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
                            style: TextStyle(
                              color: AppTheme.secondaryTextColor,
                            ),
                          ),
                          dropdownColor: AppTheme.lighterBlack,
                          icon: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: AppTheme.secondaryTextColor,
                          ),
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
                  ),
                  SizedBox(width: 12),
                  Expanded(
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

              SizedBox(height: 40),
              // Sign Up button
              ElevatedButton(
                onPressed: _isLoading
                    ? null
                    : () async {
                        if (_nameController.text.isEmpty ||
                            _emailController.text.isEmpty ||
                            _passwordController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Please fill required fields (Name, Email, Password).'),
                              backgroundColor: Colors.redAccent,
                            ),
                          );
                          return;
                        }

                        setState(() {
                          _isLoading = true;
                        });
                        
                        final scaffoldMessenger = ScaffoldMessenger.of(context);
                        final navigator = Navigator.of(context);

                        try {
                          UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
                            email: _emailController.text.trim(),
                            password: _passwordController.text.trim(),
                          );
                          
                          await userCredential.user?.updateDisplayName(_nameController.text.trim());

                          await FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).set({
                            'name': _nameController.text.trim(),
                            'email': _emailController.text.trim(),
                            'phone': _phoneController.text.trim(),
                            'city': _cityController.text.trim(),
                            'gender': _selectedGender ?? '',
                            'dob': _selectedDate ?? '',
                            'createdAt': FieldValue.serverTimestamp(),
                          });

                          UserProfile.current.name = _nameController.text.trim();
                          UserProfile.current.email = _emailController.text.trim();
                          UserProfile.current.phone = _phoneController.text.trim();
                          UserProfile.current.city = _cityController.text.trim();
                          UserProfile.current.gender = _selectedGender ?? '';
                          UserProfile.current.dob = _selectedDate ?? '';

                          
                                                    navigator.pushReplacement(
                            MaterialPageRoute(builder: (_) => const ProfileScreen()),
                          );
                        } on FirebaseAuthException catch (e) {
                          String errorMsg = 'An error occurred';
                          if (e.code == 'weak-password') {
                            errorMsg = 'The password provided is too weak.';
                          } else if (e.code == 'email-already-in-use') {
                            errorMsg = 'The account already exists for that email.';
                          }
                          
                                                    scaffoldMessenger.showSnackBar(
                            SnackBar(
                              content: Text(errorMsg),
                              backgroundColor: Colors.redAccent,
                            ),
                          );
                        } finally {
                          if (mounted) {
                            setState(() {
                              _isLoading = false;
                            });
                          }
                        }
                      },
                child: _isLoading 
                    ? SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: AppTheme.darkBackground, strokeWidth: 2))
                    : Text('CREATE ACCOUNT'),
              ),
              SizedBox(height: 30),

              // Bottom
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account?',
                    style: TextStyle(color: AppTheme.secondaryTextColor),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      'Log In',
                      style: TextStyle(
                        color: AppTheme.primaryGreen,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
