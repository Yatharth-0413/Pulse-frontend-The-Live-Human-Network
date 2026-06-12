import '../models/topic.dart';

class MockDataService {

  static List<Topic> getTopics() {
    return [
      Topic(
        name: "Startup Fear",
        activeUsers: 248,
      ),
      Topic(
        name: "Career Stress",
        activeUsers: 512,
      ),
      Topic(
        name: "Relationships",
        activeUsers: 890,
      ),
      Topic(
        name: "Loneliness",
        activeUsers: 356,
      ),
    ];
  }

}