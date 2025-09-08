// ==================== lib/providers/instructor_provider.dart ====================

import 'package:flutter/material.dart';
import '../models/instructor_models.dart';

class InstructorProvider with ChangeNotifier {
  List<InstructorCourse> _courses = [];
  List<InstructorEvaluation> _evaluations = [];
  List<CourseReport> _courseReports = [];
  List<StudentPerformance> _studentPerformances = [];
  bool _isLoading = false;

  List<InstructorCourse> get courses => _courses;
  List<InstructorEvaluation> get evaluations => _evaluations;
  List<CourseReport> get courseReports => _courseReports;
  List<StudentPerformance> get studentPerformances => _studentPerformances;
  bool get isLoading => _isLoading;

  // Course-related getters
  List<InstructorCourse> get activeCourses =>
      _courses.where((c) => c.status == 'active').toList();

  List<InstructorCourse> get coursesWithPendingEvaluations =>
      _courses.where((c) => c.pendingEvaluations > 0).toList();

  double get overallCourseRating {
    final coursesWithRatings = _courses.where((c) => c.courseRating != null);
    if (coursesWithRatings.isEmpty) return 0.0;
    
    final totalRating = coursesWithRatings
        .fold(0.0, (sum, c) => sum + (c.courseRating ?? 0));
    return totalRating / coursesWithRatings.length;
  }

  // Evaluation-related getters
  List<InstructorEvaluation> get recentEvaluations {
    final sortedEvaluations = List<InstructorEvaluation>.from(_evaluations);
    sortedEvaluations.sort((a, b) => b.submissionDate.compareTo(a.submissionDate));
    return sortedEvaluations.take(10).toList();
  }

  Map<String, double> get evaluationTrends {
    final trends = <String, double>{};
    final groupedByMonth = <String, List<InstructorEvaluation>>{};
    
    for (final evaluation in _evaluations) {
      final monthKey = '${evaluation.submissionDate.year}-${evaluation.submissionDate.month.toString().padLeft(2, '0')}';
      groupedByMonth.putIfAbsent(monthKey, () => []).add(evaluation);
    }
    
    groupedByMonth.forEach((month, evals) {
      final avgRating = evals.fold(0.0, (sum, e) => sum + e.overallRating) / evals.length;
      trends[month] = avgRating;
    });
    
    return trends;
  }

  // Report-related getters
  List<CourseReport> get pendingReports =>
      _courseReports.where((r) => r.status == 'draft').toList();

  List<CourseReport> get submittedReports =>
      _courseReports.where((r) => r.status == 'submitted').toList();

  InstructorProvider() {
    _loadMockData();
  }

  void _loadMockData() {
    _courses = [
      InstructorCourse(
        id: '1',
        code: 'CS401',
        name: 'Advanced Database Systems',
        nameArabic: 'أنظمة قواعد البيانات المتقدمة',
        creditHours: 3,
        schedule: 'Sun, Tue, Thu 10:00-11:00',
        semester: 'Fall 2024',
        academicYear: '2024-2025',
        enrolledStudents: 32,
        status: 'active',
        classroom: 'CS-101',
        teachingMethods: ['Lectures', 'Lab Sessions', 'Projects'],
        averageGrade: 78.5,
        hasEvaluations: true,
        evaluationDeadline: DateTime.now().add(Duration(days: 5)),
        completedEvaluations: 25,
        pendingEvaluations: 7,
        courseRating: 4.2,
      ),
      InstructorCourse(
        id: '2',
        code: 'CS402',
        name: 'Software Engineering',
        nameArabic: 'هندسة البرمجيات',
        creditHours: 4,
        schedule: 'Mon, Wed 14:00-16:00',
        semester: 'Fall 2024',
        academicYear: '2024-2025',
        enrolledStudents: 28,
        status: 'active',
        classroom: 'CS-102',
        teachingMethods: ['Lectures', 'Team Projects', 'Case Studies'],
        averageGrade: 82.1,
        hasEvaluations: true,
        evaluationDeadline: DateTime.now().add(Duration(days: 3)),
        completedEvaluations: 28,
        pendingEvaluations: 0,
        courseRating: 4.5,
      ),
      InstructorCourse(
        id: '3',
        code: 'CS301',
        name: 'Data Structures',
        nameArabic: 'هياكل البيانات',
        creditHours: 3,
        schedule: 'Tue, Thu 16:00-17:30',
        semester: 'Fall 2024',
        academicYear: '2024-2025',
        enrolledStudents: 45,
        status: 'active',
        classroom: 'CS-103',
        teachingMethods: ['Lectures', 'Programming Labs'],
        averageGrade: 75.8,
        hasEvaluations: false,
        completedEvaluations: 0,
        pendingEvaluations: 0,
        courseRating: 4.0,
      ),
    ];

    _evaluations = [
      InstructorEvaluation(
        id: '1',
        courseId: '1',
        courseName: 'Advanced Database Systems',
        studentId: 'STU001',
        studentName: 'Ahmad Al-Rashid',
        overallRating: 4.5,
        criteriaRatings: {
          'clarity': 4.0,
          'organization': 4.5,
          'responsiveness': 5.0,
          'knowledge': 4.5,
          'engagement': 4.0,
        },
        comments: 'Excellent instructor with deep knowledge of the subject.',
        strengths: 'Clear explanations, real-world examples',
        improvementAreas: 'More interactive sessions',
        submissionDate: DateTime.now().subtract(Duration(days: 2)),
        semester: 'Fall 2024',
        academicYear: '2024-2025',
        isAnonymous: true,
      ),
      InstructorEvaluation(
        id: '2',
        courseId: '2',
        courseName: 'Software Engineering',
        studentId: 'STU002',
        studentName: 'Fatima Hassan',
        overallRating: 4.8,
        criteriaRatings: {
          'clarity': 5.0,
          'organization': 4.5,
          'responsiveness': 5.0,
          'knowledge': 5.0,
          'engagement': 4.5,
        },
        comments: 'Outstanding course delivery and practical approach.',
        strengths: 'Industry-relevant projects, excellent feedback',
        improvementAreas: 'None noted',
        submissionDate: DateTime.now().subtract(Duration(days: 5)),
        semester: 'Fall 2024',
        academicYear: '2024-2025',
        isAnonymous: true,
      ),
    ];

    _courseReports = [
      CourseReport(
        id: '1',
        courseId: '1',
        courseName: 'Advanced Database Systems',
        courseCode: 'CS401',
        semester: 'Spring 2024',
        academicYear: '2023-2024',
        instructorId: 'INS001',
        instructorName: 'Dr. Sarah Ahmed',
        totalStudents: 30,
        completedStudents: 28,
        gradeDistribution: {
          'A': 8,
          'B': 12,
          'C': 6,
          'D': 2,
          'F': 0,
        },
        averageGrade: 78.5,
        passRate: 93.3,
        learningOutcomes: [
          'Design complex database schemas',
          'Implement advanced SQL queries',
          'Optimize database performance',
        ],
        cloAchievement: {
          'CLO1': 85.0,
          'CLO2': 78.5,
          'CLO3': 82.1,
        },
        strengths: 'Strong practical component with real database projects',
        challenges: 'Students needed more time with performance optimization',
        improvements: 'Add more practice sessions for complex queries',
        evidenceFiles: ['gradebook.xlsx', 'project_samples.zip'],
        creationDate: DateTime.now().subtract(Duration(days: 30)),
        lastModified: DateTime.now().subtract(Duration(days: 5)),
        status: 'submitted',
      ),
    ];

    _studentPerformances = [
      StudentPerformance(
        studentId: 'STU001',
        studentName: 'Ahmad Al-Rashid',
        courseId: '1',
        courseName: 'Advanced Database Systems',
        finalGrade: 88.5,
        letterGrade: 'A',
        assessmentScores: {
          'Quiz 1': 85.0,
          'Quiz 2': 90.0,
          'Midterm': 87.0,
          'Project': 92.0,
          'Final': 88.0,
        },
        attendancePercentage: 95,
        status: 'passed',
        achievements: ['Top performer in database design project'],
        comments: 'Excellent analytical skills and consistent performance',
      ),
      StudentPerformance(
        studentId: 'STU002',
        studentName: 'Fatima Hassan',
        courseId: '1',
        courseName: 'Advanced Database Systems',
        finalGrade: 92.0,
        letterGrade: 'A',
        assessmentScores: {
          'Quiz 1': 95.0,
          'Quiz 2': 88.0,
          'Midterm': 94.0,
          'Project': 95.0,
          'Final': 90.0,
        },
        attendancePercentage: 100,
        status: 'passed',
        achievements: ['Best project award', 'Perfect attendance'],
        comments: 'Outstanding student with excellent work ethic',
      ),
    ];
  }

  Future<void> refreshData() async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call
    await Future.delayed(Duration(seconds: 1));

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> createCourseReport(String courseId, Map<String, dynamic> reportData) async {
    await Future.delayed(Duration(seconds: 1));

    final newReport = CourseReport(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      courseId: courseId,
      courseName: reportData['courseName'] ?? '',
      courseCode: reportData['courseCode'] ?? '',
      semester: reportData['semester'] ?? '',
      academicYear: reportData['academicYear'] ?? '',
      instructorId: reportData['instructorId'] ?? '',
      instructorName: reportData['instructorName'] ?? '',
      totalStudents: reportData['totalStudents'] ?? 0,
      completedStudents: reportData['completedStudents'] ?? 0,
      gradeDistribution: Map<String, int>.from(reportData['gradeDistribution'] ?? {}),
      averageGrade: (reportData['averageGrade'] ?? 0.0).toDouble(),
      passRate: (reportData['passRate'] ?? 0.0).toDouble(),
      learningOutcomes: List<String>.from(reportData['learningOutcomes'] ?? []),
      cloAchievement: Map<String, double>.from(reportData['cloAchievement'] ?? {}),
      strengths: reportData['strengths'] ?? '',
      challenges: reportData['challenges'] ?? '',
      improvements: reportData['improvements'] ?? '',
      evidenceFiles: List<String>.from(reportData['evidenceFiles'] ?? []),
      creationDate: DateTime.now(),
      lastModified: DateTime.now(),
      status: 'draft',
    );

    _courseReports.add(newReport);
    notifyListeners();
    return true;
  }

  List<StudentPerformance> getStudentsByCourse(String courseId) {
    return _studentPerformances.where((s) => s.courseId == courseId).toList();
  }

  Map<String, dynamic> getCourseAnalytics(String courseId) {
    final course = _courses.firstWhere((c) => c.id == courseId);
    final evaluations = _evaluations.where((e) => e.courseId == courseId).toList();
    
    return {
      'course': course,
      'totalEvaluations': evaluations.length,
      'averageRating': evaluations.isNotEmpty 
          ? evaluations.fold(0.0, (sum, e) => sum + e.overallRating) / evaluations.length
          : 0.0,
      'evaluationTrend': _getEvaluationTrend(evaluations),
    };
  }

  List<Map<String, dynamic>> _getEvaluationTrend(List<InstructorEvaluation> evaluations) {
    final groupedByWeek = <String, List<InstructorEvaluation>>{};
    
    for (final eval in evaluations) {
      final weekKey = '${eval.submissionDate.year}-W${_getWeekOfYear(eval.submissionDate)}';
      groupedByWeek.putIfAbsent(weekKey, () => []).add(eval);
    }
    
    return groupedByWeek.entries.map((entry) {
      final avgRating = entry.value.fold(0.0, (sum, e) => sum + e.overallRating) / entry.value.length;
      return {
        'week': entry.key,
        'rating': avgRating,
        'count': entry.value.length,
      };
    }).toList();
  }

  int _getWeekOfYear(DateTime date) {
    final startOfYear = DateTime(date.year, 1, 1);
    final dayOfYear = date.difference(startOfYear).inDays;
    return (dayOfYear / 7).ceil();
  }
}