import 'package:flutter/material.dart';
import 'pages/today_page.dart';
import 'pages/reports_page.dart';
import 'pages/balance_page.dart';
import 'pages/budget_page.dart';
import 'pages/more_page.dart';

class MainScreen extends StatefulWidget {
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 2;

  final List<Widget> _pages = [
    TodayPage(),
    ReportsPage(),
    EditBalancePage(),
    BudgetPage(),
    MorePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white60,
        backgroundColor: Colors.blueGrey.shade900,
        type: BottomNavigationBarType.fixed,
        
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.today),label: "اليوم"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "التقارير"),
          BottomNavigationBarItem(icon: Icon(Icons.scale), label: "الرصيد"),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: "الميزانية"),
          BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: "المزيد"),
        ],
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
