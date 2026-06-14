import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import '../services/profile_service.dart';
// import '../services/identity_service.dart';
import '../services/auth_service.dart';
// import '../services/auth_service.dart';
import 'login_screen.dart';
import '../widgets/profile/profile_header.dart';
import '../widgets/profile/stat_card.dart';
import '../widgets/profile/badge_card.dart';
import '../widgets/profile/activity_tile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<UserProfile>? profileFuture;

  @override
  void initState() {
    super.initState();

    loadProfile();
  }

  Future<void> loadProfile() async {
    // final String username = await AuthService.getUsername();

    final username = await AuthService.getUsername();

    if (username == null) {
      throw Exception("User not logged in");
    }

    profileFuture = ProfileService.getProfile(username);

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (profileFuture == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),

        actions: [
          IconButton(
            icon: const Icon(Icons.logout),

            onPressed: () async {
              await AuthService.logout();

              if (!context.mounted) return;

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (_) => false,
              );
            },
          ),
        ],
      ),

      body: FutureBuilder<UserProfile>(
        future: profileFuture,

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final profile = snapshot.data!;


          return LayoutBuilder(
  builder: (context, constraints) {

    final isWide =
        constraints.maxWidth > 850;

    return SingleChildScrollView(
      padding:
          const EdgeInsets.all(
        24,
      ),

      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(
            maxWidth: 1100,
          ),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [

              ProfileHeader(
                profile: profile,
              ),

              const SizedBox(
                height: 28,
              ),

              GridView.count(
                shrinkWrap: true,
                physics:
                    const NeverScrollableScrollPhysics(),

                crossAxisCount:
                    isWide
                        ? 4
                        : 2,

                crossAxisSpacing:
                    18,

                mainAxisSpacing:
                    18,

                childAspectRatio:
                    1.15,

                children: [

                  ProfileStatCard(
                    icon:
                        Icons.chat,

                    title:
                        "Messages",

                    value: profile
                        .messageCount
                        .toString(),
                  ),

                  ProfileStatCard(
                    icon: Icons.favorite,

                    title:
                        "Reactions",

                    value: profile
                        .reactionCount
                        .toString(),
                  ),

                  ProfileStatCard(
                    icon:
                        Icons.forum,

                    title:
                        "Topics",

                    value: profile
                        .topicCount
                        .toString(),
                  ),

                  ProfileStatCard(
                    icon:
                        Icons.star,

                    title:
                        "Reputation",

                    value: profile
                        .reputation
                        .toString(),
                  ),
                ],
              ),

              const SizedBox(
                height: 28,
              ),

              BadgeCard(
                badge:
                    profile.badge,
              ),

              const SizedBox(
                height: 34,
              ),

              Text(
                "Recent Activity",

                style:
                    Theme.of(context)
                        .textTheme
                        .headlineSmall,
              ),

              const SizedBox(
                height: 18,
              ),

              if (profile
                  .activities
                  .isEmpty)

                Card(
                  elevation: 0,

                  child: Padding(
                    padding:
                        const EdgeInsets
                            .all(30),

                    child: Center(
                      child: Column(
                        children: [

                          Icon(
                            Icons
                                .explore_outlined,
                            size: 54,
                          ),

                          const SizedBox(
                            height: 14,
                          ),

                          const Text(
                            "No activity yet",
                          ),
                        ],
                      ),
                    ),
                  ),
                )

              else

                ...profile.activities
                    .map(
                      (activity) =>
                          ActivityTile(
                        activity:
                            activity,
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  },
);

          // return SingleChildScrollView(
          //   padding: const EdgeInsets.all(20),

          //   child: Column(
          //     children: [
          //       const SizedBox(height: 20),

          //       const CircleAvatar(
          //         radius: 50,
          //         child: Icon(Icons.person, size: 50),
          //       ),

          //       const SizedBox(height: 16),

          //       Text(
          //         profile.username,
          //         style: Theme.of(context).textTheme.headlineSmall,
          //       ),

          //       const SizedBox(height: 8),

          //       Text("Member Since ${profile.memberSince.split('T')[0]}"),

          //       const SizedBox(height: 30),

          //       Row(
          //         children: [
          //           Expanded(
          //             child: _buildStatCard(
          //               context,
          //               profile.messageCount.toString(),
          //               "Messages",
          //             ),
          //           ),

          //           const SizedBox(width: 10),

          //           Expanded(
          //             child: _buildStatCard(
          //               context,
          //               profile.reactionCount.toString(),
          //               "Reactions",
          //             ),
          //           ),
          //         ],
          //       ),

          //       const SizedBox(height: 10),

          //       Row(
          //         children: [
          //           Expanded(child: _buildStatCard(context, profile.topicCount.toString(), "Topics")),

          //           const SizedBox(width: 10),

          //           Expanded(
          //             child: _buildStatCard(
          //               context,
          //               profile.reputation.toString(),
          //               "Reputation",
          //             ),
          //           ),
          //         ],
          //       ),

          //       const SizedBox(height: 30),

          //       Card(
          //         child: Padding(
          //           padding: const EdgeInsets.all(20),

          //           child: Column(
          //             children: [
          //               const Icon(Icons.workspace_premium, size: 40),

          //               const SizedBox(height: 10),

          //               Text(
          //                 profile.badge,
          //                 style: const TextStyle(
          //                   fontSize: 20,
          //                   fontWeight: FontWeight.bold,
          //                 ),
          //               ),
          //             ],
          //           ),
          //         ),
          //       ),
          //     ],
          //   ),
          // );
        },
      ),
    );
  }

  static Widget _buildStatCard(
    BuildContext context,
    String value,
    String label,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 6),

            Text(label),
          ],
        ),
      ),
    );
  }
}
