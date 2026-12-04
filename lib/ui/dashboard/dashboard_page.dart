import 'package:expenso_exp_cohort_11_12/domain/constants/app_routes.dart';
import 'package:expenso_exp_cohort_11_12/ui/dashboard/bloc/exp_bloc.dart';
import 'package:expenso_exp_cohort_11_12/ui/dashboard/bloc/exp_event.dart';
import 'package:expenso_exp_cohort_11_12/ui/dashboard/nav_pages/home_nav_page.dart';
import 'package:expenso_exp_cohort_11_12/ui/dashboard/nav_pages/stats_nav_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DashboardPage extends StatefulWidget {
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedNavPageIndex = 0;

  List<Widget> mNavPage = [
    HomeNavPage(),
    StatsNavPage(),
    HomeNavPage(),
    HomeNavPage(),
    StatsNavPage(),
  ];

  @override
  void initState() {
    super.initState();
    context.read<ExpenseBloc>().add(FetchInitialExpenseEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: mNavPage[selectedNavPageIndex],
      bottomNavigationBar: BottomNavigationBar(
        elevation: 21,
        currentIndex: selectedNavPageIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (value){
          if(value==2){
            Navigator.pushNamed(context, AppRoutes.route_add_expense);
          } else {
            selectedNavPageIndex = value;
            setState((){});
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined, color: Colors.grey, size: 28),
            label: "",
            activeIcon: Icon(
              Icons.home_filled,
              color: Color(0xffE88BBC),
              size: 28,
            ),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart, color: Colors.grey, size: 28,),
            label: "",
            activeIcon: Icon(
              Icons.bar_chart,
              color: Color(0xffE88BBC),
              size: 28,
            ),
          ),
          BottomNavigationBarItem(
            icon: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Color(0xffE88BBC)
              ),
              child: Center(
                child: Icon(Icons.add, color: Colors.white,),
              ),
            ),
            label: ""
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.notifications_none_outlined,
              color: Colors.grey,
              size: 28,
            ),
            label: "",
            activeIcon: Icon(
              Icons.notifications_sharp,
              color: Color(0xffE88BBC),
              size: 28,
            ),
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.account_circle_outlined,
              color: Colors.grey,
              size: 28,
            ),
            label: "",
            activeIcon: Icon(
              Icons.account_circle,
              color: Color(0xffE88BBC),
              size: 28,
            ),
          ),
        ],
      ),
    );
  }
}
