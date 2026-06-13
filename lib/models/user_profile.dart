class UserProfile {
  final String username;
  final String memberSince;
  final int messageCount;
  final int topicCount;
  final int reactionCount;
  final int reputation;
  final String badge;

  UserProfile({
    required this.username,
    required this.memberSince,
    required this.messageCount,
    required this.topicCount,
    required this.reactionCount,
    required this.reputation,
    required this.badge,
  });

  factory UserProfile.fromJson(
    Map<String, dynamic> json,
  ) {
    return UserProfile(
      username: json['username'],
      memberSince: json['memberSince'],
      messageCount: json['messageCount'],
      topicCount: json['topicCount'],
      reactionCount: json['reactionCount'],
      reputation: json['reputation'],
      badge: json['badge'],
    );
  }
}