import 'package:flutter/material.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/icons/ic_app_logo.png"),
            SizedBox(height: 11),
            Text(
              "Expenso",
              style: TextStyle(fontSize: 65, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
