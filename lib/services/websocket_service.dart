import 'package:stomp_dart_client/stomp_dart_client.dart';

class WebSocketService {
  StompClient? stompClient;

  void connect(
  String topic,
  Function(dynamic) onMessage,
  Function(dynamic) onTyping,
) {
  stompClient = StompClient(
    config: StompConfig.sockJS(
      url: 'http://localhost:8080/ws',

      onConnect: (frame) {

        print("WEBSOCKET CONNECTED");

        // Message subscription
        stompClient!.subscribe(
          destination: '/topic/$topic',
          callback: (frame) {

            if (frame.body != null) {
              print(
                "MESSAGE RECEIVED: ${frame.body}",
              );

              onMessage(frame.body);
            }
          },
        );

        // Typing subscription
        stompClient!.subscribe(
          destination:
              '/topic/$topic/typing',

          callback: (frame) {

            if (frame.body != null) {

              print(
                "TYPING RECEIVED: ${frame.body}",
              );

              onTyping(frame.body);
            }
          },
        );
      },
    ),
  );

  stompClient!.activate();
}

  

  void disconnect() {
    stompClient?.deactivate();
  }
}
