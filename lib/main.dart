import 'package:expenso_exp_cohort_11_12/data/local/helper/db_helper.dart';
import 'package:expenso_exp_cohort_11_12/data/local/helper/pref_helper.dart';
import 'package:expenso_exp_cohort_11_12/domain/constants/app_routes.dart';
import 'package:expenso_exp_cohort_11_12/ui/dashboard/bloc/exp_bloc.dart';
import 'package:expenso_exp_cohort_11_12/ui/user_onboard/bloc/user_bloc.dart';
import 'package:expenso_exp_cohort_11_12/ui/user_onboard/sign_up_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefHelper.initPrefs();
  runApp(
    MultiBlocProvider(providers: [
      BlocProvider(
        create: (context) => UserBloc(dbHelper: DbHelper.getInstance()),
      ),
      BlocProvider(
        create: (context) => ExpenseBloc(
          dbHelper: DbHelper.getInstance()
        )
      )
    ], child: MyApp())
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      initialRoute: AppRoutes.route_splash,
      routes: AppRoutes.routes,
    );
  }
}
