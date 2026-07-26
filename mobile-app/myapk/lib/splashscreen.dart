import 'package:another_flutter_splash_screen/another_flutter_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:myapk/homepage.dart';

class MySplash extends StatefulWidget {
  const MySplash({super.key});

  @override
  State<MySplash> createState() => _MySplashState();
}

class _MySplashState extends State<MySplash> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FlutterSplashScreen(
      duration: const Duration(milliseconds: 3000),
      nextScreen: MyHomePage(),
      backgroundColor: Colors.white,
      splashScreenBody: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: 100,
            ),
            const Text(
              "مرحبا بك في تطبيق كــشــف",
              style: TextStyle(color: Colors.green, fontSize: 25, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            SizedBox(
              width: 350,
              child: Image.asset('images/2.jpg'),
            ),
            const Spacer(),
            const Text(
              "جامعة الشهيد حمه لخضر - الوادي",
              style: TextStyle(color: Colors.deepOrange, fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 100,
            ),
          ],
        ),
      ),
    );
  }
}