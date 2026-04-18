import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/logo_widget.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _selectedIndex = 0;

  final List<_SidebarItem> _sidebarItems = const [
    _SidebarItem(icon: Icons.dashboard_outlined, label: 'Overview'),
    _SidebarItem(icon: Icons.people_outline, label: 'Students'),
    _SidebarItem(icon: Icons.bar_chart_outlined, label: 'Reports'),
    _SidebarItem(icon: Icons.settings_outlined, label: 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.menu_rounded, size: 22),
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),
        title: const AppBarLogo(),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded, size: 22),
            onPressed: () {},
          ),
          const Padding(
            padding: EdgeInsets.only(right: 14),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: AppTheme.primarySurface,
              child: Icon(Icons.person_outline, size: 18, color: AppTheme.primary),
            ),
          ),
        ],
      ),
      drawer: _buildDrawer(),
      body: _buildBody(),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      width: 220,
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            // Admin info header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: AppTheme.primarySurface,
                    child: Icon(Icons.admin_panel_settings_outlined,
                        size: 22, color: AppTheme.primary),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Admin Panel',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        Text(
                          'admin@earlyalert.edu',
                          style: TextStyle(
                              fontSize: 11, color: AppTheme.textSecondary),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            const SizedBox(height: 8),

            // Nav items
            ...List.generate(_sidebarItems.length, (i) {
              final item = _sidebarItems[i];
              final isSelected = _selectedIndex == i;
              return _DrawerNavItem(
                icon: item.icon,
                label: item.label,
                isSelected: isSelected,
                onTap: () {
                  setState(() => _selectedIndex = i);
                  Navigator.pop(context);
                },
              );
            }),

            const Spacer(),
            const Divider(height: 1),
            _DrawerNavItem(
              icon: Icons.logout_rounded,
              label: 'Sign Out',
              isSelected: false,
              isDestructive: true,
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamedAndRemoveUntil(
                    context, '/welcome', (route) => false);
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return _OverviewTab();
      case 1:
        return _StudentsTab();
      case 2:
        return _ReportsTab();
      case 3:
        return _SettingsTab();
      default:
        return _OverviewTab();
    }
  }
}

// ─── Drawer Nav Item ──────────────────────────────────────────────────────────

class _DrawerNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final bool isDestructive;
  final VoidCallback onTap;

  const _DrawerNavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDestructive
        ? AppTheme.warning
        : isSelected
            ? AppTheme.primary
            : AppTheme.textSecondary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primarySurface : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, size: 19, color: color),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Overview Tab ─────────────────────────────────────────────────────────────

class _OverviewTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Overview',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Here\'s what\'s happening today',
            style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
          ),
          SizedBox(height: 20),

          // Stat cards row
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  label: 'Total Students',
                  value: '248',
                  icon: Icons.people_outline,
                  color: AppTheme.primary,
                  bg: AppTheme.primarySurface,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  label: 'At Risk',
                  value: '34',
                  icon: Icons.warning_amber_outlined,
                  color: AppTheme.warning,
                  bg: AppTheme.warningLight,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  label: 'Assessments',
                  value: '192',
                  icon: Icons.assignment_outlined,
                  color: AppTheme.accent,
                  bg: AppTheme.accentLight,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  label: 'Passing Rate',
                  value: '86%',
                  icon: Icons.trending_up_rounded,
                  color: AppTheme.success,
                  bg: AppTheme.successLight,
                ),
              ),
            ],
          ),

          SizedBox(height: 24),
          Text(
            'Recent Activity',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          SizedBox(height: 12),

          _ActivityItem(
            name: 'Sarah Ahmed',
            detail: 'Completed risk assessment — High Risk',
            time: '2m ago',
            color: AppTheme.warning,
            icon: Icons.warning_amber_outlined,
          ),
          _ActivityItem(
            name: 'James Karim',
            detail: 'Signed up as new student',
            time: '18m ago',
            color: AppTheme.primary,
            icon: Icons.person_add_outlined,
          ),
          _ActivityItem(
            name: 'Nadia Islam',
            detail: 'Assessment result: Low Risk',
            time: '1h ago',
            color: AppTheme.success,
            icon: Icons.check_circle_outline,
          ),
          _ActivityItem(
            name: 'Rafiq Hasan',
            detail: 'Viewed guidance resources',
            time: '3h ago',
            color: AppTheme.accent,
            icon: Icons.menu_book_outlined,
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final Color bg;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration:
                BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(
                  fontSize: 12, color: AppTheme.textSecondary)),
        ],
      ),
    );
  }
}

class _ActivityItem extends StatelessWidget {
  final String name;
  final String detail;
  final String time;
  final Color color;
  final IconData icon;

  const _ActivityItem({
    required this.name,
    required this.detail,
    required this.time,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.divider),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary)),
                const SizedBox(height: 2),
                Text(detail,
                    style: const TextStyle(
                        fontSize: 12, color: AppTheme.textSecondary)),
              ],
            ),
          ),
          Text(time,
              style: const TextStyle(
                  fontSize: 11, color: AppTheme.textHint)),
        ],
      ),
    );
  }
}

// ─── Students Tab ─────────────────────────────────────────────────────────────

class _StudentsTab extends StatelessWidget {
  final _students = const [
    {'name': 'Sarah Ahmed', 'email': 'sarah@edu.com', 'risk': 'High', 'status': 'Active'},
    {'name': 'James Karim', 'email': 'james@edu.com', 'risk': 'Low', 'status': 'Active'},
    {'name': 'Nadia Islam', 'email': 'nadia@edu.com', 'risk': 'Low', 'status': 'Active'},
    {'name': 'Rafiq Hasan', 'email': 'rafiq@edu.com', 'risk': 'Medium', 'status': 'Active'},
    {'name': 'Lina Chowdhury', 'email': 'lina@edu.com', 'risk': 'High', 'status': 'Inactive'},
  ];

  Color _riskColor(String risk) {
    switch (risk) {
      case 'High':
        return AppTheme.warning;
      case 'Medium':
        return const Color(0xFFF9A825);
      default:
        return AppTheme.success;
    }
  }

  Color _riskBg(String risk) {
    switch (risk) {
      case 'High':
        return AppTheme.warningLight;
      case 'Medium':
        return const Color(0xFFFFF8E1);
      default:
        return AppTheme.successLight;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 20, 20, 12),
          child: Text(
            'Students',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _students.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, i) {
              final s = _students[i];
              return Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.divider),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: AppTheme.primarySurface,
                      child: Text(
                        s['name']![0],
                        style: const TextStyle(
                            color: AppTheme.primary,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s['name']!,
                              style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.textPrimary)),
                          const SizedBox(height: 2),
                          Text(s['email']!,
                              style: const TextStyle(
                                  fontSize: 12, color: AppTheme.textSecondary)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _riskBg(s['risk']!),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        s['risk']!,
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: _riskColor(s['risk']!)),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ─── Reports Tab ──────────────────────────────────────────────────────────────

class _ReportsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Reports',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary)),
          SizedBox(height: 4),
          Text('Performance summaries & analytics',
              style: TextStyle(fontSize: 13, color: AppTheme.textSecondary)),
          SizedBox(height: 20),
          _ReportCard(
            title: 'Risk Distribution',
            subtitle: 'High: 14%  ·  Medium: 22%  ·  Low: 64%',
            icon: Icons.pie_chart_outline,
            color: AppTheme.primary,
          ),
          SizedBox(height: 12),
          _ReportCard(
            title: 'Monthly Assessments',
            subtitle: '192 assessments completed this month',
            icon: Icons.bar_chart_rounded,
            color: AppTheme.accent,
          ),
          SizedBox(height: 12),
          _ReportCard(
            title: 'Intervention Success',
            subtitle: '78% of flagged students improved last semester',
            icon: Icons.trending_up_rounded,
            color: AppTheme.success,
          ),
        ],
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _ReportCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.divider),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 22, color: color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary)),
                const SizedBox(height: 3),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 12, color: AppTheme.textSecondary)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded,
              size: 20, color: AppTheme.textHint),
        ],
      ),
    );
  }
}

// ─── Settings Tab ─────────────────────────────────────────────────────────────

class _SettingsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Settings',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary)),
          const SizedBox(height: 20),
          _SettingsTile(
              icon: Icons.person_outline,
              label: 'Admin Profile',
              onTap: () {}),
          _SettingsTile(
              icon: Icons.notifications_none_outlined,
              label: 'Notifications',
              onTap: () {}),
          _SettingsTile(
              icon: Icons.lock_outline,
              label: 'Change Password',
              onTap: () {}),
          _SettingsTile(
              icon: Icons.help_outline,
              label: 'Help & Support',
              onTap: () {}),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SettingsTile(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.divider),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, size: 20, color: AppTheme.primary),
        title: Text(label,
            style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppTheme.textPrimary)),
        trailing: const Icon(Icons.chevron_right_rounded,
            size: 20, color: AppTheme.textHint),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

// ─── Sidebar item model ───────────────────────────────────────────────────────

class _SidebarItem {
  final IconData icon;
  final String label;

  const _SidebarItem({required this.icon, required this.label});
}
