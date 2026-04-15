import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'report_page.dart';
import 'summary_page.dart';
import 'login_page.dart';

class BottomNavWrapper extends StatefulWidget {
  final int currentIndex;
  const BottomNavWrapper({super.key, this.currentIndex = 0});

  @override
  State<BottomNavWrapper> createState() => _BottomNavWrapperState();
}

class _BottomNavWrapperState extends State<BottomNavWrapper> {
  late int _currentIndex;

  final List<Widget> _pages = [
    const DashboardContent(),
    const ReportPage(),
    const SummaryPage(),
    const LoginPage(),
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.currentIndex;
  }

  void _onTabTapped(int index) {
    if (index == 3) {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    } else {
      setState(() {
        _currentIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        onTap: _onTabTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard, color: Colors.blue),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.insert_chart, color: Colors.green),
            label: 'Report',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics, color: Colors.orange),
            label: 'Summary',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.logout, color: Colors.red),
            label: 'Logout',
          ),
        ],
      ),
    );
  }
}
