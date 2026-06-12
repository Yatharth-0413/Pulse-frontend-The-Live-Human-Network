class TopicStats {
  final int activeUsers;
  final int messageCount;

  TopicStats({
    required this.activeUsers,
    required this.messageCount,
  });

  factory TopicStats.fromJson(Map<String, dynamic> json) {
    return TopicStats(
      activeUsers: json["activeUsers"],
      messageCount: json["messageCount"],
    );
  }
}