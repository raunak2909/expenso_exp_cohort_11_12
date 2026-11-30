import 'package:flutter/material.dart';

class HomeNavPage extends StatelessWidget {
  const HomeNavPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade200,
      body: Center(
        child: Text("Home", style: TextStyle(
          fontSize: 43
        ),),
      ),
    );
  }
}
