import 'package:firebase_messaging/firebase_messaging.dart';

class FCMService {
  final _messaging = FirebaseMessaging.instance;

  Future<void> init() async {
    await _messaging.requestPermission();

    final token = await _messaging.getToken();
    print("FCM Token: $token");
  }

  /// Foreground listener
  void listenForeground(Function(RemoteMessage message) onMessage) {
    FirebaseMessaging.onMessage.listen(onMessage);
  }

  /// App opened from notification
  void listenOpenedApp(Function(RemoteMessage message) onMessage) {
    FirebaseMessaging.onMessageOpenedApp.listen(onMessage);
  }
}