import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AppWelcomeScreen extends StatelessWidget {
  const AppWelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:const Text("Welcome to CarBook"),
      ),
    );
  }
}