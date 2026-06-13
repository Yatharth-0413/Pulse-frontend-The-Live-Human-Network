import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/topic.dart';
import '../models/topic_stats.dart';

class TopicApiService {

  static Future<List<Topic>> getTopics() async {

    final response = await http.get(
      Uri.parse(
        "http://localhost:8080/api/topics",
      ),
    );

    final List<dynamic> data =
        jsonDecode(response.body);

    return data
        .map(
          (json) => Topic.fromJson(json),
        )
        .toList();
  }

  static Future<void> createTopic(
  String topicName,
  String username,
) async {

  await http.post(
    Uri.parse(
      "http://localhost:8080/api/topics",
    ),
    headers: {
      "Content-Type": "application/json",
    },
    body: jsonEncode({
      "name": topicName,
      "username": username,
    }),
  );
}

static Future<TopicStats> getTopicStats(
  String topic,
) async {

  final response = await http.get(
    Uri.parse("http://localhost:8080/api/topics/$topic/stats"),
  );

  return TopicStats.fromJson(
    jsonDecode(response.body),
  );
}
}