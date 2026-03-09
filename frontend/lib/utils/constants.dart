import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/foundation.dart';

class AppColors {
  static const Color primary = Color(0xFF6C63FF); // Modern Purple
  static const Color secondary = Color(0xFF03DAC6); // Teal
  static const Color background = Color(0xFFF5F7FA); // Light Gray
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF757575);
  static const Color error = Color(0xFFB00020);
}

class ApiConstants {
  // URLs are now loaded dynamically based on the build environment:
  // - Release Mode (Play Store): Uses the secure production HTTPS domain
  // - Debug Mode (Local Dev): Uses the local IPv4 address from your `.env` file
  static const String _productionUrl =
      'https://api.yourdomain.com/api'; // [TODO: Replace with actual backend URL before release]

  static String get baseUrl {
    if (kReleaseMode) {
      return _productionUrl;
    }
    // Fallback to local .env configuration only during active development
    return dotenv.env['API_BASE_URL'] ?? 'http://127.0.0.1:8081/api';
  }
}

class AppTextStyles {
  static TextStyle get heading1 => GoogleFonts.outfit(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static TextStyle get heading2 => GoogleFonts.outfit(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static TextStyle get body =>
      GoogleFonts.outfit(fontSize: 16, color: AppColors.textSecondary);

  static TextStyle get button => GoogleFonts.outfit(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
}
