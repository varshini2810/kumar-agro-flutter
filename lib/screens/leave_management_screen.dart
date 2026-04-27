import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class LeaveManagementScreen extends StatelessWidget {
  const LeaveManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'LEAVE MANAGEMENT',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary, letterSpacing: 1.5),
        ),
        const Text(
          'Monitor your leave balances and track your upcoming leave requests.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 48),
        
        _buildSectionHeader('Leave Balance Summary'),
        const SizedBox(height: 24),
        _buildBalanceGrid(context),
        
        const SizedBox(height: 48),
        _buildSectionHeader('Quick Actions'),
        const SizedBox(height: 24),
        _buildQuickActions(),
        
        const SizedBox(height: 48),
        _buildSectionHeader('Recent Leave Activity'),
        const SizedBox(height: 24),
        _buildActivityTable(),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      children: [
        Container(width: 4, height: 24, decoration: BoxDecoration(color: AppColors.olive, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 12),
        Text(title.toUpperCase(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2, color: AppColors.textPrimary)),
      ],
    );
  }

  Widget _buildBalanceGrid(BuildContext context) {
    final balances = [
      {'type': 'Casual Leave', 'total': 12, 'used': 4, 'remaining': 8},
      {'type': 'Sick Leave', 'total': 10, 'used': 2, 'remaining': 8},
      {'type': 'Earned Leave', 'total': 24, 'used': 10, 'remaining': 14},
      {'type': 'Optional Leave', 'total': 2, 'used': 1, 'remaining': 1},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: MediaQuery.of(context).size.width > 1200 ? 4 : (MediaQuery.of(context).size.width > 600 ? 2 : 1),
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
        mainAxisExtent: 160,
      ),
      itemCount: balances.length,
      itemBuilder: (context, index) {
        final item = balances[index];
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppColors.borderLight),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(item['type']!.toString().toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textSecondary, letterSpacing: 1.2)),
                  const Icon(Icons.calendar_today, size: 14, color: AppColors.olive),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(item['remaining']!.toString(), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  const SizedBox(width: 8),
                  const Padding(
                    padding: EdgeInsets.only(bottom: 4),
                    child: Text('DAYS LEFT', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.grey)),
                  ),
                ],
              ),
              const Divider(color: AppColors.offWhite, height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _balanceStat('Total', item['total']!.toString(), AppColors.textPrimary),
                  _balanceStat('Used', item['used']!.toString(), AppColors.olive),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _balanceStat(String label, String value, Color valueColor) {
    return Row(
      children: [
        Text('$label: ', style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
        Text(value, style: TextStyle(fontSize: 10, color: valueColor, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildQuickActions() {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        _actionButton('Apply Leave', Icons.add, true),
        _actionButton('View Leave History', Icons.list, false),
        _actionButton('Leave Calendar', Icons.calendar_month, false),
      ],
    );
  }

  Widget _actionButton(String label, IconData icon, bool isPrimary) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 18),
      label: Text(label.toUpperCase(), style: const TextStyle(letterSpacing: 1.2)),
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary ? AppColors.olive : Colors.white,
        foregroundColor: isPrimary ? Colors.white : AppColors.olive,
        side: isPrimary ? null : const BorderSide(color: AppColors.olive),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      ),
    );
  }

  Widget _buildActivityTable() {
    final activities = [
      {'date': 'Apr 10 - Apr 12', 'type': 'Casual Leave', 'duration': '3 Days', 'status': 'Approved'},
      {'date': 'Apr 05 - Apr 05', 'type': 'Sick Leave', 'duration': '1 Day', 'status': 'Approved'},
      {'date': 'May 15 - May 17', 'type': 'Earned Leave', 'duration': '3 Days', 'status': 'Pending'},
      {'date': 'Mar 12 - Mar 12', 'type': 'Optional Leave', 'duration': '1 Day', 'status': 'Rejected'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          _tableHeader(),
          ...activities.map((a) => _tableRow(a)),
          Container(
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.grey.shade50.withValues(alpha: 0.5),
              border: const Border(top: BorderSide(color: AppColors.borderLight)),
            ),
            child: TextButton(
              onPressed: () {},
              child: const Text('VIEW FULL HISTORY REPORT', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.olive, letterSpacing: 1.5)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tableHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50.withValues(alpha: 0.5),
        border: const Border(bottom: BorderSide(color: AppColors.borderLight)),
      ),
      child: const Row(
        children: [
          Expanded(child: Text('DATE RANGE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.5))),
          Expanded(child: Text('LEAVE TYPE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.5))),
          Expanded(child: Text('DURATION', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.5))),
          Expanded(child: Text('STATUS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.5))),
          SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _tableRow(Map<String, String> activity) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.offWhite))),
      child: Row(
        children: [
          Expanded(child: Text(activity['date']!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary))),
          Expanded(child: Text(activity['type']!, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary))),
          Expanded(child: Text(activity['duration']!.toUpperCase(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary))),
          Expanded(child: _statusBadge(activity['status']!)),
          const Icon(Icons.more_vert, size: 18, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _statusBadge(String status) {
    Color bg = Colors.grey.shade50;
    Color text = Colors.grey;
    IconData icon = Icons.info;

    if (status == 'Approved') {
      bg = const Color(0xFFF0FDF4);
      text = const Color(0xFF16A34A);
      icon = Icons.check_circle;
    } else if (status == 'Pending') {
      bg = const Color(0xFFFFF7ED);
      text = const Color(0xFFEA580C);
      icon = Icons.access_time;
    } else if (status == 'Rejected') {
      bg = const Color(0xFFFEF2F2);
      text = const Color(0xFFDC2626);
      icon = Icons.cancel;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(100), border: Border.all(color: text.withValues(alpha: 0.1))),
          child: Row(
            children: [
              Icon(icon, size: 12, color: text),
              const SizedBox(width: 6),
              Text(status.toUpperCase(), style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: text, letterSpacing: 1.1)),
            ],
          ),
        ),
      ],
    );
  }
}
