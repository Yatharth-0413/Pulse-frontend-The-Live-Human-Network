import 'package:flutter/material.dart';

class FastestGrowing extends StatelessWidget {
  const FastestGrowing({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          children: [

            const Icon(
              Icons.trending_up,
              color: Colors.orange,
            ),

            const SizedBox(width: 10),

            Text(
              "Fastest Growing",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),

        const SizedBox(height: 18),

        SizedBox(
          height: 220,

          child: ListView(
            scrollDirection: Axis.horizontal,

            children: const [

              _TrendCard(
                emoji: "🤖",
                topic: "AI Jobs",
                growth: "+32%",
                subtitle: "Growing rapidly",
              ),

              SizedBox(width: 16),

              _TrendCard(
                emoji: "🔥",
                topic: "Startup Burnout",
                growth: "+24%",
                subtitle: "Last 24 hours",
              ),

              SizedBox(width: 16),

              _TrendCard(
                emoji: "❤️",
                topic: "Mental Health",
                growth: "+18%",
                subtitle: "Community support",
              ),

              SizedBox(width: 16),

              _TrendCard(
                emoji: "🎓",
                topic: "UPSC",
                growth: "+15%",
                subtitle: "Students",
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TrendCard extends StatelessWidget {
  final String emoji;
  final String topic;
  final String growth;
  final String subtitle;

  const _TrendCard({
    required this.emoji,
    required this.topic,
    required this.growth,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {

    final scheme = Theme.of(context).colorScheme;

    return Container(
      width: 220,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: scheme.surface,

        borderRadius: BorderRadius.circular(22),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.06),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            emoji,
            style: const TextStyle(fontSize: 34),
          ),

          const Spacer(),

          Text(
            topic,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey.shade600,
            ),
          ),

          const SizedBox(height: 18),

          Row(
            children: [

              const Icon(
                Icons.arrow_upward,
                size: 18,
                color: Colors.green,
              ),

              const SizedBox(width: 6),

              Text(
                growth,
                style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}