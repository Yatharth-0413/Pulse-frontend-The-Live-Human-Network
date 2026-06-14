import 'package:flutter/material.dart';

class BadgeCard extends StatelessWidget {
  final String badge;

  const BadgeCard({
    super.key,
    required this.badge,
  });

  String getDescription() {
    switch (badge) {
      case "Contributor":
        return "You're actively contributing to conversations.";

      case "Supporter":
        return "The community appreciates your support.";

      case "Pulse Guide":
        return "A trusted voice helping others.";

      case "Community Pillar":
        return "One of the most respected members.";

      default:
        return "Welcome to the Pulse community.";
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: scheme.primaryContainer,
              child: Icon(
                Icons.workspace_premium_rounded,
                color: scheme.primary,
                size: 30,
              ),
            ),

            const SizedBox(width: 18),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  Text(
                    badge,
                    style: const TextStyle(
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    getDescription(),
                    style: TextStyle(
                      color:
                          Theme.of(context)
                              .hintColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}