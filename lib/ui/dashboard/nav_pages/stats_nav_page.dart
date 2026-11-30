import 'package:flutter/material.dart';

class StatsNavPage extends StatelessWidget {
  const StatsNavPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Center(
        child: Text("Stats", style: TextStyle(
            fontSize: 43
        ),),
      ),
    );
  }
}
