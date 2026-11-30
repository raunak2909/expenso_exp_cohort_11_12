import 'dart:async';

import 'package:expenso_exp_cohort_11_12/data/local/helper/pref_helper.dart';
import 'package:expenso_exp_cohort_11_12/domain/constants/app_constants.dart';
import 'package:expenso_exp_cohort_11_12/domain/constants/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 2), () async {

      String nextPage = AppRoutes.route_sign_up;

      /*SharedPreferences prefs = await SharedPreferences.getInstance();
      int uid = prefs.getInt(AppConstants.pref_user_id_key) ?? 0;*/

      int uid = PrefHelper.fetchUserId();

      if(uid>0){
        nextPage = AppRoutes.route_dashboard;
      }

      Navigator.pushReplacementNamed(context, nextPage);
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
