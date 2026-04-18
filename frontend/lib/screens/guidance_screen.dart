import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';
import '../models/student_model.dart';

class GuidanceScreen extends StatelessWidget {
  final StudentModel? student;

  const GuidanceScreen({super.key, this.student});

  @override
  Widget build(BuildContext context) {
    final s = student ?? StudentModel.empty();
    final sections = _buildGuidance(s);

    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: const Text('Personalised Guidance'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      drawer: const AppDrawer(currentRoute: '/guidance'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.accentLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: AppTheme.accent.withOpacity(0.25)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTheme.accent.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.lightbulb_outline,
                        color: AppTheme.accent, size: 24),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Your Guidance Plan',
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                                color: AppTheme.accent)),
                        SizedBox(height: 3),
                        Text(
                          'Tailored recommendations based on your assessment',
                          style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Guidance sections
            ...sections.map((section) => _GuidanceSection(section: section)),
            const SizedBox(height: 16),

            // CTA
            PrimaryButton(
              label: 'Speak to a Mentor',
              icon: Icons.support_agent_outlined,
              onPressed: () => Navigator.pushNamed(context, '/mentor'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  List<_GuidanceSectionData> _buildGuidance(StudentModel s) {
    final List<_GuidanceSectionData> sections = [];

    // Academic Improvement section
    final List<_GuidanceTip> academic = [];
    if (s.attendanceRate < 75) {
      academic.add(const _GuidanceTip(
        title: 'Improve your attendance',
        detail:
            'Aim for at least 80% attendance. Regular presence helps reinforce learning and reduces exam stress.',
        icon: Icons.event_available_outlined,
      ));
    }
    if (s.cgpa < 2.5) {
      academic.add(const _GuidanceTip(
        title: 'Focus on core subject revision',
        detail:
            'Dedicate extra time to subjects where you scored below average. Consider forming a study group.',
        icon: Icons.menu_book_outlined,
      ));
    }
    if (s.studyHoursPerDay < 2) {
      academic.add(const _GuidanceTip(
        title: 'Build a daily study routine',
        detail:
            'Even 2 focused hours per day can significantly improve retention. Try the Pomodoro method.',
        icon: Icons.schedule_outlined,
      ));
    }
    if (s.assignmentDelayDays > 3) {
      academic.add(const _GuidanceTip(
        title: 'Tackle assignments earlier',
        detail:
            'Break assignments into smaller tasks. Submit at least 1 day before the deadline to reduce pressure.',
        icon: Icons.assignment_turned_in_outlined,
      ));
    }
    if (academic.isEmpty) {
      academic.add(const _GuidanceTip(
        title: 'Maintain your academic consistency',
        detail:
            'Your academic indicators look solid. Keep attending regularly and staying ahead of your schedule.',
        icon: Icons.check_circle_outline,
      ));
    }
    sections.add(_GuidanceSectionData(
        title: 'Academic Improvement',
        icon: Icons.school_outlined,
        color: AppTheme.primary,
        tips: academic));

    // Lifestyle section
    final List<_GuidanceTip> lifestyle = [];
    if (s.stressIndex >= 7) {
      lifestyle.add(const _GuidanceTip(
        title: 'Manage stress proactively',
        detail:
            'Practice 10 minutes of mindfulness or deep breathing daily. Physical exercise also significantly reduces stress.',
        icon: Icons.self_improvement_outlined,
      ));
    }
    if (s.partTimeJob) {
      lifestyle.add(const _GuidanceTip(
        title: 'Balance work and study',
        detail:
            'Create a weekly planner that protects your study time. Speak to your employer about flexible hours during exams.',
        icon: Icons.balance_outlined,
      ));
    }
    if (s.travelTimeMinutes > 60) {
      lifestyle.add(const _GuidanceTip(
        title: 'Make commute time productive',
        detail:
            'Use travel time to review notes, listen to recorded lectures, or read assigned material.',
        icon: Icons.directions_transit_outlined,
      ));
    }
    lifestyle.add(const _GuidanceTip(
      title: 'Prioritise rest and sleep',
      detail:
          '7–8 hours of sleep improves memory consolidation and concentration. Avoid all-nighters before assessments.',
      icon: Icons.bedtime_outlined,
    ));
    sections.add(_GuidanceSectionData(
        title: 'Lifestyle & Wellbeing',
        icon: Icons.favorite_border,
        color: const Color(0xFF6D4C41),
        tips: lifestyle));

    // Support section
    final List<_GuidanceTip> support = [];
    if (!s.internetAccess) {
      support.add(const _GuidanceTip(
        title: 'Access campus learning resources',
        detail:
            'Use the university library, computer labs, and free Wi-Fi zones to access online materials.',
        icon: Icons.wifi_outlined,
      ));
    }
    if (s.familyIncome == 'Low') {
      support.add(const _GuidanceTip(
        title: 'Explore financial support options',
        detail:
            'Speak to your university student services about scholarships, bursaries, or emergency funds.',
        icon: Icons.account_balance_outlined,
      ));
    }
    support.add(const _GuidanceTip(
      title: 'Connect with peers and lecturers',
      detail:
          'Do not hesitate to ask questions in class or during office hours. Academic staff are there to support you.',
      icon: Icons.group_outlined,
    ));
    sections.add(_GuidanceSectionData(
        title: 'Support & Resources',
        icon: Icons.support_outlined,
        color: AppTheme.accent,
        tips: support));

    return sections;
  }
}

class _GuidanceSectionData {
  final String title;
  final IconData icon;
  final Color color;
  final List<_GuidanceTip> tips;

  const _GuidanceSectionData({
    required this.title,
    required this.icon,
    required this.color,
    required this.tips,
  });
}

class _GuidanceTip {
  final String title;
  final String detail;
  final IconData icon;

  const _GuidanceTip(
      {required this.title, required this.detail, required this.icon});
}

class _GuidanceSection extends StatelessWidget {
  final _GuidanceSectionData section;
  const _GuidanceSection({required this.section});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(section.icon, color: section.color, size: 18),
            const SizedBox(width: 8),
            Text(
              section.title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: section.color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ...section.tips.map((tip) => _TipCard(tip: tip, color: section.color)),
        const SizedBox(height: 20),
      ],
    );
  }
}

class _TipCard extends StatelessWidget {
  final _GuidanceTip tip;
  final Color color;

  const _TipCard({required this.tip, required this.color});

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(tip.icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tip.title,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary)),
                const SizedBox(height: 4),
                Text(tip.detail,
                    style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                        height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
