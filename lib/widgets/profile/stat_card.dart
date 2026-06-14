import 'package:flutter/material.dart';

class ProfileStatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const ProfileStatCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
  elevation: 5,
  shadowColor: Theme.of(context)
      .colorScheme
      .primary
      .withValues(alpha: 0.10),
  clipBehavior: Clip.antiAlias,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(22),
  ),
  child: Padding(
    padding: const EdgeInsets.all(22),
    child: Column(
      children: [
        Icon(
          icon,
          size: 34,
          color: scheme.primary,
        ),

        const SizedBox(height: 14),

        Text(
          value,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          title,
          style: TextStyle(
            color: Theme.of(context).hintColor,
          ),
        ),
      ],
    ),
  ),
);
  }
}
