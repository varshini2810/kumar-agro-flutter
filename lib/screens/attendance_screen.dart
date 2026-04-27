import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Attendance',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                ),
                Text(
                  'Monitor your daily presence and punch records.',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.borderLight),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Row(
                children: [
                  Icon(Icons.chevron_left, size: 18, color: AppColors.textSecondary),
                  SizedBox(width: 12),
                  Icon(Icons.calendar_month, size: 16, color: AppColors.olive),
                  SizedBox(width: 8),
                  Text('March 2026', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  SizedBox(width: 12),
                  Icon(Icons.chevron_right, size: 18, color: AppColors.textSecondary),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        _buildSummaryGrid(context),
        const SizedBox(height: 32),
        _buildCalendarView(),
        const SizedBox(height: 32),
        _buildLegend(),
      ],
    );
  }

  Widget _buildSummaryGrid(BuildContext context) {
    final summaries = [
      {'label': 'Total Working Days', 'count': '22'},
      {'label': 'Days Present', 'count': '18'},
      {'label': 'Days Absent', 'count': '2'},
      {'label': 'Mis-punch Count', 'count': '2'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: MediaQuery.of(context).size.width > 900 ? 4 : 2,
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
        mainAxisExtent: 100,
      ),
      itemCount: summaries.length,
      itemBuilder: (context, index) {
        final item = summaries[index];
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppColors.borderLight),
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 4, offset: const Offset(0, 2)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(item['label']!.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textSecondary, letterSpacing: 1.2)),
              const SizedBox(height: 4),
              Text(item['count']!, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCalendarView() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade50.withValues(alpha: 0.5),
              border: const Border(bottom: BorderSide(color: AppColors.borderLight)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: ['SUN', 'MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT'].map((d) => Expanded(
                child: Text(d, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textSecondary, letterSpacing: 1.5)),
              )).toList(),
            ),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisExtent: 100,
            ),
            itemCount: 35,
            itemBuilder: (context, index) {
              int day = index + 1;
              if (day > 31) return Container(decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade50)));
              
              String status = 'present';
              if ([7, 14, 21, 28].contains(day)) {
                status = 'holiday';
              } else if ([10, 22].contains(day)) {
                status = 'absent';
              } else if ([4, 18].contains(day)) {
                status = 'mis-punch';
              }

              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: status == 'mis-punch' ? Colors.orange.shade50.withValues(alpha: 0.3) : Colors.white,
                  border: Border.all(color: status == 'mis-punch' ? Colors.orange.shade200 : Colors.grey.shade50),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      day < 10 ? '0$day' : '$day',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: status == 'holiday' ? Colors.grey.shade300 : AppColors.textPrimary,
                      ),
                    ),
                    Row(
                      children: [
                        _statusIcon(status),
                        const SizedBox(width: 4),
                        Text(
                          status.toUpperCase(),
                          style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: _statusColor(status)),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _statusIcon(String status) {
    switch (status) {
      case 'present': return const CircleAvatar(radius: 3, backgroundColor: AppColors.olive);
      case 'absent': return const CircleAvatar(radius: 3, backgroundColor: Colors.red);
      case 'holiday': return const CircleAvatar(radius: 3, backgroundColor: Colors.grey);
      case 'mis-punch': return const Icon(Icons.error, size: 10, color: Colors.orange);
      default: return const SizedBox();
    }
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'present': return AppColors.olive;
      case 'absent': return Colors.red;
      case 'holiday': return Colors.grey.shade400;
      case 'mis-punch': return Colors.orange;
      default: return AppColors.textSecondary;
    }
  }

  Widget _buildLegend() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Wrap(
        spacing: 32,
        runSpacing: 16,
        children: [
          const Text('LEGEND', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textSecondary, letterSpacing: 2)),
          _legendItem('Present', AppColors.olive),
          _legendItem('Absent', Colors.red),
          _legendItem('Holiday', Colors.grey.shade300),
          _legendItem('Mis-punch', Colors.orange, isIcon: true),
        ],
      ),
    );
  }

  Widget _legendItem(String label, Color color, {bool isIcon = false}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isIcon)
          Icon(Icons.error, size: 14, color: color)
        else
          Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
