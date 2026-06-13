import 'dart:async';
import 'package:flutter/material.dart';
import '../models/message.dart';
import '../services/identity_service.dart';
import '../services/message_api_service.dart';
import '../models/topic_stats.dart';
import '../services/topic_api_service.dart';
import '../services/websocket_service.dart';
import '../services/auth_service.dart';

class TopicScreen extends StatefulWidget {
  final String topic;

  const TopicScreen({super.key, required this.topic});

  @override
  State<TopicScreen> createState() => _TopicScreenState();
}

class _TopicScreenState extends State<TopicScreen> {
  String username = "";
  TopicStats? stats;

  List<Message> messages = [];
  final WebSocketService webSocketService = WebSocketService();
  String typingUser = "";
  Timer? typingTimer;

  // Timer? statsTimer;
  // Timer? messagesTimer;

  final TextEditingController controller = TextEditingController();
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    loadUsername();
    loadMessages();
    // loadStats();

    webSocketService.connect(
      widget.topic,
      (message) async {
        await loadMessages();
        await loadStats();
      },
      (typingMessage) {
        if (typingMessage == username) {
          return;
        }
        setState(() {
          typingUser = typingMessage;
        });
        print("typingUser = $typingUser");

        Future.delayed(const Duration(seconds: 2), () {
          if (mounted && typingUser == typingMessage) {
            setState(() {
              typingUser = "";
            });
          }
        });
      },
    );
  }

  String formatTimestamp(String timestamp) {
    if (timestamp.isEmpty) {
      return "";
    }

    final created = DateTime.parse(timestamp);

    final difference = DateTime.now().difference(created);

    if (difference.inSeconds < 60) {
      return "Just now";
    }

    if (difference.inMinutes < 60) {
      return "${difference.inMinutes} min ago";
    }

    if (difference.inHours < 24) {
      return "${difference.inHours} hr ago";
    }

    return "${difference.inDays} day ago";
  }

  // Future<void> loadUsername() async {
  //   username = await IdentityService.getUsername();

  //   setState(() {});
  // }
  Future<void> loadUsername() async {
    final authUsername = await AuthService.getUsername();

    if (authUsername == null) {
      return;
    }

    username = authUsername;

    await MessageApiService.joinTopic(widget.topic, username);

    await loadStats();

    setState(() {});
  }

  Future<void> loadMessages() async {
    final result = await MessageApiService.getMessages(widget.topic);

    setState(() {
      messages = result;
    });

    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   if (scrollController.hasClients) {
    //     scrollController.jumpTo(scrollController.position.maxScrollExtent);
    //   }
    // });
  }

  Future<void> loadStats() async {
    final result = await TopicApiService.getTopicStats(widget.topic);

    setState(() {
      stats = result;
    });
  }

  // Future<void> sendMessage() async {
  //   if (controller.text.trim().isEmpty) {
  //     return;
  //   }

  //   await MessageApiService.createMessage(
  //     widget.topic,
  //     username,
  //     controller.text.trim(),
  //   );

  //   controller.clear();

  //   await loadMessages();
  // }

  Future<void> sendMessage() async {
    final text = controller.text.trim();

    if (text.isEmpty) {
      return;
    }

    await MessageApiService.createMessage(widget.topic, username, text);

    await loadMessages();
    await loadStats();

    controller.clear();

    scrollController.animateTo(
      scrollController.position.maxScrollExtent + 100,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  // Future<void> reactToMessage(int messageIndex, String reactionType) async {
  //   await MessageApiService.reactToMessage(
  //     widget.topic,
  //     messageIndex,
  //     reactionType,
  //   );

  //   await loadMessages();
  // }

  Future<void> reactToMessage(int messageId, String reactionType) async {
    await MessageApiService.reactToMessage(messageId,username, reactionType);
    await loadMessages();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("PULSE")),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardTheme.color,
              borderRadius: BorderRadius.circular(16),
            ),
            // child: Column(
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   children: [
            //     Text(
            //       widget.topic,
            //       style: TextStyle(
            //         fontSize: 22,
            //         fontWeight: FontWeight.bold,
            //         color: Theme.of(context).colorScheme.onSurface,
            //       ),
            //     ),

            //     const SizedBox(height: 12),

            //     if (stats != null)
            //       Row(
            //         children: [
            //           Container(
            //             padding: const EdgeInsets.symmetric(
            //               horizontal: 12,
            //               vertical: 6,
            //             ),
            //             decoration: BoxDecoration(
            //               color: Theme.of(context).colorScheme.primaryContainer,
            //               borderRadius: BorderRadius.circular(20),
            //             ),
            //             child: Text("👥 ${stats!.activeUsers} Active"),
            //           ),

            //           const SizedBox(width: 10),

            //           Container(
            //             padding: const EdgeInsets.symmetric(
            //               horizontal: 12,
            //               vertical: 6,
            //             ),
            //             decoration: BoxDecoration(
            //               color: Theme.of(context).colorScheme.primaryContainer,
            //               borderRadius: BorderRadius.circular(20),
            //             ),
            //             child: Text("💬 ${stats!.messageCount} Messages"),
            //           ),
            //         ],
            //       ),
            //   ],
            // ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        "🟢 LIVE",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Text(
                  widget.topic,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                Container(
                  color: Colors.red,
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    "DEBUG: $typingUser",
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),

                const SizedBox(height: 16),

                if (stats != null)
                  Wrap(
                    spacing: 10,
                    children: [
                      Chip(label: Text("👥 ${stats!.activeUsers} Active")),

                      Chip(label: Text("💬 ${stats!.messageCount} Messages")),
                    ],
                  ),
                if (typingUser.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      "$typingUser is typing...",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];

                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          message.username,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            // color: Theme.of(context).colorScheme.primary,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          message.text,
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          formatTimestamp(message.createdAt),
                          style: TextStyle(
                            fontSize: 12,
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurfaceVariant,
                          ),
                        ),

                        Wrap(
                          spacing: 8,
                          children: [
                            ActionChip(
                              backgroundColor: Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest,
                              label: Text("❤️ ${message.heartCount}"),
                              onPressed: () async {
                                await reactToMessage(message.id,"HEART");
                              },
                            ),

                            ActionChip(
                              backgroundColor: Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest,
                              label: Text("🔥 ${message.fireCount}"),
                              onPressed: () async {
                                await reactToMessage(message.id, "FIRE");
                              },
                            ),

                            ActionChip(
                              backgroundColor: Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest,
                              label: Text("😢 ${message.sadCount}"),
                              onPressed: () async {
                                await reactToMessage(message.id, "SAD");
                              },
                            ),

                            ActionChip(
                              backgroundColor: Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest,
                              label: Text("🤝 ${message.supportCount}"),
                              onPressed: () async {
                                await reactToMessage(message.id, "SUPPORT");
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(color: Theme.of(context).cardTheme.color),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,

                    onChanged: (value) {
                      if (value.trim().isEmpty) {
                        return;
                      }

                      typingTimer?.cancel();

                      typingTimer = Timer(
                        const Duration(milliseconds: 500),
                        () async {
                          await MessageApiService.sendTypingEvent(
                            widget.topic,
                            username,
                          );
                        },
                      );
                    },
                    decoration: const InputDecoration(
                      hintText: "Share your thoughts...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                // CircleAvatar(
                //   child: IconButton(
                //     icon: const Icon(Icons.send),
                //     onPressed: () async {
                //       await sendMessage();
                //     },
                //   ),
                // ),
                // CircleAvatar(
                //   backgroundColor: Theme.of(context).colorScheme.primary,
                //   child: IconButton(
                //     icon: Icon(
                //       Icons.send,
                //       color: Theme.of(context).colorScheme.onPrimary,
                //     ),
                //     onPressed: () async {
                //       await sendMessage();
                //     },
                //   ),
                // ),
                FilledButton(
                  onPressed: () async {
                    await sendMessage();
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(56, 56),
                    shape: const CircleBorder(),
                  ),
                  child: const Icon(Icons.send),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    // statsTimer?.cancel();
    //messagesTimer?.cancel();

    if (username.isNotEmpty) {
      MessageApiService.leaveTopic(widget.topic, username);
    }
    webSocketService.disconnect();
    typingTimer?.cancel();
    super.dispose();
  }
}
