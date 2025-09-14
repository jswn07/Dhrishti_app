import 'package:flutter/material.dart';

class CaretakerScreen extends StatelessWidget {
  const CaretakerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Caretaker Dashboard")),
      body: const Center(
        child: Text("Welcome Caretaker!"),
      ),
    );
  }
}
