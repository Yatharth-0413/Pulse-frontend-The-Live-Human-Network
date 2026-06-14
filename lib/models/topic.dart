class Topic {
  final String name;
  final int activeUsers;
  final int heatScore;
  final String createdBy;

  Topic({
    required this.name,
    required this.activeUsers,
    required this.heatScore,
    required this.createdBy,
  });

  factory Topic.fromJson(
      Map<String, dynamic> json) {
    return Topic(
      name: json['name'],
      activeUsers: json['activeUsers'],
      heatScore: json['heatScore'],
      createdBy: json['createdBy'],
    );
  }
}