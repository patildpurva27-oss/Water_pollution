import 'package:flutter/material.dart';
import 'analyze_page.dart';
import 'chatbot_page.dart';
import 'usage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Water Quality Dashboard",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF5F9CFF), Color(0xFF6DD5ED)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome 👋",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              "Choose an option to continue",
              style: TextStyle(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 24),

            _dashboardCard(
              context,
              title: "Analyze Water",
              subtitle: "Check water quality parameters",
              icon: Icons.analytics_rounded,
              gradient: const LinearGradient(
                colors: [Color(0xFF396AFC), Color(0xFF2948FF)],
              ),
              page: const AnalyzePage(),
            ),

            _dashboardCard(
              context,
              title: "AI Chatbot",
              subtitle: "Ask water-related questions",
              icon: Icons.smart_toy_rounded,
              gradient: const LinearGradient(
                colors: [Color(0xFF396AFC), Color(0xFF2948FF)],
              ),
              page: const EchoScreen(),
            ),

            _dashboardCard(
              context,
              title: "Usage",
              subtitle: "See the usefull tips",
              icon: Icons.info_outline_rounded,
              gradient: const LinearGradient(
                colors: [Color(0xFF396AFC), Color(0xFF2948FF)],
              ),
              page: const UsageScreen(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dashboardCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required LinearGradient gradient,
    required Widget page,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 34, color: Colors.white),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.white.withOpacity(0.9)),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
          ],
        ),
      ),
    );
  }
}
