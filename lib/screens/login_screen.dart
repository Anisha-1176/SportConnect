import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sportconnect1/utils/theme.dart';
import 'package:sportconnect1/screens/profile_screen.dart';
import 'package:sportconnect1/screens/signup_screen.dart';
import 'package:sportconnect1/widgets/custom_textfield.dart';
import 'package:sportconnect1/models/user_profile.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isPasswordVisible = false;
  bool _isLoading = false;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 20),
              // Logo or App Icon
              Center(
                child: Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryGreen.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.sports_soccer_rounded, // Generic sports icon
                    size: 40,
                    color: AppTheme.primaryGreen,
                  ),
                ),
              ),
              SizedBox(height: 40),
              // Header Texts
              Text(
                'Welcome Back',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.textColor,
                  letterSpacing: 0.5,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Sign in to keep connected with your sport community.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: AppTheme.secondaryTextColor,
                ),
              ),
              SizedBox(height: 50),
              // Form Fields
              CustomTextField(
                controller: _emailController,
                hintText: 'Email Address',
                prefixIcon: Icons.email_rounded,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 8),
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
              // Forgot password
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    // TODO: Implement forgot password
                  },
                  child: Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: AppTheme.primaryGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              // Sign in button
              ElevatedButton(
                onPressed: _isLoading
                    ? null
                    : () async {
                  if (_emailController.text.isNotEmpty &&
                      _passwordController.text.isNotEmpty) {
                    setState(() {
                      _isLoading = true;
                    });
                    final scaffoldMessenger = ScaffoldMessenger.of(context);
                    final navigator = Navigator.of(context);
                    try {
                      UserCredential userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(
                        email: _emailController.text.trim(),
                        password: _passwordController.text.trim(),
                      );

                      // Fetch user details from Firestore
                      DocumentSnapshot userDoc = await FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).get();

                      if (userDoc.exists) {
                        Map<String, dynamic> data = userDoc.data() as Map<String, dynamic>;
                        UserProfile.current.name = data['name'] ?? '';
                        UserProfile.current.email = data['email'] ?? _emailController.text.trim();
                        UserProfile.current.phone = data['phone'] ?? '';
                        UserProfile.current.city = data['city'] ?? '';
                        UserProfile.current.gender = data['gender'] ?? '';
                        UserProfile.current.age = data['age'] ?? '';
                        UserProfile.current.dob = data['dob'] ?? '';
                      } else {
                        UserProfile.current.email = _emailController.text.trim();
                      }
                      
                                            navigator.pushReplacement(
                        MaterialPageRoute(builder: (_) => const ProfileScreen()),
                      );
                    } on FirebaseAuthException catch (e) {
                      String errorMsg = 'An error occurred';
                      if (e.code == 'user-not-found') {
                        errorMsg = 'No user found for that email.';
                      } else if (e.code == 'wrong-password') {
                        errorMsg = 'Wrong password provided.';
                      } else if (e.code == 'invalid-credential') {
                        errorMsg = 'Invalid email or password.';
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
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please enter email and password.'),
                        backgroundColor: Colors.redAccent,
                      ),
                    );
                  }
                },
                child: _isLoading
                    ? SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: AppTheme.darkBackground, strokeWidth: 2))
                    : const Text('LOG IN'),
              ),
              SizedBox(height: 40),
              // Navigate to Sign up
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Don\'t have an account?',
                    style: TextStyle(color: AppTheme.secondaryTextColor),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const SignUpScreen()),
                      );
                    },
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                        color: AppTheme.primaryGreen,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
