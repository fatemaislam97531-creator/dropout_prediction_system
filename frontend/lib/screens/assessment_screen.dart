import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';
import '../models/student_model.dart';
import '../services/prediction_service.dart';

class AssessmentScreen extends StatefulWidget {
  const AssessmentScreen({super.key});

  @override
  State<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends State<AssessmentScreen> {
  int _currentStep = 0;
  bool _isSubmitting = false;

  // Section 1 — Personal Info
  int _age = 20;
  String _gender = 'Male';
  String _department = 'Computer Science';
  int _semester = 4;

  // Section 2 — Academic Performance
  double _gpa = 3.0;
  double _semGpa = 3.0;
  double _cgpa = 3.0;
  double _studyHours = 3.0;
  double _attendance = 75.0;

  // Section 3 — Behavior & Engagement
  int _assignmentDelay = 2;
  double _stressIndex = 5.0;
  bool _internetAccess = true;
  bool _partTimeJob = false;

  // Section 4 — Socioeconomic
  String _familyIncome = 'Medium';
  bool _scholarship = false;
  String _parentalEdu = 'Secondary';
  int _travelTime = 30;

  final List<String> _stepLabels = [
    'Personal',
    'Academic',
    'Behaviour',
    'Social'
  ];

  final List<String> _departments = [
    'Computer Science',
    'Electrical Engineering',
    'Business Administration',
    'Mechanical Engineering',
    'Civil Engineering',
    'Mathematics',
    'Physics',
    'Economics',
  ];

  Future<void> _submit() async {
    setState(() => _isSubmitting = true);
    final student = StudentModel(
      studentId: 'STU-${DateTime.now().millisecondsSinceEpoch}',
      age: _age,
      gender: _gender,
      department: _department,
      semester: _semester,
      gpa: _gpa,
      semesterGpa: _semGpa,
      cgpa: _cgpa,
      studyHoursPerDay: _studyHours,
      attendanceRate: _attendance,
      assignmentDelayDays: _assignmentDelay,
      stressIndex: _stressIndex,
      internetAccess: _internetAccess,
      partTimeJob: _partTimeJob,
      familyIncome: _familyIncome,
      scholarship: _scholarship,
      parentalEducation: _parentalEdu,
      travelTimeMinutes: _travelTime,
      name: 'Alex Jordan',
    );

    final result = await PredictionService().predict(student);
    if (!mounted) return;
    setState(() => _isSubmitting = false);
    Navigator.pushNamed(context, '/result',
        arguments: {'student': student, 'result': result});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: const Text('Assessment'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      drawer: const AppDrawer(currentRoute: '/assessment'),
      body: Column(
        children: [
          // Step indicator
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
            child: StepIndicator(
              currentStep: _currentStep,
              totalSteps: 4,
              labels: _stepLabels,
            ),
          ),
          const Divider(height: 1),

          // Step content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: _buildCurrentStep(),
            ),
          ),

          // Navigation buttons
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: Row(
              children: [
                if (_currentStep > 0)
                  Expanded(
                    child: SecondaryButton(
                      label: 'Back',
                      onPressed: () =>
                          setState(() => _currentStep--),
                    ),
                  ),
                if (_currentStep > 0) const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: PrimaryButton(
                    label: _currentStep == 3 ? 'Get My Results' : 'Continue',
                    isLoading: _isSubmitting,
                    icon: _currentStep == 3
                        ? Icons.analytics_outlined
                        : Icons.arrow_forward_rounded,
                    onPressed: _currentStep == 3
                        ? _submit
                        : () => setState(() => _currentStep++),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _buildPersonalSection();
      case 1:
        return _buildAcademicSection();
      case 2:
        return _buildBehaviourSection();
      case 3:
        return _buildSocioeconomicSection();
      default:
        return const SizedBox();
    }
  }

  // ── SECTION 1: Personal Info ──
  Widget _buildPersonalSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'Personal Information',
          subtitle: 'Tell us a bit about yourself',
        ),
        const SizedBox(height: 20),
        _LabeledField(
          label: 'Age',
          child: Row(
            children: [
              IconButton(
                onPressed: _age > 16 ? () => setState(() => _age--) : null,
                icon: const Icon(Icons.remove_circle_outline),
                color: AppTheme.primary,
              ),
              Text('$_age',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w600)),
              IconButton(
                onPressed: _age < 40 ? () => setState(() => _age++) : null,
                icon: const Icon(Icons.add_circle_outline),
                color: AppTheme.primary,
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        _LabeledField(
          label: 'Gender',
          child: _SegmentedSelector(
            options: const ['Male', 'Female', 'Other'],
            selected: _gender,
            onChanged: (v) => setState(() => _gender = v),
          ),
        ),
        const SizedBox(height: 14),
        _LabeledField(
          label: 'Department',
          child: DropdownButtonFormField<String>(
            initialValue: _department,
            decoration: const InputDecoration(),
            items: _departments
                .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                .toList(),
            onChanged: (v) => setState(() => _department = v!),
          ),
        ),
        const SizedBox(height: 14),
        _LabeledField(
          label: 'Current Semester',
          child: _SegmentedSelector(
            options: const ['1', '2', '3', '4', '5', '6', '7', '8'],
            selected: '$_semester',
            onChanged: (v) => setState(() => _semester = int.parse(v)),
          ),
        ),
      ],
    );
  }

  // ── SECTION 2: Academic Performance ──
  Widget _buildAcademicSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'Academic Performance',
          subtitle: 'Your grades and study habits',
        ),
        const SizedBox(height: 20),
        _SliderField(
          label: 'GPA (out of 4.0)',
          value: _gpa,
          min: 0,
          max: 4,
          divisions: 40,
          displayValue: _gpa.toStringAsFixed(1),
          onChanged: (v) => setState(() => _gpa = v),
        ),
        const SizedBox(height: 14),
        _SliderField(
          label: 'Semester GPA (out of 4.0)',
          value: _semGpa,
          min: 0,
          max: 4,
          divisions: 40,
          displayValue: _semGpa.toStringAsFixed(1),
          onChanged: (v) => setState(() => _semGpa = v),
        ),
        const SizedBox(height: 14),
        _SliderField(
          label: 'CGPA (Cumulative GPA)',
          value: _cgpa,
          min: 0,
          max: 4,
          divisions: 40,
          displayValue: _cgpa.toStringAsFixed(1),
          onChanged: (v) => setState(() => _cgpa = v),
        ),
        const SizedBox(height: 14),
        _SliderField(
          label: 'Study Hours per Day',
          value: _studyHours,
          min: 0,
          max: 12,
          divisions: 24,
          displayValue: '${_studyHours.toStringAsFixed(1)} hrs',
          onChanged: (v) => setState(() => _studyHours = v),
        ),
        const SizedBox(height: 14),
        _SliderField(
          label: 'Attendance Rate (%)',
          value: _attendance,
          min: 0,
          max: 100,
          divisions: 100,
          displayValue: '${_attendance.toStringAsFixed(0)}%',
          onChanged: (v) => setState(() => _attendance = v),
        ),
      ],
    );
  }

  // ── SECTION 3: Behaviour & Engagement ──
  Widget _buildBehaviourSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'Behaviour & Engagement',
          subtitle: 'Your habits and day-to-day engagement',
        ),
        const SizedBox(height: 20),
        _SliderField(
          label: 'Assignment Delay (average days late)',
          value: _assignmentDelay.toDouble(),
          min: 0,
          max: 14,
          divisions: 14,
          displayValue: '$_assignmentDelay days',
          onChanged: (v) =>
              setState(() => _assignmentDelay = v.round()),
        ),
        const SizedBox(height: 14),
        _SliderField(
          label: 'Stress Level (1 = calm, 10 = very stressed)',
          value: _stressIndex,
          min: 1,
          max: 10,
          divisions: 9,
          displayValue: '${_stressIndex.toStringAsFixed(0)}/10',
          onChanged: (v) => setState(() => _stressIndex = v),
        ),
        const SizedBox(height: 14),
        _ToggleField(
          label: 'Internet Access at Home',
          value: _internetAccess,
          onChanged: (v) => setState(() => _internetAccess = v),
        ),
        const SizedBox(height: 14),
        _ToggleField(
          label: 'Currently Working Part-Time',
          value: _partTimeJob,
          onChanged: (v) => setState(() => _partTimeJob = v),
        ),
      ],
    );
  }

  // ── SECTION 4: Socioeconomic ──
  Widget _buildSocioeconomicSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'Background & Support',
          subtitle: 'This helps us tailor guidance for you',
        ),
        const SizedBox(height: 20),
        _LabeledField(
          label: 'Family Income Level',
          child: _SegmentedSelector(
            options: const ['Low', 'Medium', 'High'],
            selected: _familyIncome,
            onChanged: (v) => setState(() => _familyIncome = v),
          ),
        ),
        const SizedBox(height: 14),
        _ToggleField(
          label: 'Receiving Scholarship',
          value: _scholarship,
          onChanged: (v) => setState(() => _scholarship = v),
        ),
        const SizedBox(height: 14),
        _LabeledField(
          label: 'Parental Education Level',
          child: DropdownButtonFormField<String>(
            initialValue: _parentalEdu,
            decoration: const InputDecoration(),
            items: ['None', 'Primary', 'Secondary', 'Tertiary']
                .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                .toList(),
            onChanged: (v) => setState(() => _parentalEdu = v!),
          ),
        ),
        const SizedBox(height: 14),
        _SliderField(
          label: 'Daily Travel Time (minutes)',
          value: _travelTime.toDouble(),
          min: 0,
          max: 120,
          divisions: 24,
          displayValue: '$_travelTime min',
          onChanged: (v) => setState(() => _travelTime = v.round()),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────
// Local helper widgets for assessment form
// ─────────────────────────────────────────

class _LabeledField extends StatelessWidget {
  final String label;
  final Widget child;
  const _LabeledField({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppTheme.textSecondary)),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}

class _SliderField extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final String displayValue;
  final ValueChanged<double> onChanged;

  const _SliderField({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.displayValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(label,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.textSecondary)),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.primarySurface,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(displayValue,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.primary)),
              ),
            ],
          ),
          Slider(
            value: value,
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _ToggleField extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleField({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.divider),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(label,
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.textSecondary)),
          ),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

class _SegmentedSelector extends StatelessWidget {
  final List<String> options;
  final String selected;
  final ValueChanged<String> onChanged;

  const _SegmentedSelector({
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: options.map((opt) {
        final bool isSelected = selected == opt;
        return GestureDetector(
          onTap: () => onChanged(opt),
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? AppTheme.primary : Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color:
                    isSelected ? AppTheme.primary : AppTheme.divider,
              ),
            ),
            child: Text(
              opt,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : AppTheme.textSecondary,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
