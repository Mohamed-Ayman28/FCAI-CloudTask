import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:lab_task/screens/addgroup_screen.dart';
import 'package:lab_task/screens/getGroups_screen.dart';
import 'package:lab_task/screens/home_screen.dart';
import 'package:lab_task/screens/messaging.dart';

import 'firebase_options.dart';

/// Handle background messages
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
      routes: {
        '/addGroup': (context) => const AddgroupScreen(),
        '/getGroup': (context) => const GetgroupsScreen(),
        '/Home': (context) => const HomeScreen(),
        '/messaging': (context) => const Messaging(),
      },
    );
  }
}
