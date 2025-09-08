import 'package:flutter/material.dart';
import '../models/student_models.dart';

class StudentProvider with ChangeNotifier {
  List<Course> _courses = [];
  List<Survey> _surveys = [];
  bool _isLoading = false;

  List<Course> get courses => _courses;
  List<Survey> get surveys => _surveys;
  bool get isLoading => _isLoading;

  List<Survey> get pendingSurveys =>
      _surveys.where((s) => !s.isCompleted && s.isActive).toList();

  List<Survey> get completedSurveys =>
      _surveys.where((s) => s.isCompleted).toList();

  StudentProvider() {
    _loadMockData();
  }

  void _loadMockData() {
    _courses = [
      Course(
        id: '1',
        code: 'CS401',
        name: 'course_advanced_database_systems',
        nameArabic: 'أنظمة قواعد البيانات المتقدمة',
        creditHours: 3,
        instructor: 'instructor_sarah_ahmed',
        instructorArabic: 'د. سارة أحمد',
        schedule: 'Sun, Tue, Thu 10:00-11:00',
        status: 'active',
        grade: 88.5,
        hasEvaluation: true,
        evaluationDeadline: DateTime.now().add(const Duration(days: 5)),
      ),
      Course(
        id: '2',
        code: 'CS402',
        name: 'course_software_engineering',
        nameArabic: 'هندسة البرمجيات',
        creditHours: 4,
        instructor: 'instructor_mohammed_ali',
        instructorArabic: 'د. محمد علي',
        schedule: 'Mon, Wed 14:00-16:00',
        status: 'active',
        grade: 77.6,
        hasEvaluation: true,
        evaluationDeadline: DateTime.now().add(const Duration(days: 3)),
      ),
      Course(
        id: '3',
        code: 'CS403',
        name: 'course_machine_learning',
        nameArabic: 'تعلم الآلة',
        creditHours: 3,
        instructor: 'instructor_fatima_hassan',
        instructorArabic: 'د. فاطمة حسن',
        schedule: 'Sun, Tue 16:00-17:30',
        status: 'active',
        grade: 92.0,
        hasEvaluation: false,
      ),
    ];

    _surveys = [
      Survey(
        id: '1',
        type: 'course_evaluation',
        subject: 'course_advanced_database_systems',
        description: 'survey_course_evaluation_desc',
        status: 'in_progress_status',
        startDate: DateTime.now().subtract(const Duration(days: 2)),
        endDate: DateTime.now().add(const Duration(days: 5)),
        additionalInfo: [
          SurveyAdditionalInfo(key: 'instructor', value: 'instructor_sarah_ahmed'),
          SurveyAdditionalInfo(key: 'course', value: 'CS401')
        ]
      ),
      Survey(
        id: '2',
        type: 'instructor_evaluation',
        subject: 'instructor_mohammed_ali',
        description: 'survey_instructor_evaluation_desc',
        status: 'in_progress_status',
        startDate: DateTime.now().subtract(const Duration(days: 1)),
        endDate: DateTime.now().add(const Duration(days: 3)),
        additionalInfo: [
          SurveyAdditionalInfo(key: 'course', value: 'course_software_engineering')
        ]
      ),
      Survey(
        id: '3',
        type: 'program_assessment',
        subject: 'program_computer_science',
        description: 'survey_program_assessment_desc',
        status: 'completed_status',
        startDate: DateTime.now().subtract(const Duration(days: 10)),
        endDate: DateTime.now().subtract(const Duration(days: 2)),
        rating: 4.5,
      ),
    ];
  }

  Future<void> refreshData() async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> submitSurveyResponse(String surveyId, Map<String, dynamic> responses) async {
    // Simulate API submission
    await Future.delayed(const Duration(seconds: 1));

    // Mark survey as completed
    final surveyIndex = _surveys.indexWhere((s) => s.id == surveyId);
    if (surveyIndex != -1) {
      // In a real app, you'd update the survey object or refresh from server
      notifyListeners();
      return true;
    }

    return false;
  }
}