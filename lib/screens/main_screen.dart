import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/app_theme.dart';
import 'home_dashboard.dart';
import 'profile_screen.dart';
import 'attendance_screen.dart';
import 'leave_management_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  String _currentView = 'Home';

  void _onItemTapped(String label) {
    setState(() {
      _currentView = label;
    });
    if (Navigator.canPop(context)) {
      Navigator.pop(context); // Close drawer if on mobile
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 900;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.eco, color: AppColors.olive),
            const SizedBox(width: 8),
            Text(
              'Kumar Agro',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.oliveDark,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.account_circle_outlined)),
          const SizedBox(width: 10),
        ],
      ),
      drawer: isMobile ? _buildDrawer() : null,
      body: Row(
        children: [
          if (!isMobile)
            Container(
              width: 240,
              decoration: const BoxDecoration(
                border: Border(right: BorderSide(color: AppColors.borderLight)),
                color: Colors.white,
              ),
              child: _buildDrawerContent(),
            ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: _buildContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: Colors.white,
      child: _buildDrawerContent(),
    );
  }

  Widget _buildDrawerContent() {
    return Column(
      children: [
        const SizedBox(height: 20),
        _buildNavItem('Home', FontAwesomeIcons.house, _currentView == 'Home'),
        _buildNavItem('Dashboard', FontAwesomeIcons.chartLine, _currentView == 'Dashboard'),
        _buildNavItem('Profile', FontAwesomeIcons.user, _currentView == 'Profile'),
        _buildNavItem('Attendance', FontAwesomeIcons.calendarCheck, _currentView == 'Attendance'),
        _buildNavItem('Leave Management', FontAwesomeIcons.calendarMinus, _currentView == 'Leave Management'),
        _buildNavItem('Salary Slip', FontAwesomeIcons.fileInvoiceDollar, _currentView == 'Salary Slip'),
        _buildNavItem('Recruitment', FontAwesomeIcons.userPlus, _currentView == 'Recruitment'),
        const Divider(height: 32, indent: 16, endIndent: 16),
        _buildNavItem('Admin Service', FontAwesomeIcons.gears, _currentView == 'Admin Service'),
        _buildNavItem('Helpdesk', FontAwesomeIcons.headset, _currentView == 'Helpdesk'),
      ],
    );
  }

  Widget _buildNavItem(String label, IconData icon, bool isActive) {
    return ListTile(
      leading: FaIcon(
        icon,
        size: 18,
        color: isActive ? AppColors.olive : AppColors.textSecondary,
      ),
      title: Text(
        label,
        style: TextStyle(
          color: isActive ? AppColors.olive : AppColors.textPrimary,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          fontSize: 14,
        ),
      ),
      selected: isActive,
      onTap: () => _onItemTapped(label),
      dense: true,
      visualDensity: VisualDensity.compact,
    );
  }

  Widget _buildContent() {
    switch (_currentView) {
      case 'Home':
        return const HomeDashboard();
      case 'Profile':
        return const ProfileScreen();
      case 'Attendance':
        return const AttendanceScreen();
      case 'Leave Management':
        return const LeaveManagementScreen();
      default:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 100),
              Text(
                '$_currentView Module',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text('This module is under development.'),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => _onItemTapped('Home'),
                child: const Text('Return to Home'),
              ),
            ],
          ),
        );
    }
  }
}
