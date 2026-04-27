import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profileInfo = [
      {'label': 'Destination', 'value': 'Senior Software Engineer', 'icon': FontAwesomeIcons.briefcase},
      {'label': 'Department', 'value': 'Technology & Innovation', 'icon': FontAwesomeIcons.users},
      {'label': 'Location in the factory', 'value': 'Building A, 4th Floor', 'icon': FontAwesomeIcons.mapPin},
      {'label': 'Reporting manager', 'value': 'Johnathan Smith', 'icon': FontAwesomeIcons.userCheck},
      {'label': 'HOD', 'value': 'Dr. Michael Chen', 'icon': FontAwesomeIcons.userTie},
      {'label': 'Date of join', 'value': '15 Jan 2022', 'icon': FontAwesomeIcons.calendarDay},
      {'label': 'Blood group', 'value': 'O Positive', 'icon': FontAwesomeIcons.droplet},
      {'label': 'Date of birth', 'value': '28 Aug 1992', 'icon': FontAwesomeIcons.cakeCandles},
      {'label': 'Emp status', 'value': 'Permanent', 'icon': FontAwesomeIcons.idCard},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Profile Information',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: MediaQuery.of(context).size.width > 1200 ? 3 : (MediaQuery.of(context).size.width > 600 ? 2 : 1),
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            mainAxisExtent: 80,
          ),
          itemCount: profileInfo.length,
          itemBuilder: (context, index) {
            final info = profileInfo[index];
            return _ProfileField(
              label: info['label'] as String,
              value: info['value'] as String,
              icon: info['icon'] as IconData,
            );
          },
        ),
        const SizedBox(height: 32),
        TabBar(
          controller: _tabController,
          labelColor: AppColors.olive,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.olive,
          dividerColor: AppColors.borderLight,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          tabs: const [
            Tab(text: 'My Page'),
            Tab(text: 'Attendance'),
          ],
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 600,
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildMyPageContent(),
              const AttendanceCalendar(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMyPageContent() {
    return SingleChildScrollView(
      child: Wrap(
        spacing: 24,
        runSpacing: 24,
        children: [
          _buildInfoCard(
            title: 'Additional Personal Information',
            icon: FontAwesomeIcons.circleInfo,
            fields: [
              {'label': 'Secondary Mobile', 'value': '+1 (555) 987-6543'},
              {'label': 'Personal Email', 'value': 'john.dev.personal@gmail.com'},
              {'label': 'Permanent Address', 'value': '452 Enterprise Way, Tech City, CA'},
              {'label': 'Nationality', 'value': 'American'},
              {'label': 'Marital Status', 'value': 'Married'},
              {'label': 'Languages Known', 'value': 'English, Spanish, French'},
            ],
          ),
          _buildInfoCard(
            title: 'Additional Work Information',
            icon: FontAwesomeIcons.briefcase,
            fields: [
              {'label': 'Work Shift', 'value': 'General Shift (9 AM - 6 PM)'},
              {'label': 'Seat Number', 'value': 'FL4-WS-128'},
              {'label': 'Extension Number', 'value': '4592'},
              {'label': 'Probation End Date', 'value': '15 Jul 2022'},
              {'label': 'Previous Department', 'value': 'Product Support'},
              {'label': 'Employment Grade', 'value': 'M3 - Management'},
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({required String title, required IconData icon, required List<Map<String, String>> fields}) {
    double width = MediaQuery.of(context).size.width > 900 ? (MediaQuery.of(context).size.width - 240 - 72) / 2 : double.infinity;
    return Container(
      width: width,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              FaIcon(icon, size: 16, color: AppColors.olive),
              const SizedBox(width: 8),
              Text(
                title.toUpperCase(),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...fields.map((field) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  field['label']!.toUpperCase(),
                  style: const TextStyle(fontSize: 10, color: AppColors.textSecondary, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  field['value']!,
                  style: const TextStyle(fontSize: 14, color: AppColors.textPrimary, fontWeight: FontWeight.w600),
                ),
                if (fields.indexOf(field) != fields.length - 1)
                  const Divider(color: AppColors.offWhite, height: 24),
              ],
            ),
          )),
        ],
      ),
    );
  }
}

class _ProfileField extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _ProfileField({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.oliveLight,
              borderRadius: BorderRadius.circular(6),
            ),
            child: FaIcon(icon, size: 16, color: AppColors.olive),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label.toUpperCase(),
                  style: const TextStyle(fontSize: 10, color: AppColors.textSecondary, fontWeight: FontWeight.bold, letterSpacing: 1.1),
                ),
                Text(
                  value,
                  style: const TextStyle(fontSize: 13, color: AppColors.textPrimary, fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AttendanceCalendar extends StatelessWidget {
  const AttendanceCalendar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.oliveLight,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(Icons.calendar_month, color: AppColors.olive, size: 20),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('APRIL 2026', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                      Text('Attendance Log', style: TextStyle(fontSize: 10, color: AppColors.textSecondary, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  IconButton(onPressed: () {}, icon: const Icon(Icons.chevron_left)),
                  IconButton(onPressed: () {}, icon: const Icon(Icons.chevron_right)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildLegend(),
          const SizedBox(height: 24),
          _buildCalendarGrid(),
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return Wrap(
      spacing: 16,
      runSpacing: 8,
      children: [
        _legendItem('Present', AppColors.present),
        _legendItem('Absent', AppColors.absent),
        _legendItem('Holiday/Off', Colors.grey.shade100),
        _legendItem('Mis-punch', Colors.amber),
      ],
    );
  }

  Widget _legendItem(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2), border: Border.all(color: Colors.black12)),
        ),
        const SizedBox(width: 8),
        Text(label.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
      ],
    );
  }

  Widget _buildCalendarGrid() {
    final days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: days.map((d) => Expanded(
            child: Text(d.toUpperCase(), textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textSecondary, letterSpacing: 1.5)),
          )).toList(),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: 35, // 5 weeks
          itemBuilder: (context, index) {
            int day = index - 2; // Assuming month starts on Wednesday
            if (day < 1 || day > 30) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade50.withValues(alpha: 0.3),
                  border: Border.all(color: Colors.grey.shade100, style: BorderStyle.none), // dashed border not easy in flutter without pkg
                  borderRadius: BorderRadius.circular(8),
                ),
              );
            }

            Color statusColor = AppColors.present.withValues(alpha: 0.4);
            if ([5, 12, 19, 26].contains(day)) statusColor = Colors.grey.shade100;
            if ([3, 15, 22].contains(day)) statusColor = AppColors.absent.withValues(alpha: 0.4);
            
            bool hasMisPunch = [8, 15, 20].contains(day);

            return Stack(
              children: [
                Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: statusColor,
                    border: Border.all(color: Colors.black12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text('$day', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                ),
                if (hasMisPunch)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.only(topRight: Radius.circular(8), bottomLeft: Radius.circular(8)),
                      ),
                      child: const Icon(Icons.warning, size: 8, color: Colors.white),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
