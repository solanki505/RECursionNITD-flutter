import 'package:flutter/material.dart';

import '../models/event.dart';
import 'ui_cards.dart';

class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event, required this.onRegister});

  final ClubEvent event;
  final VoidCallback onRegister;

  Color _typeColor(String type) {
    switch (type.toLowerCase()) {
      case 'talk':
        return const Color(0xFFB086FF);
      case 'meetup':
        return const Color(0xFF66D6FF);
      default:
        return const Color(0xFF7EE5FF);
    }
  }

  @override
  Widget build(BuildContext context) {
    final typeColor = _typeColor(event.type);

    return NeonCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1C2A4A),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.code_rounded, color: Colors.white),
              ),
              const SizedBox(width: 14),
              GlowChip(label: event.type.toUpperCase(), color: typeColor),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            event.title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.calendar_today,
                size: 18,
                color: Color(0xFF7EE5FF),
              ),
              const SizedBox(width: 8),
              Text(
                event.date,
                style: TextStyle(color: Colors.white.withOpacity(0.7)),
              ),
              const SizedBox(width: 16),
              const Icon(Icons.schedule, size: 18, color: Color(0xFF7EE5FF)),
              const SizedBox(width: 8),
              Text(
                event.duration,
                style: TextStyle(color: Colors.white.withOpacity(0.7)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.people_alt_outlined,
                    color: Color(0xFF7EE5FF),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '${event.registered} registered',
                    style: TextStyle(color: Colors.white.withOpacity(0.7)),
                  ),
                ],
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: onRegister,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4FA4FF),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: const Text('Register'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
