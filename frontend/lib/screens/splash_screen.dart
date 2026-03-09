import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:admin_app/utils/constants.dart';
import 'package:admin_app/screens/login_screen.dart';
import 'package:admin_app/core/models/user.dart';
import 'package:admin_app/features/admin/screens/dashboard_screen.dart';
import 'package:admin_app/features/teacher/screens/teacher_dashboard_screen.dart';
import 'package:admin_app/features/parent/screens/parent_dashboard_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    _controller.forward();

    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    // Wait for animation
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    final prefs = await SharedPreferences.getInstance();
    final userDataString = prefs.getString('user_data');

    if (userDataString != null) {
      try {
        final Map<String, dynamic> userData = jsonDecode(userDataString);
        print('[SPLASH] Stored user data: $userData');

        // Validate that roles exist and are parseable
        if (userData['roles'] == null || (userData['roles'] as List).isEmpty) {
          print(
            '[SPLASH] No roles found in stored data, redirecting to login.',
          );
          await prefs.remove('user_data');
          _navigateToLogin();
          return;
        }

        final user = User.fromJson(userData);
        print('[SPLASH] Restored user: ${user.name}, role: ${user.role}');

        if (user.role == UserRole.admin) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const DashboardScreen()),
          );
          return;
        } else if (user.role == UserRole.teacher) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => TeacherDashboardScreen(
                teacherId: user.id,
                teacherName: user.name,
              ),
            ),
          );
          return;
        } else if (user.role == UserRole.parent) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => const ParentDashboardScreen(),
            ),
          );
          return;
        }
      } catch (e) {
        // Invalid or corrupted user data, fall through to login
        print('[SPLASH] Error parsing saved user data: $e');
        await prefs.remove('user_data');
      }
    } else {
      print('[SPLASH] No stored user data found.');
    }

    _navigateToLogin();
  }

  void _navigateToLogin() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.secondary],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ScaleTransition(
                scale: _animation,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.school,
                    size: 80,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              FadeTransition(
                opacity: _animation,
                child: const Text(
                  'School Admin',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
