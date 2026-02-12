import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/app_scaffold.dart';
import '../widgets/global_app_bar.dart';
import '../widgets/profile_action_tile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Column(
        children: [
          const GlobalAppBar(
            title: 'Profile',
            subtitle: 'Track your progress',
            leadingIcon: Icons.person_rounded,
          ),
          const SizedBox(height: 12),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            decoration: BoxDecoration(
              color: const Color(0xFF10172B),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: Colors.white.withOpacity(0.08)),
            ),
            child: Column(
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Color(0xFF64D2FF), Color(0xFF3A74FF)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 54,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'John Doe',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                ),
                Text(
                  '@johndoe_nitd',
                  style: TextStyle(color: Colors.white.withOpacity(0.6)),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    _ProfileStat(label: 'Contests', value: '15'),
                    _ProfileStat(label: 'Rank', value: '#24'),
                    _ProfileStat(label: 'Points', value: '1250'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              children: [
                ProfileActionTile(
                  title: 'My Contests',
                  onTap: () => context.go('/coming-soon'),
                ),
                const SizedBox(height: 14),
                ProfileActionTile(
                  title: 'Achievements',
                  onTap: () => context.go('/coming-soon'),
                ),
                const SizedBox(height: 14),
                ProfileActionTile(
                  title: 'Saved Resources',
                  onTap: () => context.go('/coming-soon'),
                ),
                const SizedBox(height: 14),
                ProfileActionTile(
                  title: 'Settings',
                  onTap: () => context.go('/coming-soon'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF7EE5FF),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.white.withOpacity(0.6))),
      ],
    );
  }
}
