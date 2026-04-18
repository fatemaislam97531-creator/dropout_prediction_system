// StudentModel — ML-aligned data model matching the dropout prediction dataset

class StudentModel {
  final String studentId;
  final int age;
  final String gender;           // Male / Female / Other
  final String familyIncome;    // Low / Medium / High
  final bool internetAccess;
  final double studyHoursPerDay;
  final double attendanceRate;   // 0–100
  final int assignmentDelayDays;
  final int travelTimeMinutes;
  final bool partTimeJob;
  final bool scholarship;
  final double stressIndex;      // 1–10
  final double gpa;              // 0.0–4.0
  final double semesterGpa;
  final double cgpa;
  final int semester;            // 1–8
  final String department;
  final String parentalEducation; // None / Primary / Secondary / Tertiary

  // Optional: display name (not in ML dataset)
  final String name;

  const StudentModel({
    required this.studentId,
    required this.age,
    required this.gender,
    required this.familyIncome,
    required this.internetAccess,
    required this.studyHoursPerDay,
    required this.attendanceRate,
    required this.assignmentDelayDays,
    required this.travelTimeMinutes,
    required this.partTimeJob,
    required this.scholarship,
    required this.stressIndex,
    required this.gpa,
    required this.semesterGpa,
    required this.cgpa,
    required this.semester,
    required this.department,
    required this.parentalEducation,
    this.name = 'Student',
  });

  // Convert to JSON (ready for API/ML backend)
  Map<String, dynamic> toJson() => {
        'Student_ID': studentId,
        'Age': age,
        'Gender': gender,
        'Family_Income': familyIncome,
        'Internet_Access': internetAccess ? 1 : 0,
        'Study_Hours_per_Day': studyHoursPerDay,
        'Attendance_Rate': attendanceRate,
        'Assignment_Delay_Days': assignmentDelayDays,
        'Travel_Time_Minutes': travelTimeMinutes,
        'Part_Time_Job': partTimeJob ? 1 : 0,
        'Scholarship': scholarship ? 1 : 0,
        'Stress_Index': stressIndex,
        'GPA': gpa,
        'Semester_GPA': semesterGpa,
        'CGPA': cgpa,
        'Semester': semester,
        'Department': department,
        'Parental_Education': parentalEducation,
      };

  // Create a copy with updated fields
  StudentModel copyWith({
    String? studentId,
    int? age,
    String? gender,
    String? familyIncome,
    bool? internetAccess,
    double? studyHoursPerDay,
    double? attendanceRate,
    int? assignmentDelayDays,
    int? travelTimeMinutes,
    bool? partTimeJob,
    bool? scholarship,
    double? stressIndex,
    double? gpa,
    double? semesterGpa,
    double? cgpa,
    int? semester,
    String? department,
    String? parentalEducation,
    String? name,
  }) {
    return StudentModel(
      studentId: studentId ?? this.studentId,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      familyIncome: familyIncome ?? this.familyIncome,
      internetAccess: internetAccess ?? this.internetAccess,
      studyHoursPerDay: studyHoursPerDay ?? this.studyHoursPerDay,
      attendanceRate: attendanceRate ?? this.attendanceRate,
      assignmentDelayDays: assignmentDelayDays ?? this.assignmentDelayDays,
      travelTimeMinutes: travelTimeMinutes ?? this.travelTimeMinutes,
      partTimeJob: partTimeJob ?? this.partTimeJob,
      scholarship: scholarship ?? this.scholarship,
      stressIndex: stressIndex ?? this.stressIndex,
      gpa: gpa ?? this.gpa,
      semesterGpa: semesterGpa ?? this.semesterGpa,
      cgpa: cgpa ?? this.cgpa,
      semester: semester ?? this.semester,
      department: department ?? this.department,
      parentalEducation: parentalEducation ?? this.parentalEducation,
      name: name ?? this.name,
    );
  }

  // Default/empty student for initialization
  factory StudentModel.empty() => const StudentModel(
        studentId: 'STU-000',
        age: 20,
        gender: 'Male',
        familyIncome: 'Medium',
        internetAccess: true,
        studyHoursPerDay: 3,
        attendanceRate: 75,
        assignmentDelayDays: 2,
        travelTimeMinutes: 30,
        partTimeJob: false,
        scholarship: false,
        stressIndex: 5,
        gpa: 3.0,
        semesterGpa: 3.0,
        cgpa: 3.0,
        semester: 4,
        department: 'Computer Science',
        parentalEducation: 'Secondary',
        name: 'Alex Jordan',
      );
}
