import 'package:flutter/material.dart';

class VisuallyImpairedScreen extends StatelessWidget {
  const VisuallyImpairedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Visually Impaired Mode")),
      body: const Center(
        child: Text("Welcome Visually Impaired User!"),
      ),
    );
  }
}
