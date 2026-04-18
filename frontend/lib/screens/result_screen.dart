import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';
import '../models/student_model.dart';
import '../services/prediction_service.dart';

class ResultScreen extends StatelessWidget {
  final StudentModel? student;
  final PredictionResult? result;

  const ResultScreen({super.key, this.student, this.result});

  @override
  Widget build(BuildContext context) {
    final PredictionResult res = result ??
        const PredictionResult(
          score: 45,
          status: 'Dropout Possibility - NO',
        );

    final bool isDropout = res.isDropout;
    final Color primaryColor =
        isDropout ? const Color(0xFFBF360C) : const Color(0xFF1B5E20);
    final Color gradEnd =
        isDropout ? const Color(0xFFE64A19) : const Color(0xFF388E3C);
    final IconData icon = isDropout
        ? Icons.warning_amber_rounded
        : Icons.check_circle_outline_rounded;

    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: const Text('Prediction Result'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Main result card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryColor, gradEnd],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: Colors.white, size: 38),
                  ),
                  const SizedBox(height: 16),
                  // Binary status — the only label shown
                  Text(
                    res.status,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Dropout Risk Score
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Dropout Risk Score',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${res.score} / 100',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: res.score / 100,
                            minHeight: 7,
                            backgroundColor:
                                Colors.white.withOpacity(0.3),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                                Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Academic snapshot
            if (student != null) ...[
              InfoCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(title: 'Academic Snapshot'),
                    const SizedBox(height: 14),
                    _Row('GPA', student!.gpa.toStringAsFixed(1)),
                    _Row('Attendance',
                        '${student!.attendanceRate.toStringAsFixed(0)}%'),
                    _Row('Study Hours',
                        '${student!.studyHoursPerDay.toStringAsFixed(1)} hrs/day'),
                    _Row('Stress Level',
                        '${student!.stressIndex.toStringAsFixed(0)} / 10'),
                    _Row('Department', student!.department),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Action buttons
            PrimaryButton(
              label: 'View Personalised Guidance',
              icon: Icons.lightbulb_outlined,
              onPressed: () => Navigator.pushNamed(context, '/guidance',
                  arguments: {'student': student}),
            ),
            const SizedBox(height: 10),
            SecondaryButton(
              label: 'Connect with a Mentor',
              onPressed: () => Navigator.pushNamed(context, '/mentor'),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context, '/dashboard', (r) => false),
              child: const Text('Back to Dashboard'),
            ),
            const SizedBox(height: 16),
            Text(
              'Score is based on ML model probability output (predict_proba).',
              textAlign: TextAlign.center,
              style:
                  TextStyle(fontSize: 11, color: Colors.grey.shade400),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  const _Row(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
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
      ),
    );
  }
}