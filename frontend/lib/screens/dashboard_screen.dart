import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/logo_widget.dart';
import '../widgets/app_widgets.dart';
import '../models/student_model.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  // Demo student data
  static final StudentModel _demo = StudentModel.empty();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: const AppBarLogo(),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const CircleAvatar(
              radius: 16,
              backgroundColor: AppTheme.primarySurface,
              child: Text('AJ',
                  style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w700)),
            ),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      drawer: const AppDrawer(currentRoute: '/dashboard'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting
            _GreetingCard(student: _demo),
            const SizedBox(height: 20),

            // Status summary
            _StatusSummaryCard(),
            const SizedBox(height: 20),

            // Key metrics
            const SectionHeader(
              title: 'Academic Overview',
              subtitle: 'Your current standing at a glance',
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.6,
              children: const [
                MetricTile(
                  label: 'Current GPA',
                  value: '3.2',
                  icon: Icons.school_outlined,
                  color: AppTheme.primary,
                ),
                MetricTile(
                  label: 'Attendance',
                  value: '78%',
                  icon: Icons.event_available_outlined,
                  color: AppTheme.accent,
                ),
                MetricTile(
                  label: 'Study Hours',
                  value: '3.5 hrs',
                  icon: Icons.menu_book_outlined,
                  color: AppTheme.warning,
                ),
                MetricTile(
                  label: 'Semester',
                  value: '4th',
                  icon: Icons.calendar_today_outlined,
                  color: AppTheme.neutral,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Quick actions
            const SectionHeader(
              title: 'Quick Actions',
              subtitle: 'What would you like to do today?',
            ),
            const SizedBox(height: 12),
            _ActionCard(
              icon: Icons.assignment_outlined,
              title: 'Start Assessment',
              subtitle: 'Evaluate your current academic profile',
              color: AppTheme.primary,
              onTap: () => Navigator.pushNamed(context, '/assessment'),
            ),
            const SizedBox(height: 10),
            _ActionCard(
              icon: Icons.lightbulb_outline,
              title: 'View Guidance',
              subtitle: 'Personalised tips to support your progress',
              color: AppTheme.accent,
              onTap: () => Navigator.pushNamed(context, '/guidance'),
            ),
            const SizedBox(height: 10),
            _ActionCard(
              icon: Icons.support_agent_outlined,
              title: 'Connect with Mentor',
              subtitle: 'Reach out for academic or personal support',
              color: const Color(0xFF6D4C41),
              onTap: () => Navigator.pushNamed(context, '/mentor'),
            ),
            const SizedBox(height: 10),
            _ActionCard(
              icon: Icons.bar_chart_outlined,
              title: 'Track Progress',
              subtitle: 'View your academic trends over time',
              color: const Color(0xFF4527A0),
              onTap: () => Navigator.pushNamed(context, '/progress'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _GreetingCard extends StatelessWidget {
  final StudentModel student;
  const _GreetingCard({required this.student});

  @override
  Widget build(BuildContext context) {
    final hour = DateTime.now().hour;
    final greeting = hour < 12
        ? 'Good morning'
        : hour < 17
            ? 'Good afternoon'
            : 'Good evening';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primary, Color(0xFF1E88E5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$greeting, ${student.name.split(' ').first}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Semester ${student.semester} — ${student.department}',
            style:
                TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13),
          ),
          const SizedBox(height: 16),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Stay consistent — small daily steps lead to long-term success.',
              style: TextStyle(color: Colors.white, fontSize: 12, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusSummaryCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.accentLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.accent.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.accent.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.check_circle_outline_rounded,
                color: AppTheme.accent, size: 24),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Latest Status: On Track',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: AppTheme.accent,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Last assessed 3 days ago. Take a new assessment to update.',
                  style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.divider),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                        fontSize: 12, color: AppTheme.textSecondary),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded,
                color: AppTheme.textHint, size: 20),
          ],
        ),
      ),
    );
  }
}
