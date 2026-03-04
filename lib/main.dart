import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'utils/constants.dart';
import 'utils/app_theme.dart';
import 'screens/auth/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final isLoggedIn = prefs.getBool(AppConstants.keyIsLoggedIn) ?? false;
  final userRole = prefs.getString(AppConstants.keyUserRole) ?? '';

  runApp(XanConnectApp(isLoggedIn: isLoggedIn, userRole: userRole));
}

class XanConnectApp extends StatelessWidget {
  final bool isLoggedIn;
  final String userRole;

  const XanConnectApp({
    super.key,
    required this.isLoggedIn,
    required this.userRole,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: SplashScreen(isLoggedIn: isLoggedIn, userRole: userRole),
    );
  }
}
