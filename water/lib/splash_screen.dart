import 'package:flutter/material.dart';
import 'package:water/login.dart';
import 'package:water/on_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  void navigateToScreen(BuildContext context) {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) {
            return IntroScreens();
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    navigateToScreen(context);
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 162, 203, 247), // light mint green (top)
              Color.fromARGB(255, 68, 100, 214), // soft green (bottom)
            ],
          ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/logo.png",
              height: 220,
              fit: BoxFit.contain,
            ),

            const SizedBox(height: 6), // 👈 tighter gap
          ],
        ),
      ),
    );
  }
}
