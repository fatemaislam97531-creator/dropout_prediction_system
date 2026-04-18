import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  // Static demo history
  static const List<Map<String, dynamic>> _history = [
    {
      'semester': 'Sem 1',
      'gpa': 2.8,
      'attendance': 70.0,
      'status': 'Needs Attention',
      'date': 'Jan 2023'
    },
    {
      'semester': 'Sem 2',
      'gpa': 3.0,
      'attendance': 74.0,
      'status': 'On Track',
      'date': 'Jun 2023'
    },
    {
      'semester': 'Sem 3',
      'gpa': 3.2,
      'attendance': 79.0,
      'status': 'On Track',
      'date': 'Jan 2024'
    },
    {
      'semester': 'Sem 4',
      'gpa': 3.5,
      'attendance': 85.0,
      'status': 'Doing Well',
      'date': 'Jun 2024'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: const Text('Progress Tracking'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      drawer: const AppDrawer(currentRoute: '/progress'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary row
            const Row(
              children: [
                Expanded(
                  child: MetricTile(
                    label: 'Latest GPA',
                    value: '3.5',
                    icon: Icons.school_outlined,
                    color: AppTheme.primary,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: MetricTile(
                    label: 'Attendance',
                    value: '85%',
                    icon: Icons.event_available_outlined,
                    color: AppTheme.accent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Row(
              children: [
                Expanded(
                  child: MetricTile(
                    label: 'Assessments',
                    value: '4',
                    icon: Icons.assignment_outlined,
                    color: AppTheme.warning,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: MetricTile(
                    label: 'Trend',
                    value: 'Rising',
                    icon: Icons.trending_up_rounded,
                    color: AppTheme.success,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // GPA Chart
            const SectionHeader(
              title: 'GPA Over Time',
              subtitle: 'Your grade progression across semesters',
            ),
            const SizedBox(height: 12),
            InfoCard(
              child: Column(
                children: [
                  _SimpleBarChart(
                    data: _history
                        .map((h) => _BarData(
                            label: h['semester'],
                            value: h['gpa'],
                            max: 4.0))
                        .toList(),
                    color: AppTheme.primary,
                    unit: 'GPA',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Attendance Chart
            const SectionHeader(
              title: 'Attendance Rate',
              subtitle: 'Consistency across semesters',
            ),
            const SizedBox(height: 12),
            InfoCard(
              child: _SimpleBarChart(
                data: _history
                    .map((h) => _BarData(
                        label: h['semester'],
                        value: h['attendance'] / 100,
                        max: 1.0,
                        displayValue:
                            '${(h['attendance'] as double).toStringAsFixed(0)}%'))
                    .toList(),
                color: AppTheme.accent,
                unit: 'Attendance',
              ),
            ),
            const SizedBox(height: 24),

            // History list
            const SectionHeader(
              title: 'Assessment History',
              subtitle: 'Previous results and status',
            ),
            const SizedBox(height: 12),
            InfoCard(
              padding: EdgeInsets.zero,
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _history.length,
                separatorBuilder: (_, __) =>
                    const Divider(height: 1, indent: 16, endIndent: 16),
                itemBuilder: (ctx, i) {
                  final item = _history[_history.length - 1 - i];
                  return _HistoryRow(item: item);
                },
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _BarData {
  final String label;
  final double value; // 0–1 normalized
  final double max;
  final String? displayValue;

  const _BarData(
      {required this.label,
      required this.value,
      required this.max,
      this.displayValue});

  double get normalized => (value / max).clamp(0.0, 1.0);
}

class _SimpleBarChart extends StatelessWidget {
  final List<_BarData> data;
  final Color color;
  final String unit;

  const _SimpleBarChart(
      {required this.data, required this.color, required this.unit});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 140,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: data.map((d) {
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        d.displayValue ??
                            d.value.toStringAsFixed(1),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: color,
                        ),
                      ),
                      const SizedBox(height: 4),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 600),
                        height: 100 * d.normalized,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(5)),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: data
              .map((d) => Expanded(
                    child: Text(
                      d.label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 11, color: AppTheme.textHint),
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }
}

class _HistoryRow extends StatelessWidget {
  final Map<String, dynamic> item;
  const _HistoryRow({required this.item});

  Color _statusColor(String status) {
    switch (status) {
      case 'Doing Well':
        return AppTheme.success;
      case 'On Track':
        return AppTheme.primary;
      default:
        return AppTheme.warning;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(item['status']);
    return ListTile(
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(Icons.assignment_outlined, color: color, size: 20),
      ),
      title: Row(
        children: [
          Text(item['semester'],
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary)),
          const SizedBox(width: 8),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(item['status'],
                style: TextStyle(
                    fontSize: 11,
                    color: color,
                    fontWeight: FontWeight.w600)),
          ),
        ],
      ),
      subtitle: Text(
        'GPA: ${(item['gpa'] as double).toStringAsFixed(1)}  |  Attendance: ${(item['attendance'] as double).toStringAsFixed(0)}%  |  ${item['date']}',
        style: const TextStyle(
            fontSize: 12, color: AppTheme.textSecondary),
      ),
    );
  }
}
