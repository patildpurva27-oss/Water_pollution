import 'package:flutter/material.dart';
import 'package:water/login.dart';

class IntroScreens extends StatefulWidget {
  const IntroScreens({super.key});

  @override
  State<IntroScreens> createState() => _IntroScreensState();
}

class _IntroScreensState extends State<IntroScreens> {
  int currentPage = 0;

  void goToNextPage() {
    if (currentPage < 2) {
      setState(() {
        currentPage++;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFF4F7FB),
              Color(0xFFE8F1FF),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: _buildPage(currentPage),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: goToNextPage,
        backgroundColor: const Color(0xFF5F9CFF),
        child: const Icon(Icons.arrow_forward, color: Colors.white),
      ),
    );
  }

  Widget _buildPage(int index) {
    switch (index) {
      case 0:
        return _introPage(
          imageUrl: "assets/images/ob1.png",
          title: "Protect Your Drains",
          line1: "Dispose of chemicals responsibly to prevent water contamination and protect ecosystems.",
          activeDot: 0,
        );
      case 1:
        return _introPage(
          imageUrl: "assets/images/ob2.png",
          title: "Check for Lead Contamination",
          line1: "Regularly test water for lead to ensure it is safe for drinking and daily use.",
          activeDot: 1,
        );
      case 2:
        return _introPage(
          imageUrl: "assets/images/ob3.png",
          title: "Keep Water Sources Clean",
          line1: "Keep rivers, lakes, and groundwater clean by preventing waste and pollution.",
          activeDot: 2,
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _introPage({
    required String imageUrl,
    required String title,
    required String line1,
    required int activeDot,
  }) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          /// IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              imageUrl,
              height: 480,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          /// TEXT
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2B4C7E),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                line1,
                style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF5A6B87),
                ),
              ),
              const SizedBox(height: 4),
              
            ],
          ),

          /// INDICATORS
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (i) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 6),
                width: i == activeDot ? 32 : 10,
                height: 10,
                decoration: BoxDecoration(
                  color: i == activeDot
                      ? const Color(0xFF5F9CFF)
                      : Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(8),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
