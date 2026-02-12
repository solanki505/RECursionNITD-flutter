import 'package:flutter/material.dart';

import '../models/contest.dart';
import 'ui_cards.dart';

class ContestCard extends StatelessWidget {
  const ContestCard({
    super.key,
    required this.contest,
    required this.onRegister,
  });

  final Contest contest;
  final VoidCallback onRegister;

  Color _levelColor(String level) {
    switch (level.toLowerCase()) {
      case 'easy':
        return const Color(0xFF7EE5FF);
      case 'hard':
        return const Color(0xFFB086FF);
      default:
        return const Color(0xFF68C8FF);
    }
  }

  @override
  Widget build(BuildContext context) {
    final levelColor = _levelColor(contest.level);

    return NeonCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (contest.isLiveSoon)
                const GlowChip(label: 'LIVE SOON', color: Color(0xFF7EE5FF))
              else
                const GlowChip(label: 'UPCOMING', color: Color(0xFF7EE5FF)),
              const SizedBox(width: 12),
              GlowChip(label: contest.level.toUpperCase(), color: levelColor),
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1C2A4A),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.emoji_events_rounded,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            contest.title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(
                Icons.calendar_month,
                size: 18,
                color: Color(0xFF7EE5FF),
              ),
              const SizedBox(width: 8),
              Text(
                contest.date,
                style: TextStyle(color: Colors.white.withOpacity(0.7)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.schedule, size: 18, color: Color(0xFF7EE5FF)),
              const SizedBox(width: 8),
              Text(
                contest.timeRange,
                style: TextStyle(color: Colors.white.withOpacity(0.7)),
              ),
            ],
          ),
          const SizedBox(height: 18),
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
                    '${contest.registered}+ registered',
                    style: TextStyle(color: Colors.white.withOpacity(0.7)),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                contest.price,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFFFC857),
                ),
              ),
              const SizedBox(width: 12),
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
                child: Row(
                  children: const [
                    Text('Register'),
                    SizedBox(width: 6),
                    Icon(Icons.chevron_right, size: 18),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
