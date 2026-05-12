import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart'; // Ensure this path matches your folder structure

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Uses the primary blue from your theme for the top background
      backgroundColor: AppTheme.primaryBlue, 
      body: Stack(
        children: [
          // Header Text
          const Positioned(
            top: 80, 
            left: 30,
            child: Text(
              'Create Your\nAccount',
              style: TextStyle(
                fontSize: 32, 
                color: Colors.white, 
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          
          // White Form Container
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.75,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40), 
                  topRight: Radius.circular(40),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildTextField('Full Name', 'John Doe', Icons.person_outline),
                    const SizedBox(height: 20),
                    _buildTextField('Phone or Gmail', 'airsense@domain.com', Icons.email_outlined),
                    const SizedBox(height: 20),
                    _buildTextField('Password', '••••••••••••', Icons.lock_outline, isPassword: true),
                    const SizedBox(height: 20),
                    _buildTextField('Confirm Password', '••••••••••••', Icons.lock_reset_outlined, isPassword: true),
                    const SizedBox(height: 40),
                    
                    // Sign Up Button
                    _buildGradientButton(context, "SIGN UP"),
                    
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Already have an account? "),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Text(
                            "Sign in", 
                            style: TextStyle(
                              color: AppTheme.primaryBlue, 
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper to build consistent text fields
  Widget _buildTextField(String label, String hint, IconData icon, {bool isPassword = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label, 
          style: const TextStyle(
            color: AppTheme.accentBlue, 
            fontWeight: FontWeight.bold,
          ),
        ),
        TextField(
          obscureText: isPassword,
          decoration: InputDecoration(
            hintText: hint,
            suffixIcon: Icon(icon, color: Colors.grey, size: 20),
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
            ),
          ),
        ),
      ],
    );
  }

  // Helper to build the gradient button
  Widget _buildGradientButton(BuildContext context, String label) {
    return Container(
      width: double.infinity, 
      height: 55,
      decoration: BoxDecoration(
        gradient: AppTheme.mainGradient, 
        borderRadius: BorderRadius.circular(30),
      ),
      child: ElevatedButton(
        onPressed: () {
          // Add your sign up logic here
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        child: Text(
          label, 
          style: const TextStyle(
            color: Colors.white, 
            fontWeight: FontWeight.bold, 
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}