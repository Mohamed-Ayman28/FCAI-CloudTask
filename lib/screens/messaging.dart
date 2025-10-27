import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class Messaging extends StatefulWidget {
  const Messaging({super.key});

  @override
  State<Messaging> createState() => _MessagingState();
}

class _MessagingState extends State<Messaging> {
  @override
  void initState() {
    super.initState();
    _initFCM();
    _foregroundMessageListener();
  }

  // Request permission + print token
  Future<void> _initFCM() async {
    NotificationSettings settings = await FirebaseMessaging.instance
        .requestPermission();

    debugPrint("User permission status: ${settings.authorizationStatus}");

    // Get FCM token
    String? myToken = await FirebaseMessaging.instance.getToken();
    debugPrint("========== FCM TOKEN ==========");
    debugPrint(myToken);
    debugPrint("================================");
  }

  void _foregroundMessageListener() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('Foreground message data: ${message.data}');

      if (message.notification != null) {
        debugPrint(
          ' Notification: ${message.notification!.title} - ${message.notification!.body}',
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        centerTitle: true,
        title: Text(
          "Messaging",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MaterialButton(
              onPressed: () async {
                await FirebaseMessaging.instance.subscribeToTopic('messages');
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Successfully Subscribed'),
                    action: SnackBarAction(label: 'OK', onPressed: () {}),
                  ),
                );
              },
              color: Colors.green,
              child: const Text("Subscribe topic"),
            ),
            const SizedBox(height: 10),
            MaterialButton(
              onPressed: () async {
                await FirebaseMessaging.instance.unsubscribeFromTopic(
                  'messages',
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Successfully Unsubscribed'),
                    action: SnackBarAction(label: 'OK', onPressed: () {}),
                  ),
                );
              },
              color: Colors.red,
              child: const Text("Unsubscribe topic"),
            ),
          ],
        ),
      ),
    );
  }
}
