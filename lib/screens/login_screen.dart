import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'caretaker_screen.dart';
import 'visually_impaired_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final FlutterTts flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _checkLoginStatus(); // 👈 check if already logged in
    flutterTts.speak("Welcome to Dhrishti app. Please select your role");
  }

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final userType = prefs.getString('userType');

    if (userType != null && mounted) {
      if (userType == "caretaker") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const CaretakerScreen()),
        );
      } else if (userType == "visuallyImpaired") {
        await flutterTts.speak("Welcome back. Visually impaired mode activated");
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const VisuallyImpairedScreen()),
        );
      }
    }
  }

  Future<void> _selectUser(String userType) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userType', userType);

    if (!mounted) return;

    if (userType == "caretaker") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const CaretakerScreen()),
      );
    } else {
      await flutterTts.speak("Visually impaired mode activated");
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const VisuallyImpairedScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Welcome to Dhrishti",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () => _selectUser("caretaker"),
                child: const Text("I am a Caretaker"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => _selectUser("visuallyImpaired"),
                child: const Text("I am a Visually Impaired User"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
