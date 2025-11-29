import 'package:flutter/material.dart';
import '../widgets/service_card.dart';
import 'details_page.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  final List<Map<String, dynamic>> _categories = const [
    {'title': 'Home Repair', 'icon': Icons.home_repair_service_rounded},
    {'title': 'Automotive', 'icon': Icons.directions_car_rounded},
    {'title': 'Beauty & Spa', 'icon': Icons.spa_rounded},
    {'title': 'Fitness', 'icon': Icons.fitness_center_rounded},
    {'title': 'Tutoring', 'icon': Icons.school_rounded},
    {'title': 'Pet Care', 'icon': Icons.pets_rounded},
    {'title': 'Photography', 'icon': Icons.camera_alt_rounded},
    {'title': 'Event Planning', 'icon': Icons.event_rounded},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.85,
          ),
          itemCount: _categories.length,
          itemBuilder: (context, index) {
            final category = _categories[index];
            return ServiceCard(
              title: category['title'] as String,
              icon: category['icon'] as IconData,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        DetailsPage(title: category['title'] as String),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
