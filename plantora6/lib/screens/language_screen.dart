import 'package:flutter/material.dart';
import 'auth/login_screen.dart';
import '../constants/colors.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              // Skip button
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                  },
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      color: AppColors.grey,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Logo
              Icon(
                Icons.eco,
                size: 80,
                color: AppColors.primaryGreen,
              ),
              const SizedBox(height: 20),
              Text(
                'Welcome to Plantora',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryGreen,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Discover the world of herbal plants',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.grey,
                ),
              ),
              const SizedBox(height: 40),
              // Plant image placeholder
              Container(
                height: 250,
                decoration: BoxDecoration(
                  color: AppColors.lightGreen.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Icon(
                    Icons.eco,
                    size: 100,
                    color: AppColors.primaryGreen,
                  ),
                ),
              ),
              const SizedBox(height: 60),
              Text(
                'Select Your Language',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 20),
              _buildLanguageButton(
                context,
                'සිංහල',
              ),
              const SizedBox(height: 15),
              _buildLanguageButton(
                context,
                'English',
              ),
              const SizedBox(height: 15),
              _buildLanguageButton(
                context,
                'தமிழ்',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageButton(BuildContext context, String language) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LoginScreen()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryGreen,
          foregroundColor: AppColors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          language,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}