import 'package:flutter/material.dart';
import '../../models/user_profile.dart';

class ProfileHeader extends StatelessWidget {
  final UserProfile profile;

  const ProfileHeader({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // return Container(
    //   width: double.infinity,
    //   padding: const EdgeInsets.all(28),
    //   decoration: BoxDecoration(
    //     borderRadius: BorderRadius.circular(30),
    //     gradient: LinearGradient(
    //       colors: [
    //         colorScheme.primary,
    //         colorScheme.primaryContainer,
    //       ],
    //       begin: Alignment.topLeft,
    //       end: Alignment.bottomRight,
    //     ),
    //   ),
    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          colors: [colorScheme.primary, colorScheme.primaryContainer],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),

      child: Column(
        children: [
          // Hero(
          //   tag: "profile-avatar",
          //   child: CircleAvatar(
          //     radius: 48,
          //     backgroundColor: Colors.white.withOpacity(.18),
          //     child: Text(
          //       profile.username.substring(0, 1).toUpperCase(),
          //       style: const TextStyle(
          //         fontSize: 42,
          //         fontWeight: FontWeight.bold,
          //         color: Colors.white,
          //       ),
          //     ),
          //   ),
          // ),
          Hero(
            tag: "profile-avatar",
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.18),
                    blurRadius: 25,
                    spreadRadius: 2,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: 48,
                backgroundColor: Colors.white.withValues(alpha: 0.18),
                child: Text(
                  profile.username.substring(0, 1).toUpperCase(),
                  style: const TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          Text(
            profile.username,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              profile.badge,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 24),

          _ReputationProgress(profile: profile),

          const SizedBox(height: 18),

          Text(
            "Joined ${profile.memberSince.split("T")[0]}",
            style: TextStyle(color: Colors.white.withOpacity(.85)),
          ),
        ],
      ),
    );
  }
}

class _ReputationProgress extends StatelessWidget {
  final UserProfile profile;

  const _ReputationProgress({required this.profile});

  @override
  Widget build(BuildContext context) {
    int current = profile.reputation;

    int nextTarget;

    if (current < 50) {
      nextTarget = 50;
    } else if (current < 200) {
      nextTarget = 200;
    } else if (current < 500) {
      nextTarget = 500;
    } else {
      nextTarget = 1000;
    }

    final progress = (current / nextTarget).clamp(0.0, 1.0);

    return Column(
      children: [
        Text(
          "${profile.reputation} Reputation",
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),

        const SizedBox(height: 12),

        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 10,
            backgroundColor: Colors.white.withValues(alpha: .2),
            valueColor: const AlwaysStoppedAnimation(Colors.white),
          ),
        ),

        const SizedBox(height: 10),

        Text(
          "${nextTarget - current} XP to next badge",
          style: TextStyle(color: Colors.white.withValues(alpha: .9)),
        ),
      ],
    );
  }
}
