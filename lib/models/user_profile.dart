// class UserProfile {
//   final String username;
//   final String memberSince;
//   final int messageCount;
//   final int topicCount;
//   final int reactionCount;
//   final int reputation;
//   final String badge;

//   UserProfile({
//     required this.username,
//     required this.memberSince,
//     required this.messageCount,
//     required this.topicCount,
//     required this.reactionCount,
//     required this.reputation,
//     required this.badge,
//   });

//   factory UserProfile.fromJson(
//     Map<String, dynamic> json,
//   ) {
//     return UserProfile(
//       username: json['username'],
//       memberSince: json['memberSince'],
//       messageCount: json['messageCount'],
//       topicCount: json['topicCount'],
//       reactionCount: json['reactionCount'],
//       reputation: json['reputation'],
//       badge: json['badge'],
//     );
//   }
// }




class UserProfile {
  final String username;
  final String memberSince;

  final int messageCount;
  final int topicCount;
  final int reactionCount;

  final int reputation;
  final String badge;

  final List<ActivityItem> activities;

  UserProfile({
    required this.username,
    required this.memberSince,
    required this.messageCount,
    required this.topicCount,
    required this.reactionCount,
    required this.reputation,
    required this.badge,
    required this.activities,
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

      activities:
          (json['activities'] as List<dynamic>)
              .map(
                (e) => ActivityItem.fromJson(e),
              )
              .toList(),
    );
  }
}

class ActivityItem {
  final String description;

  final int points;

  final String createdAt;

  ActivityItem({
    required this.description,
    required this.points,
    required this.createdAt,
  });

  factory ActivityItem.fromJson(
    Map<String, dynamic> json,
  ) {
    return ActivityItem(
      description: json['description'],
      points: json['points'],
      createdAt: json['createdAt'],
    );
  }
}