import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class MentorScreen extends StatefulWidget {
  const MentorScreen({super.key});

  @override
  State<MentorScreen> createState() => _MentorScreenState();
}

class _MentorScreenState extends State<MentorScreen> {
  String _selectedIssue = 'Academic';
  bool _requestSent = false;

  final List<Map<String, dynamic>> _mentors = [
    {
      'name': 'Dr. Sarah Mitchell',
      'role': 'Academic Advisor',
      'specialty': 'GPA & Course Planning',
      'available': true,
      'initials': 'SM',
    },
    {
      'name': 'Mr. James Okonkwo',
      'role': 'Student Wellbeing Counsellor',
      'specialty': 'Stress & Mental Health',
      'available': true,
      'initials': 'JO',
    },
    {
      'name': 'Ms. Priya Nair',
      'role': 'Career & Study Coach',
      'specialty': 'Time Management & Motivation',
      'available': false,
      'initials': 'PN',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: const Text('Mentor Support'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      drawer: const AppDrawer(currentRoute: '/mentor'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Why mentor card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.primarySurface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: AppTheme.primary.withOpacity(0.2)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.support_agent_rounded,
                          color: AppTheme.primary, size: 22),
                      SizedBox(width: 10),
                      Text('Why Connect with a Mentor?',
                          style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                              color: AppTheme.primary)),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Mentors provide personalised academic and personal support. Based on your assessment, speaking with a mentor could help you stay on track, manage challenges, and reach your goals.',
                    style: TextStyle(
                        fontSize: 13,
                        color: AppTheme.textSecondary,
                        height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Available mentors
            const SectionHeader(
              title: 'Available Mentors',
              subtitle: 'Select a mentor to connect with',
            ),
            const SizedBox(height: 12),
            ..._mentors.map((m) => _MentorCard(mentor: m)),
            const SizedBox(height: 24),

            // Request session
            const SectionHeader(
              title: 'Request a Session',
              subtitle: 'Tell us what kind of support you need',
            ),
            const SizedBox(height: 12),
            const Text('Topic of Support',
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.textSecondary)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ['Academic', 'Stress', 'Time Management', 'Financial',
                'Career', 'Personal']
                  .map((issue) {
                final bool sel = _selectedIssue == issue;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIssue = issue),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color:
                          sel ? AppTheme.primary : Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color: sel
                              ? AppTheme.primary
                              : AppTheme.divider),
                    ),
                    child: Text(issue,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: sel
                              ? Colors.white
                              : AppTheme.textSecondary,
                        )),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            if (_requestSent)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.successLight,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: AppTheme.success.withOpacity(0.3)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.check_circle_outline,
                        color: AppTheme.success, size: 20),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Your session request has been submitted. A mentor will reach out within 24 hours.',
                        style: TextStyle(
                            fontSize: 13, color: AppTheme.success),
                      ),
                    ),
                  ],
                ),
              )
            else
              PrimaryButton(
                label: 'Request a Session',
                icon: Icons.calendar_today_outlined,
                onPressed: () => setState(() => _requestSent = true),
              ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _MentorCard extends StatelessWidget {
  final Map<String, dynamic> mentor;
  const _MentorCard({required this.mentor});

  @override
  Widget build(BuildContext context) {
    final bool available = mentor['available'] as bool;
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
          CircleAvatar(
            radius: 24,
            backgroundColor: AppTheme.primarySurface,
            child: Text(
              mentor['initials'],
              style: const TextStyle(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w700,
                  fontSize: 14),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(mentor['name'],
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary)),
                Text(mentor['role'],
                    style: const TextStyle(
                        fontSize: 12, color: AppTheme.textSecondary)),
                const SizedBox(height: 4),
                Text(mentor['specialty'],
                    style: const TextStyle(
                        fontSize: 11,
                        color: AppTheme.primary,
                        fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: available
                  ? AppTheme.successLight
                  : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              available ? 'Available' : 'Busy',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: available
                    ? AppTheme.success
                    : Colors.grey.shade500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
