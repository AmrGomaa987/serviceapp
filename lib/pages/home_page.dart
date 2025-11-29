import 'package:flutter/material.dart';
import '../widgets/service_card.dart';
import 'details_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> _services = const [
    {'title': 'Plumbing', 'icon': Icons.plumbing_rounded},
    {'title': 'Electrical', 'icon': Icons.electrical_services_rounded},
    {'title': 'Cleaning', 'icon': Icons.cleaning_services_rounded},
    {'title': 'Painting', 'icon': Icons.format_paint_rounded},
    {'title': 'Carpentry', 'icon': Icons.carpenter_rounded},
    {'title': 'Gardening', 'icon': Icons.eco_rounded},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Most Popular Services',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.85,
                ),
                itemCount: _services.length,
                itemBuilder: (context, index) {
                  final service = _services[index];
                  return ServiceCard(
                    title: service['title'] as String,
                    icon: service['icon'] as IconData,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DetailsPage(title: service['title'] as String),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
