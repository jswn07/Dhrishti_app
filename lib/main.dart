import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/login_screen.dart';
import 'screens/caretaker_screen.dart';
import 'screens/visually_impaired_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final userType = prefs.getString('userType'); // "caretaker" or "visuallyImpaired"
  runApp(DhrishtiApp(userType: userType));
}

class DhrishtiApp extends StatelessWidget {
  final String? userType;
  const DhrishtiApp({super.key, this.userType});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dhrishti App',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: userType == null
          ? const LoginScreen()
          : userType == "caretaker"
              ? const CaretakerScreen()
              : const VisuallyImpairedScreen(),
    );
  }
}
