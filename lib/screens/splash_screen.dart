/// Splash / Welcome screen that navigates to Home after a short delay.
/// Uses Future.delayed and Navigator.pushReplacementNamed('/home').
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.account_balance_wallet, size: 72),
            SizedBox(height: 12),
            Text('Smart Budget Tracker Lite', style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
