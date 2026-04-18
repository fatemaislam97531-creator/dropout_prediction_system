import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';
import '../models/student_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static final StudentModel _student = StudentModel.empty();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: const Text('Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      drawer: const AppDrawer(currentRoute: '/profile'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile header
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: AppTheme.primarySurface,
                    child: Text(
                      _student.name.split(' ').map((w) => w[0]).take(2).join(),
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.primary),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _student.name,
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${_student.department}  •  Semester ${_student.semester}',
                    style: const TextStyle(
                        fontSize: 13, color: AppTheme.textSecondary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _student.studentId,
                    style: const TextStyle(
                        fontSize: 12, color: AppTheme.textHint),
                  ),
                  const SizedBox(height: 16),
                  // Status badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppTheme.primarySurface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'On Track',
                      style: TextStyle(
                          color: AppTheme.primary,
                          fontWeight: FontWeight.w600,
                          fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Academic Summary
                  const SectionHeader(title: 'Academic Summary'),
                  const SizedBox(height: 12),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.7,
                    children: [
                      MetricTile(
                        label: 'CGPA',
                        value: _student.cgpa.toStringAsFixed(1),
                        icon: Icons.school_outlined,
                        color: AppTheme.primary,
                      ),
                      MetricTile(
                        label: 'Attendance',
                        value:
                            '${_student.attendanceRate.toStringAsFixed(0)}%',
                        icon: Icons.event_available_outlined,
                        color: AppTheme.accent,
                      ),
                      MetricTile(
                        label: 'Study Hours',
                        value:
                            '${_student.studyHoursPerDay.toStringAsFixed(1)}h',
                        icon: Icons.menu_book_outlined,
                        color: AppTheme.warning,
                      ),
                      MetricTile(
                        label: 'Semester',
                        value: '${_student.semester}',
                        icon: Icons.calendar_today_outlined,
                        color: AppTheme.neutral,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Personal details
                  const SectionHeader(title: 'Personal Details'),
                  const SizedBox(height: 12),
                  InfoCard(
                    child: Column(
                      children: [
                        _ProfileRow('Age', '${_student.age} years'),
                        const Divider(height: 16),
                        _ProfileRow('Gender', _student.gender),
                        const Divider(height: 16),
                        _ProfileRow(
                            'Department', _student.department),
                        const Divider(height: 16),
                        _ProfileRow('Family Income',
                            _student.familyIncome),
                        const Divider(height: 16),
                        _ProfileRow('Parental Education',
                            _student.parentalEducation),
                        const Divider(height: 16),
                        _ProfileRow('Scholarship',
                            _student.scholarship ? 'Yes' : 'No'),
                        const Divider(height: 16),
                        _ProfileRow('Internet Access',
                            _student.internetAccess ? 'Yes' : 'No'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Account options
                  const SectionHeader(title: 'Account'),
                  const SizedBox(height: 12),
                  _SettingsRow(
                    icon: Icons.edit_outlined,
                    label: 'Edit Profile',
                    onTap: () {},
                  ),
                  _SettingsRow(
                    icon: Icons.notifications_outlined,
                    label: 'Notification Preferences',
                    onTap: () {},
                  ),
                  _SettingsRow(
                    icon: Icons.privacy_tip_outlined,
                    label: 'Privacy Policy',
                    onTap: () {},
                  ),
                  const SizedBox(height: 8),
                  _SettingsRow(
                    icon: Icons.logout_rounded,
                    label: 'Logout',
                    color: AppTheme.warning,
                    onTap: () => Navigator.of(context)
                        .pushNamedAndRemoveUntil(
                            '/welcome', (route) => false),
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: Text(
                      'EarlyAlert v1.0  •  Academic Support System',
                      style: TextStyle(
                          fontSize: 11, color: Colors.grey.shade400),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  final String label;
  final String value;
  const _ProfileRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 13, color: AppTheme.textSecondary)),
        Text(value,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary)),
      ],
    );
  }
}

class _SettingsRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  final VoidCallback onTap;

  const _SettingsRow(
      {required this.icon,
      required this.label,
      required this.onTap,
      this.color});

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppTheme.textPrimary;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppTheme.divider),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: c),
            const SizedBox(width: 12),
            Expanded(
                child: Text(label,
                    style: TextStyle(
                        fontSize: 14,
                        color: c,
                        fontWeight: FontWeight.w500))),
            Icon(Icons.chevron_right_rounded,
                size: 18, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}
