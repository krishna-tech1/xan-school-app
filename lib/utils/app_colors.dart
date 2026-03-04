import 'package:flutter/material.dart';

// ─── XAN Connect Color Palette ──────────────────────────────────────────────
class AppColors {
  // Primary brand color
  static const Color primary = Color(0xFF1A73E8);       // Blue
  static const Color primaryDark = Color(0xFF0D47A1);   // Dark Blue
  static const Color primaryLight = Color(0xFF4FC3F7);  // Light Blue

  // Accent
  static const Color accent = Color(0xFF00BCD4);        // Cyan Accent

  // Backgrounds
  static const Color background = Color(0xFFF5F7FA);    // Light grey bg
  static const Color surface = Color(0xFFFFFFFF);       // White card
  static const Color scaffoldBg = Color(0xFFF0F4FF);   // Soft blue-white

  // Sidebar / nav
  static const Color navBg = Color(0xFF0D2137);         // Deep navy

  // Student role color
  static const Color studentColor = Color(0xFF1A73E8);  // Blue
  static const Color studentLight = Color(0xFFE8F0FE);

  // Staff role color
  static const Color staffColor = Color(0xFF00897B);    // Teal
  static const Color staffLight = Color(0xFFE0F2F1);

  // Text
  static const Color textPrimary = Color(0xFF1C2B4A);
  static const Color textSecondary = Color(0xFF6B7A99);
  static const Color textHint = Color(0xFFB0BAD0);

  // Status colors
  static const Color success = Color(0xFF43A047);
  static const Color warning = Color(0xFFFB8C00);
  static const Color error = Color(0xFFE53935);
  static const Color info = Color(0xFF039BE5);

  // Divider
  static const Color divider = Color(0xFFE8ECF4);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF1A73E8), Color(0xFF0D47A1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient studentGradient = LinearGradient(
    colors: [Color(0xFF1A73E8), Color(0xFF26C6DA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient staffGradient = LinearGradient(
    colors: [Color(0xFF00897B), Color(0xFF26A69A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
