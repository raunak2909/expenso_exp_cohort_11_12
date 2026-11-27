import 'dart:async';

import 'package:expenso_exp_cohort_11_12/domain/constants/app_routes.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 2), (){
      Navigator.pushReplacementNamed(context, AppRoutes.route_sign_up);
    });
  }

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
