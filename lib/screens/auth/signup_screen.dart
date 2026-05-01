import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../home/home_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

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

  Future<void> _handleSignup() async {
    if (!_formKey.currentState!.validate()) return;
    
    _toggleLoading(true);

    try {
      // Create user
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      // Update display name
      await userCredential.user?.updateDisplayName(_nameController.text.trim());

      // You might also want to save phone number or other details to Firestore here
      
      if (mounted) {
        _toggleLoading(false);
        // Navigate to Home
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
          (route) => false,
        );
      }
    } on FirebaseAuthException catch (e) {
      _showError(e.message ?? 'Registration failed');
      _toggleLoading(false);
    } catch (e) {
      _showError('An error occurred: $e');
      _toggleLoading(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                label: 'Full Name',
                controller: _nameController,
                prefixIcon: Icons.person,
                validator: (v) => v!.isEmpty ? 'Enter full name' : null,
              ),
              CustomTextField(
                label: 'Mobile Number',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                prefixIcon: Icons.phone_android,
                // Note: Phone number isn't directly used in email/pass auth unless stored in Firestore
                validator: (v) => v!.isEmpty ? 'Enter mobile number' : null,
              ),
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
                validator: (v) => v!.length < 6 ? 'Password must be at least 6 chars' : null,
              ),
              const SizedBox(height: 32),
              
              if (_isLoading)
                const Center(child: CircularProgressIndicator())
              else
                CustomButton(
                  text: 'Sign Up',
                  onPressed: _handleSignup,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
