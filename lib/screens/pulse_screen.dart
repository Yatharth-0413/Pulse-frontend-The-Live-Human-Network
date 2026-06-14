import 'package:flutter/material.dart';
import '../models/topic.dart';
import '../services/topic_api_service.dart';
import 'topic_screen.dart';
import 'profile_screen.dart';
import 'dart:async';
import '../services/auth_service.dart';
import '../widgets/dashboard/dashboard_header.dart';
import '../widgets/dashboard/dashboard_search.dart';
import '../widgets/dashboard/quick_stats.dart';
import '../widgets/dashboard/geo_pulse_preview.dart';
import '../widgets/dashboard/ai_pulse_preview.dart';
import '../widgets/dashboard/fastest_growing.dart';
import '../widgets/dashboard/trending_topics.dart';
import '../widgets/dashboard/create_topic_banner.dart';

class PulseScreen extends StatefulWidget {
  const PulseScreen({super.key});

  @override
  State<PulseScreen> createState() => _PulseScreenState();
}

class _PulseScreenState extends State<PulseScreen> {
  List<Topic> allTopics = [];
  List<Topic> filteredTopics = [];
  String searchText = "";

  Timer? topicsTimer;

  @override
  void initState() {
    super.initState();

    loadTopics();
    topicsTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      loadTopics();
    });
  }

  // Future<void> loadTopics() async {
  //   final result = await TopicApiService.getTopics();

  //   result.sort((a, b) => b.heatScore.compareTo(a.heatScore));

  //   setState(() {
  //     allTopics = result;
  //     filteredTopics = result;
  //   });
  // }
  Future<void> loadTopics() async {
    final result = await TopicApiService.getTopics();

    result.sort((a, b) => b.heatScore.compareTo(a.heatScore));

    setState(() {
      allTopics = result;

      if (searchText.trim().isEmpty) {
        filteredTopics = result;
      } else {
        filteredTopics = result
            .where(
              (topic) =>
                  topic.name.toLowerCase().contains(searchText.toLowerCase()),
            )
            .toList();
      }
    });
  }

  Future<void> createTopic() async {
    if (searchText.trim().isEmpty) {
      return;
    }

    final username = await AuthService.getUsername();

    if (username == null) {
      return;
    }

    await TopicApiService.createTopic(searchText.trim(), username);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TopicScreen(topic: searchText.trim())),
    );

    await loadTopics();

    searchTopics(searchText);
  }

  void searchTopics(String query) {
    searchText = query;

    setState(() {
      filteredTopics = allTopics
          .where(
            (topic) => topic.name.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final int totalUsers = filteredTopics.fold(
      0,
      (sum, topic) => sum + topic.activeUsers,
    );

    final int totalHeat = filteredTopics.fold(
      0,
      (sum, topic) => sum + topic.heatScore,
    );

    // Mock until dashboard API
    final int totalMessages = totalHeat * 5;

    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CircleAvatar(radius: 30, child: Icon(Icons.person)),

                  SizedBox(height: 10),

                  Text(
                    "PULSE",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("My Profile"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.public),
              title: const Text("Local Pulse"),
              subtitle: const Text("Coming Soon"),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text("Notifications"),
              subtitle: const Text("Coming Soon"),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              onTap: () {},
            ),

            const Divider(),

            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text("About Pulse"),
              onTap: () {},
            ),
          ],
        ),
      ),
      appBar: AppBar(title: const Text("PULSE"), centerTitle: true),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DashboardHeader(activeUsers: totalUsers),

              const SizedBox(height: 20),

              DashboardSearch(onChanged: searchTopics),

              const SizedBox(height: 24),

              // QuickStats(
              //   topics: filteredTopics.length,
              //   users: totalUsers,
              //   totalHeat: totalHeat,
              //   messages: totalMessages,
              // ),

              // const SizedBox(height: 28),

              // const GeoPulsePreview(),

              // const SizedBox(height: 28),

              // const AiPulsePreview(),

              // const SizedBox(height: 28),

              // const FastestGrowing(),

              // const SizedBox(height: 28),
              if (searchText.trim().isEmpty) ...[
                QuickStats(
                  topics: filteredTopics.length,
                  users: totalUsers,
                  totalHeat: totalHeat,
                  messages: totalMessages,
                ),

                const SizedBox(height: 28),

                const GeoPulsePreview(),

                const SizedBox(height: 28),

                const AiPulsePreview(),

                const SizedBox(height: 28),

                const FastestGrowing(),

                const SizedBox(height: 28),
              ],

              if (searchText.trim().isNotEmpty && filteredTopics.isEmpty) ...[
                CreateTopicBanner(
                  topicName: searchText.trim(),
                  onCreate: createTopic,
                ),
                const SizedBox(height: 24),
              ],

              TrendingTopics(
                topics: filteredTopics,
                onTap: (topic) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TopicScreen(topic: topic.name),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    topicsTimer?.cancel();
    super.dispose();
  }
}
