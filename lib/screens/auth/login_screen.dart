import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../home/home_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  
  bool _isPhoneLogin = true;
  bool _isLoading = false;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  void _toggleLoading(bool value) {
    setState(() {
      _isLoading = value;
    });
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;
    
    _toggleLoading(true);

    try {
      if (_isPhoneLogin) {
        await _verifyPhoneNumber();
      } else {
        await _auth.signInWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );
        if (mounted) {
          _navigateToHome();
        }
      }
    } on FirebaseAuthException catch (e) {
      _showError(e.message ?? 'Authentication failed');
      _toggleLoading(false);
    } catch (e) {
      _showError('An error occurred: $e');
      _toggleLoading(false);
    }
  }

  Future<void> _verifyPhoneNumber() async {
    await _auth.verifyPhoneNumber(
      phoneNumber: '+91${_phoneController.text.trim()}', // Assuming +91 India for now, or could add country code picker
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
        if (mounted) _navigateToHome();
      },
      verificationFailed: (FirebaseAuthException e) {
        if (e.code == 'BILLING_NOT_ENABLED' || (e.message?.contains('BILLING_NOT_ENABLED') ?? false)) {
          _showBillingErrorDialog();
        } else {
          _showError(e.message ?? 'Phone verification failed');
          _toggleLoading(false);
        }
      },
      codeSent: (String verificationId, int? resendToken) {
        _toggleLoading(false);
        _showOtpDialog(verificationId);
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        // Auto-resolution timed out...
      },
    );
  }

  void _showOtpDialog(String verificationId) {
    final otpController = TextEditingController();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Enter OTP'),
        content: TextField(
          controller: otpController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(hintText: 'Enter 6-digit code'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final code = otpController.text.trim();
              if (code.length == 6) {
                Navigator.pop(context); // Close dialog
                _toggleLoading(true);
                try {
                  PhoneAuthCredential credential = PhoneAuthProvider.credential(
                    verificationId: verificationId,
                    smsCode: code,
                  );
                  await _auth.signInWithCredential(credential);
                  if (mounted) _navigateToHome();
                } on FirebaseAuthException catch (e) {
                  _showError(e.message ?? 'Invalid OTP');
                  _toggleLoading(false);
                }
              }
            },
            child: const Text('Verify'),
          ),
        ],
      ),
    );
  }

  void _showBillingErrorDialog() {
    _toggleLoading(false);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Billing Required'),
        content: const Text(
          'Phone authentication requires the "Blaze" plan in Firebase (pay-as-you-go).\n\n'
          'To test without billing:\n'
          '1. Go to Firebase Console -> Authentication -> Sign-in method -> Phone.\n'
          '2. Add a "Phone Number for Testing" (e.g., +91 1234567890 with OTP 123456).\n'
          '3. Use that test number here.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _navigateToHome() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),
                Icon(
                  Icons.account_balance,
                  size: 80,
                  color: AppColors.primary,
                ),
                const SizedBox(height: 24),
                Text(
                  'Welcome Back',
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Login to your account',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                
                // Toggle Button
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () => setState(() => _isPhoneLogin = true),
                        style: TextButton.styleFrom(
                          backgroundColor: _isPhoneLogin ? AppColors.primary.withValues(alpha: 0.1) : null,
                          foregroundColor: _isPhoneLogin ? AppColors.primary : Colors.grey,
                        ),
                        child: const Text('Phone Number'),
                      ),
                    ),
                    Expanded(
                      child: TextButton(
                        onPressed: () => setState(() => _isPhoneLogin = false),
                        style: TextButton.styleFrom(
                          backgroundColor: !_isPhoneLogin ? AppColors.primary.withValues(alpha: 0.1) : null,
                          foregroundColor: !_isPhoneLogin ? AppColors.primary : Colors.grey,
                        ),
                        child: const Text('Email'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                if (_isPhoneLogin)
                  CustomTextField(
                    label: 'Mobile Number',
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    prefixIcon: Icons.phone_android,
                    validator: (v) => v!.isEmpty ? 'Enter mobile number' : null,
                  )
                else ...[
                  CustomTextField(
                    label: 'Email',
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icons.email,
                    validator: (v) => v!.isEmpty ? 'Enter email' : null,
                  ),
                  CustomTextField(
                    label: 'Password',
                    controller: _passwordController,
                    isPassword: true,
                    prefixIcon: Icons.lock,
                    validator: (v) => v!.isEmpty ? 'Enter password' : null,
                  ),
                ],

                const SizedBox(height: 32),
                
                if (_isLoading)
                  const Center(child: CircularProgressIndicator())
                else
                  CustomButton(
                    text: _isPhoneLogin ? 'Get OTP' : 'Login',
                    onPressed: _handleLogin,
                  ),
                  
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignupScreen()),
                    );
                  },
                  child: const Text("Don't have an account? Sign Up"),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const HomeScreen()),
                    );
                  },
                  child: const Text("Explore as Guest"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
