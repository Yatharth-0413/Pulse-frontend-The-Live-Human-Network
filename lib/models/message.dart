class Message {
  final String username;
  final String text;
  final int id;
  final String createdAt;

  final int heartCount;
  final int fireCount;
  final int sadCount;
  final int supportCount;

  Message({
    required this.username,
    required this.text,
    required this.heartCount,
    required this.fireCount,
    required this.sadCount,
    required this.supportCount,
    required this.id,
    required this.createdAt,
  });

  factory Message.fromJson(
      Map<String, dynamic> json) {

    return Message(
      username: json['username'],
      text: json['text'],
      heartCount: json['heartCount'],
      fireCount: json['fireCount'],
      sadCount: json['sadCount'],
      supportCount: json['supportCount'],
      id: json['id'],
      createdAt: json['createdAt'] ?? "",
    );
  }
}