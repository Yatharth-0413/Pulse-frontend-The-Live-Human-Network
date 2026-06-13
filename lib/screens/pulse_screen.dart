import 'package:flutter/material.dart';
import '../models/topic.dart';
import '../services/topic_api_service.dart';
import 'topic_screen.dart';
import 'profile_screen.dart';
import 'dart:async';
import '../services/auth_service.dart';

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

  Future<void> loadTopics() async {
    final result = await TopicApiService.getTopics();

    result.sort((a, b) => b.heatScore.compareTo(a.heatScore));

    setState(() {
      allTopics = result;
      filteredTopics = result;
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
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.primaryContainer,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(28),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "🌎 LIVE HUMAN PULSE",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "See what people are feeling right now.",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "👥 $totalUsers Active Users",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            TextField(
              onChanged: searchTopics,
              decoration: InputDecoration(
                hintText: "Search topics...",
                prefixIcon: const Icon(Icons.search),

                filled: true,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Trending Topics",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text("${filteredTopics.length} Topics"),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Expanded(
              child: filteredTopics.isEmpty
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("No Topic Found"),

                        const SizedBox(height: 10),

                        ElevatedButton(
                          onPressed: createTopic,
                          child: const Text("Create Topic"),
                        ),
                      ],
                    )
                  : ListView.builder(
                      itemCount: filteredTopics.length,
                      itemBuilder: (context, index) {
                        final topic = filteredTopics[index];

                        return Card(
                          elevation: 0,
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(16),

                            leading: CircleAvatar(
                              radius: 24,
                              backgroundColor: Theme.of(
                                context,
                              ).colorScheme.primaryContainer,
                              child: const Text(
                                "🔥",
                                style: TextStyle(fontSize: 22),
                              ),
                            ),

                            title: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    topic.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                if (index == 0)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.orange,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Text(
                                      "TRENDING",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                              ],
                            ),

                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("${topic.activeUsers} active now"),

                                const SizedBox(height: 4),

                                Text(
                                  "🔥 Heat ${topic.heatScore}",
                                  style: TextStyle(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),

                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              size: 18,
                            ),

                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      TopicScreen(topic: topic.name),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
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
