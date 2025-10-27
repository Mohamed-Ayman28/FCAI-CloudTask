import 'package:flutter/material.dart';
import 'package:lab_task/screens/home_screen.dart';
import 'package:splash_view/source/presentation/pages/pages.dart';
import 'package:splash_view/splash_view.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SplashView(
        title: Text(
          "FCAI CloudTask",
          style: TextStyle(
            fontSize: 40,
            color: Colors.deepPurple,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: Colors.white,
        done: Done(HomeScreen()),
      ),
    );
  }
}
