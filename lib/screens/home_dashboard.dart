import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/app_theme.dart';

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = [
      {'label': 'Profile', 'icon': FontAwesomeIcons.solidUser, 'id': 'btn-profile'},
      {'label': 'Salary Slip', 'icon': FontAwesomeIcons.fileInvoiceDollar, 'id': 'btn-salary'},
      {'label': 'Attendance', 'icon': FontAwesomeIcons.calendarCheck, 'id': 'btn-attendance'},
      {'label': 'Directory', 'icon': FontAwesomeIcons.addressBook, 'id': 'btn-directory'},
      {'label': 'Knowbase', 'icon': FontAwesomeIcons.bookOpen, 'id': 'btn-knowbase'},
      {'label': 'ESS Portal', 'icon': FontAwesomeIcons.userGear, 'id': 'btn-ess'},
      {'label': 'Dashboard', 'icon': FontAwesomeIcons.chartLine, 'id': 'btn-dashboard'},
      {'label': 'General Details', 'icon': FontAwesomeIcons.gear, 'id': 'btn-general'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Welcome Back',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Quick access to enterprise resources and personal services.',
          style: TextStyle(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 32),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: MediaQuery.of(context).size.width > 1200 ? 4 : (MediaQuery.of(context).size.width > 600 ? 2 : 1),
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
            childAspectRatio: 1.2,
          ),
          itemCount: actions.length,
          itemBuilder: (context, index) {
            final action = actions[index];
            return _DashboardButton(
              label: action['label'] as String,
              icon: action['icon'] as IconData,
              id: action['id'] as String,
              onTap: () {
                // In a real app, we'd use a provider or callback to change the view
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Navigating to ${action['label']}')),
                );
              },
            );
          },
        ),
      ],
    );
  }
}

class _DashboardButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final String id;
  final VoidCallback onTap;

  const _DashboardButton({
    required this.label,
    required this.icon,
    required this.id,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.borderLight),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(
              icon,
              size: 36,
              color: AppColors.olive.withValues(alpha: 0.6),
            ),
            const SizedBox(height: 20),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
