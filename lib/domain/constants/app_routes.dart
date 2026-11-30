import 'package:expenso_exp_cohort_11_12/ui/add_expense/add_expense_page.dart';
import 'package:expenso_exp_cohort_11_12/ui/dashboard/dashboard_page.dart';
import 'package:expenso_exp_cohort_11_12/ui/splash/splash_page.dart';
import 'package:expenso_exp_cohort_11_12/ui/user_onboard/login_page.dart';
import 'package:expenso_exp_cohort_11_12/ui/user_onboard/sign_up_page.dart';
import 'package:flutter/cupertino.dart';

class AppRoutes {

  static const String route_splash = "/";
  static const String route_login = "/login";
  static const String route_sign_up = "/signup";
  static const String route_dashboard = "/dashboard";
  static const String route_add_expense = "/add_expense";


  static Map<String, WidgetBuilder> routes = {
    route_splash : (context) => SplashPage(),
    route_login : (context) => LoginPage(),
    route_sign_up : (context) => SignUpPage(),
    route_dashboard : (context) => DashboardPage(),
    route_add_expense : (context) => AddExpensePage(),
  };

}