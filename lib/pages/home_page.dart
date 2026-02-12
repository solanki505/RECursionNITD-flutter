import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../services/api_service.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/contest_card.dart';
import '../widgets/global_app_bar.dart';
import '../widgets/ui_cards.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final contests = const ApiService().fetchContests();

    return AppScaffold(
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: const Color(0xFF0A0F1F),
            automaticallyImplyLeading: false,
            toolbarHeight: 86,
            flexibleSpace: GlobalAppBar(
              title: 'RECursion',
              subtitle: 'NIT Durgapur',
              leadingIcon: Icons.code_rounded,
              trailing: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF18233F),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: IconButton(
                  icon: const Icon(Icons.menu_rounded),
                  onPressed: () => context.go('/coming-soon'),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Row(
                  children: const [
                    StatTile(
                      icon: Icons.people_alt_rounded,
                      value: '500+',
                      label: 'Members',
                    ),
                    SizedBox(width: 14),
                    StatTile(
                      icon: Icons.emoji_events_rounded,
                      value: '50+',
                      label: 'Contests',
                    ),
                    SizedBox(width: 14),
                    StatTile(
                      icon: Icons.event_rounded,
                      value: '100+',
                      label: 'Events',
                    ),
                  ],
                ),
                const SizedBox(height: 26),
                SectionHeader(
                  title: 'Upcoming Contest',
                  actionLabel: 'View All',
                  onTap: () => context.go('/contests'),
                ),
                const SizedBox(height: 16),
                ContestCard(
                  contest: contests.first,
                  onRegister: () => context.go('/coming-soon'),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
