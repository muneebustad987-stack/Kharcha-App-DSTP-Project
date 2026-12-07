import 'package:flutter/material.dart';

import 'package:my_kharcha/constants/app_colors_ext.dart';
import 'package:my_kharcha/veiws/Add_expense_screen.dart';
import 'package:my_kharcha/veiws/HomeScreen.dart';
import 'package:my_kharcha/veiws/expenses_screen.dart';
import 'package:my_kharcha/veiws/setting_screen.dart';
import 'package:my_kharcha/veiws/summary_screen.dart';

import 'open_map.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _screens = [
    HomeScreen(),
    ExpensesScreen(),
    SummaryScreen(),
    SettingScreen(),
    OpenMap(),
  ];
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.appBg,
      body: _screens[currentIndex],
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewPadding.bottom,
        ),
        color: context.colors.bottomNavBarBg,
        child: Padding(
          padding:  EdgeInsets.only(top: 8.0, bottom: 10.0),
          child: Row(
            children: [
              navbarItem(label: 'Home', index: 0, navBarIcon: Icons.home),
              navbarItem(label: 'Expenses', index: 1, navBarIcon: Icons.list),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>  AddExpenseScreen(),
                    ),
                  );
                },
                child: Container(
                  height: 40,
                  width: 40,
                  decoration:  BoxDecoration(
                    color: context.colors.greenBg,
                    shape: BoxShape.circle,
                  ),
                  child:  Icon(
                    Icons.add,
                    color: context.colors.bottomNavBarBg,
                  ),
                ),
              ),
              navbarItem(
                label: 'Summary',
                index: 2,
                navBarIcon: Icons.bar_chart,
              ),
              navbarItem(label: 'Settings', index: 3, navBarIcon: Icons.tune),
              navbarItem(
                label: 'Map',
                index: 4,
                navBarIcon: Icons.public,
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget navbarItem({
    required String label,
    required int index,
    required IconData navBarIcon,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          currentIndex = index;
          setState(() {});
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              navBarIcon,
              size: 26,
              color: currentIndex == index
                  ? context.colors.greenBg
                  : context.colors.blackTxt,
            ),
            Text(
              label,
              style: TextStyle(
                color: currentIndex == index
                    ? context.colors.greenBg
                    : context.colors.blackTxt,
                fontSize: 12,
                fontWeight: currentIndex == index
                    ? FontWeight.w700
                    : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
