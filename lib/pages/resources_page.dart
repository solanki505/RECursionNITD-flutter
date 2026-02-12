import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../services/api_service.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/global_app_bar.dart';
import '../widgets/resource_tile.dart';

class ResourcesPage extends StatelessWidget {
  const ResourcesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final resources = const ApiService().fetchResources();

    return AppScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const GlobalAppBar(
            title: 'Resources',
            subtitle: 'Learn and grow with curated content',
            leadingIcon: Icons.menu_book_rounded,
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              children: [
                _SectionTitle(
                  title: 'Data Structures',
                  color: Color(0xFF7EE5FF),
                ),
                const SizedBox(height: 12),
                ResourceTile(
                  title: resources[0].title,
                  iconColor: const Color(0xFF7EE5FF),
                ),
                const SizedBox(height: 14),
                ResourceTile(
                  title: resources[1].title,
                  iconColor: const Color(0xFF7EE5FF),
                ),
                const SizedBox(height: 14),
                ResourceTile(
                  title: resources[2].title,
                  iconColor: const Color(0xFF7EE5FF),
                ),
                const SizedBox(height: 24),
                _SectionTitle(title: 'Algorithms', color: Color(0xFFB086FF)),
                const SizedBox(height: 12),
                ResourceTile(
                  title: resources[3].title,
                  iconColor: const Color(0xFFB086FF),
                ),
                const SizedBox(height: 14),
                ResourceTile(
                  title: resources[4].title,
                  iconColor: const Color(0xFFB086FF),
                ),
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  onPressed: () => context.go('/coming-soon'),
                  icon: const Icon(Icons.explore_rounded),
                  label: const Text('Explore full library'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4FA4FF),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.color});

  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 22,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}
