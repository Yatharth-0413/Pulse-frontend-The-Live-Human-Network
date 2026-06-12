import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/message.dart';

class MessageApiService {

  static Future<List<Message>>
      getMessages(String topicName) async {

    final response = await http.get(
      Uri.parse(
        "http://localhost:8080/api/topics/$topicName/messages",
      ),
    );

    final List<dynamic> data =
        jsonDecode(response.body);

    return data
        .map(
          (json) => Message.fromJson(json),
        )
        .toList();
  }

  static Future<void> createMessage(
  String topicName,
  String username,
  String text,
) async {

  await http.post(
    Uri.parse(
      "http://localhost:8080/api/topics/$topicName/messages",
    ),
    headers: {
      "Content-Type": "application/json",
    },
    body: jsonEncode({
      "username": username,
      "text": text,
    }),
  );
}

static Future<void> joinTopic(
  String topic,
  String username,
) async {

  await http.post(
    Uri.parse(
      "http://localhost:8080/api/topics/$topic/join",
    ),
    headers: {
      'Content-Type': 'application/json',
    },
    body: jsonEncode({
      'username': username,
    }),
  );
}

static Future<void> leaveTopic(
  String topic,
  String username,
) async {

  await http.post(
    Uri.parse(
      "http://localhost:8080/api/topics/$topic/leave",
    ),
    headers: {
      'Content-Type': 'application/json',
    },
    body: jsonEncode({
      'username': username,
    }),
  );
}

static Future<void> reactToMessage(
  int messageId,
  String reactionType,
) async {

  await http.post(
    Uri.parse(
      "http://localhost:8080/api/topics/messages/$messageId/react",
    ),
    headers: {
      "Content-Type": "application/json",
    },
    body: jsonEncode({
      "type": reactionType,
    }),
  );
}

static Future<void> sendTypingEvent(
  String topic,
  String username,
) async {

  await http.post(
    Uri.parse(
      "http://localhost:8080/api/topics/$topic/typing",
    ),
    headers: {
      "Content-Type": "application/json",
    },
    body: jsonEncode({
      "username": username,
    }),
  );
}


}