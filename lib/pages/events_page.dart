import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../services/api_service.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/event_card.dart';
import '../widgets/global_app_bar.dart';

class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final events = const ApiService().fetchEvents();

    return AppScaffold(
      child: Column(
        children: [
          const GlobalAppBar(
            title: 'Events',
            subtitle: 'Workshops, talks, and networking',
            leadingIcon: Icons.event_rounded,
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              itemCount: events.length,
              separatorBuilder: (_, __) => const SizedBox(height: 18),
              itemBuilder: (context, index) {
                return EventCard(
                  event: events[index],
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
