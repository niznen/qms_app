// ==================== lib/models/enhanced_survey_models.dart ====================

import 'package:flutter/material.dart';

class Survey {
  final String id;
  final String title;
  final String titleArabic;
  final String type;
  final String description;
  final String courseId;
  final String courseName;
  final String instructorName;
  final DateTime startDate;
  final DateTime endDate;
  final bool isCompleted;
  final double? rating;
  final String ncaaaStandard; // NEW: Map to NCAAA standards
  final String stakeholderType; // NEW: Student, Faculty, Employer, etc.
  final bool isAnonymous; // NEW: Privacy setting
  final SurveyCategory category; // NEW: Categorize surveys

  Survey({
    required this.id,
    required this.title,
    required this.titleArabic,
    required this.type,
    required this.description,
    required this.courseId,
    required this.courseName,
    required this.instructorName,
    required this.startDate,
    required this.endDate,
    this.isCompleted = false,
    this.rating,
    required this.ncaaaStandard,
    required this.stakeholderType,
    this.isAnonymous = true,
    required this.category,
  });

  bool get isActive =>
      DateTime.now().isAfter(startDate) && DateTime.now().isBefore(endDate);

  factory Survey.fromJson(Map<String, dynamic> json) {
    return Survey(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      titleArabic: json['titleArabic'] ?? '',
      type: json['type'] ?? '',
      description: json['description'] ?? '',
      courseId: json['courseId'] ?? '',
      courseName: json['courseName'] ?? '',
      instructorName: json['instructorName'] ?? '',
      startDate: DateTime.parse(json['startDate']),
      endDate: DateTime.parse(json['endDate']),
      isCompleted: json['isCompleted'] ?? false,
      rating: json['rating']?.toDouble(),
      ncaaaStandard: json['ncaaaStandard'] ?? '',
      stakeholderType: json['stakeholderType'] ?? 'student',
      isAnonymous: json['isAnonymous'] ?? true,
      category: SurveyCategory.fromString(json['category'] ?? 'course_evaluation'),
    );
  }
}

enum SurveyCategory {
  courseEvaluation,
  instructorEvaluation,
  programAssessment,
  institutionalSatisfaction,
  serviceQuality,
  facilityAssessment,
  graduateOutcome,
  employerFeedback;

  static SurveyCategory fromString(String category) {
    switch (category) {
      case 'course_evaluation':
        return SurveyCategory.courseEvaluation;
      case 'instructor_evaluation':
        return SurveyCategory.instructorEvaluation;
      case 'program_assessment':
        return SurveyCategory.programAssessment;
      case 'institutional_satisfaction':
        return SurveyCategory.institutionalSatisfaction;
      case 'service_quality':
        return SurveyCategory.serviceQuality;
      case 'facility_assessment':
        return SurveyCategory.facilityAssessment;
      case 'graduate_outcome':
        return SurveyCategory.graduateOutcome;
      case 'employer_feedback':
        return SurveyCategory.employerFeedback;
      default:
        return SurveyCategory.courseEvaluation;
    }
  }

  String get displayName {
    switch (this) {
      case SurveyCategory.courseEvaluation:
        return 'Course Evaluation';
      case SurveyCategory.instructorEvaluation:
        return 'Instructor Evaluation';
      case SurveyCategory.programAssessment:
        return 'Program Assessment';
      case SurveyCategory.institutionalSatisfaction:
        return 'Institutional Satisfaction';
      case SurveyCategory.serviceQuality:
        return 'Service Quality';
      case SurveyCategory.facilityAssessment:
        return 'Facility Assessment';
      case SurveyCategory.graduateOutcome:
        return 'Graduate Outcome';
      case SurveyCategory.employerFeedback:
        return 'Employer Feedback';
    }
  }

  String get displayNameArabic {
    switch (this) {
      case SurveyCategory.courseEvaluation:
        return 'تقييم المقرر';
      case SurveyCategory.instructorEvaluation:
        return 'تقييم المدرس';
      case SurveyCategory.programAssessment:
        return 'تقييم البرنامج';
      case SurveyCategory.institutionalSatisfaction:
        return 'الرضا المؤسسي';
      case SurveyCategory.serviceQuality:
        return 'جودة الخدمات';
      case SurveyCategory.facilityAssessment:
        return 'تقييم المرافق';
      case SurveyCategory.graduateOutcome:
        return 'مخرجات الخريجين';
      case SurveyCategory.employerFeedback:
        return 'تغذية راجعة من أصحاب العمل';
    }
  }
}

// NEW: KPI Data Model for student-related metrics
class StudentKPI {
  final String id;
  final String name;
  final String nameArabic;
  final String description;
  final double currentValue;
  final double targetValue;
  final String unit;
  final DateTime lastUpdated;
  final KPIStatus status;
  final String ncaaaStandard;
  final List<KPIDataPoint> historicalData;

  StudentKPI({
    required this.id,
    required this.name,
    required this.nameArabic,
    required this.description,
    required this.currentValue,
    required this.targetValue,
    required this.unit,
    required this.lastUpdated,
    required this.status,
    required this.ncaaaStandard,
    required this.historicalData,
  });

  double get achievementPercentage =>
      targetValue > 0 ? (currentValue / targetValue) * 100 : 0;

  factory StudentKPI.fromJson(Map<String, dynamic> json) {
    return StudentKPI(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      nameArabic: json['nameArabic'] ?? '',
      description: json['description'] ?? '',
      currentValue: (json['currentValue'] ?? 0.0).toDouble(),
      targetValue: (json['targetValue'] ?? 0.0).toDouble(),
      unit: json['unit'] ?? '',
      lastUpdated: DateTime.parse(json['lastUpdated']),
      status: KPIStatus.fromString(json['status'] ?? 'on_track'),
      ncaaaStandard: json['ncaaaStandard'] ?? '',
      historicalData: (json['historicalData'] as List<dynamic>?)
          ?.map((item) => KPIDataPoint.fromJson(item))
          .toList() ?? [],
    );
  }
}

enum KPIStatus {
  aboveTarget,
  onTrack,
  belowTarget,
  critical;

  static KPIStatus fromString(String status) {
    switch (status) {
      case 'above_target':
        return KPIStatus.aboveTarget;
      case 'on_track':
        return KPIStatus.onTrack;
      case 'below_target':
        return KPIStatus.belowTarget;
      case 'critical':
        return KPIStatus.critical;
      default:
        return KPIStatus.onTrack;
    }
  }

  Color get color {
    switch (this) {
      case KPIStatus.aboveTarget:
        return Colors.green;
      case KPIStatus.onTrack:
        return Colors.blue;
      case KPIStatus.belowTarget:
        return Colors.orange;
      case KPIStatus.critical:
        return Colors.red;
    }
  }
}

class KPIDataPoint {
  final DateTime date;
  final double value;
  final String period; // semester, year, etc.

  KPIDataPoint({
    required this.date,
    required this.value,
    required this.period,
  });

  factory KPIDataPoint.fromJson(Map<String, dynamic> json) {
    return KPIDataPoint(
      date: DateTime.parse(json['date']),
      value: (json['value'] ?? 0.0).toDouble(),
      period: json['period'] ?? '',
    );
  }
}

// NEW: NCAAA Standards reference
class NCAAStandard {
  final String id;
  final String title;
  final String titleArabic;
  final String description;
  final List<String> requirements;
  final double complianceScore;

  NCAAStandard({
    required this.id,
    required this.title,
    required this.titleArabic,
    required this.description,
    required this.requirements,
    required this.complianceScore,
  });

  static List<NCAAStandard> getStandards() {
    return [
      NCAAStandard(
        id: 'std_1',
        title: 'Mission and Strategic Planning',
        titleArabic: 'الرسالة والتخطيط الاستراتيجي',
        description: 'Institution\'s mission alignment with strategic planning',
        requirements: ['Clear mission statement', 'Strategic plan alignment', 'KPI monitoring'],
        complianceScore: 85.0,
      ),
      NCAAStandard(
        id: 'std_2',
        title: 'Governance and Administration',
        titleArabic: 'الحوكمة والإدارة',
        description: 'Effective governance structures and administrative processes',
        requirements: ['Clear policies', 'Administrative effectiveness', 'Stakeholder involvement'],
        complianceScore: 78.5,
      ),
      NCAAStandard(
        id: 'std_3',
        title: 'Quality Improvement',
        titleArabic: 'التحسين المستمر للجودة',
        description: 'Systematic approach to continuous improvement',
        requirements: ['Quality assurance system', 'Improvement tracking', 'Evidence-based decisions'],
        complianceScore: 92.0,
      ),
      NCAAStandard(
        id: 'std_4',
        title: 'Learning and Teaching',
        titleArabic: 'التعليم والتعلم',
        description: 'Quality of educational programs and teaching methods',
        requirements: ['Program effectiveness', 'Teaching quality', 'Learning outcomes'],
        complianceScore: 88.5,
      ),
      NCAAStandard(
        id: 'std_5',
        title: 'Student Support Services',
        titleArabic: 'خدمات دعم الطلاب',
        description: 'Comprehensive student support and services',
        requirements: ['Student services', 'Support effectiveness', 'Student satisfaction'],
        complianceScore: 82.0,
      ),
      // Add remaining standards...
    ];
  }
}

// NEW: Continuous Improvement Action Model
class ImprovementAction {
  final String id;
  final String title;
  final String description;
  final String source; // survey, audit, review, etc.
  final String assignedTo;
  final DateTime dueDate;
  final DateTime createdDate;
  final ActionStatus status;
  final String priority;
  final List<String> evidenceDocuments;
  final String ncaaaStandard;

  ImprovementAction({
    required this.id,
    required this.title,
    required this.description,
    required this.source,
    required this.assignedTo,
    required this.dueDate,
    required this.createdDate,
    required this.status,
    required this.priority,
    required this.evidenceDocuments,
    required this.ncaaaStandard,
  });

  factory ImprovementAction.fromJson(Map<String, dynamic> json) {
    return ImprovementAction(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      source: json['source'] ?? '',
      assignedTo: json['assignedTo'] ?? '',
      dueDate: DateTime.parse(json['dueDate']),
      createdDate: DateTime.parse(json['createdDate']),
      status: ActionStatus.fromString(json['status'] ?? 'pending'),
      priority: json['priority'] ?? 'medium',
      evidenceDocuments: List<String>.from(json['evidenceDocuments'] ?? []),
      ncaaaStandard: json['ncaaaStandard'] ?? '',
    );
  }
}

enum ActionStatus {
  pending,
  inProgress,
  completed,
  overdue;

  static ActionStatus fromString(String status) {
    switch (status) {
      case 'pending':
        return ActionStatus.pending;
      case 'in_progress':
        return ActionStatus.inProgress;
      case 'completed':
        return ActionStatus.completed;
      case 'overdue':
        return ActionStatus.overdue;
      default:
        return ActionStatus.pending;
    }
  }

  Color get color {
    switch (this) {
      case ActionStatus.pending:
        return Colors.grey;
      case ActionStatus.inProgress:
        return Colors.blue;
      case ActionStatus.completed:
        return Colors.green;
      case ActionStatus.overdue:
        return Colors.red;
    }
  }

  String get displayName {
    switch (this) {
      case ActionStatus.pending:
        return 'Pending';
      case ActionStatus.inProgress:
        return 'In Progress';
      case ActionStatus.completed:
        return 'Completed';
      case ActionStatus.overdue:
        return 'Overdue';
    }
  }
}