import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../services/api_service.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/contest_card.dart';
import '../widgets/global_app_bar.dart';

class ContestsPage extends StatelessWidget {
  const ContestsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final contests = const ApiService().fetchContests();

    return AppScaffold(
      child: Column(
        children: [
          const GlobalAppBar(
            title: 'Contests',
            subtitle: 'Compete and improve your skills',
            leadingIcon: Icons.emoji_events_rounded,
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 48,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              children: const [
                _FilterChip(label: 'All', isSelected: true),
                _FilterChip(label: 'Upcoming'),
                _FilterChip(label: 'Live'),
                _FilterChip(label: 'Past'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              itemCount: contests.length,
              separatorBuilder: (_, __) => const SizedBox(height: 18),
              itemBuilder: (context, index) {
                return ContestCard(
                  contest: contests[index],
                  onRegister: () => context.go('/coming-soon'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, this.isSelected = false});

  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF4FA4FF) : const Color(0xFF141C36),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.white.withOpacity(0.7),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
