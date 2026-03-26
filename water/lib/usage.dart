import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class UsageScreen extends StatelessWidget {
  const UsageScreen({super.key});

  // Practical water conservation tips
  final List<Map<String, dynamic>> waterTips = const [
    {
      'title': 'Save Drinking Water',
      'description': 'Turn off taps when not in use and fix leaks immediately.',
      'icon': Icons.water_drop,
    },
    {
      'title': 'Reuse Water',
      'description': 'Use leftover water for cleaning or gardening purposes.',
      'icon': Icons.recycling,
    },
    {
      'title': 'Avoid Pollution',
      'description':
          'Do not dump chemicals, plastics, or waste into water bodies.',
      'icon': Icons.delete_forever,
    },
    {
      'title': 'Harvest Rainwater',
      'description': 'Collect and store rainwater for domestic or garden use.',
      'icon': Icons.grain,
    },
    {
      'title': 'Efficient Appliances',
      'description': 'Use water-efficient taps, showers, and washing machines.',
      'icon': Icons.shower,
    },
    {
      'title': 'Educate Others',
      'description': 'Spread awareness about water conservation and safety.',
      'icon': Icons.people,
    },
  ];

  // Real-world applications and relevant websites
  final List<Map<String, String>> realWorldUsage = const [
    {
      'domain': 'Agriculture',
      'description':
          'Water quality data helps in irrigation planning, crop health monitoring, and preventing soil contamination.',
      'website':
          'https://www.researchgate.net/publication/29686648_Agricultural_Water_Quality_Index_Field_Handout',
    },
    {
      'domain': 'Industry',
      'description':
          'Ensures safe water for manufacturing processes, reduces contamination, and complies with environmental standards.',
      'website':
          'https://www.sciencedirect.com/science/article/pii/S1470160X20311572',
    },
    {
      'domain': 'GEE for Water Resources Management',
      'description':
          'Usage: A learning resource for mapping water bodies using spectral indices like NDWI',
      'website':
          'https://courses.spatialthoughts.com/gee-water-resources-management.html',
    },
    {
      'domain': 'Environmental Monitoring',
      'description':
          'Mataquito River Basin, Central Chile monitored via national water quality networks.',
      'website': 'https://dga.mop.gob.cl/',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Water Usage Guidelines',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF2948FF),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Practical Tips to Conserve Water',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2193B0),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Tips Grid
            LayoutBuilder(
              builder: (context, constraints) {
                int crossAxisCount = constraints.maxWidth > 600 ? 2 : 1;
                return GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 3,
                  ),
                  itemCount: waterTips.length,
                  itemBuilder: (context, index) {
                    final tip = waterTips[index];
                    return _tipCard(
                      title: tip['title'],
                      description: tip['description'],
                      icon: tip['icon'],
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 30),

            const Text(
              'Real-World Applications',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2193B0),
              ),
            ),
            const SizedBox(height: 12),

            ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: realWorldUsage.length,
              itemBuilder: (context, index) {
                final usage = realWorldUsage[index];
                return _usageCard(
                  context: context,
                  domain: usage['domain']!,
                  description: usage['description']!,
                  website: usage['website']!,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Tip Card
  Widget _tipCard({
    required String title,
    required String description,
    required IconData icon,
  }) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            colors: [Color(0xFF43CEA2), Color(0xFF185A9D)],
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(icon, color: Color(0xFF2193B0)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Usage Card with SAFE URL launch
  Widget _usageCard({
    required BuildContext context,
    required String domain,
    required String description,
    required String website,
  }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              domain,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2193B0),
              ),
            ),
            const SizedBox(height: 6),
            Text(description, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 8),

            InkWell(
              onTap: () async {
                final Uri uri = Uri.parse(website);
                try {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Unable to open link')),
                  );
                }
              },
              child: Text(
                website,
                style: const TextStyle(
                  color: Colors.blueAccent,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
