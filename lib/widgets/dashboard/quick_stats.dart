import 'package:flutter/material.dart';

class QuickStats extends StatelessWidget {
  final int topics;
  final int users;
  final int totalHeat;
  final int messages;

  const QuickStats({
    super.key,
    required this.topics,
    required this.users,
    required this.totalHeat,
    required this.messages,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          "Quick Insights",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),

        const SizedBox(height: 18),

        Row(
          children: [

            Expanded(
              child: _StatCard(
                icon: Icons.forum_rounded,
                value: topics.toString(),
                label: "Topics",
                color: Colors.blue,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: _StatCard(
                icon: Icons.people_alt_rounded,
                value: users.toString(),
                label: "Online",
                color: Colors.green,
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        Row(
          children: [

            Expanded(
              child: _StatCard(
                icon: Icons.local_fire_department,
                value: totalHeat.toString(),
                label: "Heat",
                color: Colors.orange,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: _StatCard(
                icon: Icons.chat_bubble,
                value: messages > 999
                    ? "${(messages / 1000).toStringAsFixed(1)}K"
                    : messages.toString(),
                label: "Messages",
                color: Colors.purple,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          CircleAvatar(
            radius: 22,
            backgroundColor: color.withOpacity(.15),
            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(height: 18),

          Text(
            value,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            label,
            style: TextStyle(
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}