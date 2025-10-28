import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:personal_finance/feature/home/presentation/screens/home_page.dart';
import 'package:personal_finance/main.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  _navigateToHome() async {
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade900,
      body: Center(
        child: Column(
          children: [
            Lottie.asset(
              'assets/lottie_animations/rocket_lottiefile.json',
              width: 250,
              height: 250,
              fit: BoxFit.fill,
              repeat: true,
            ),
            const SizedBox(height: 20),
            const Text(
              'Finance',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
