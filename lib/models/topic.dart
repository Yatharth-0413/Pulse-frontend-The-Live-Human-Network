class Topic {
  final String name;
  final int activeUsers;
  final int heatScore;

  Topic({
    required this.name,
    required this.activeUsers,
    required this.heatScore,
  });

  factory Topic.fromJson(
      Map<String, dynamic> json) {
    return Topic(
      name: json['name'],
      activeUsers: json['activeUsers'],
      heatScore: json['heatScore'],
    );
  }
}