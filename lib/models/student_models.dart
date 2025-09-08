class Student {
  final String id;
  final String studentId;
  final String firstName;
  final String lastName;
  final String email;
  final String program;
  final String college;
  final int currentSemester;
  final double gpa;
  final String profilePicture;

  Student({
    required this.id,
    required this.studentId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.program,
    required this.college,
    required this.currentSemester,
    required this.gpa,
    this.profilePicture = '',
  });

  String get fullName => '$firstName $lastName';

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'] ?? '',
      studentId: json['studentId'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      program: json['program'] ?? '',
      college: json['college'] ?? '',
      currentSemester: json['currentSemester'] ?? 1,
      gpa: (json['gpa'] ?? 0.0).toDouble(),
      profilePicture: json['profilePicture'] ?? '',
    );
  }
}

class Course {
  final String id;
  final String code;
  final String name;
  final String nameArabic;
  final int creditHours;
  final String instructor;
  final String instructorArabic;
  final String schedule;
  final String status;
  final double? grade;
  final bool hasEvaluation;
  final DateTime? evaluationDeadline;

  Course({
    required this.id,
    required this.code,
    required this.name,
    required this.nameArabic,
    required this.creditHours,
    required this.instructor,
    required this.instructorArabic,
    required this.schedule,
    required this.status,
    this.grade,
    this.hasEvaluation = false,
    this.evaluationDeadline,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] ?? '',
      code: json['code'] ?? '',
      name: json['name'] ?? '',
      nameArabic: json['nameArabic'] ?? '',
      creditHours: json['creditHours'] ?? 3,
      instructor: json['instructor'] ?? '',
      instructorArabic: json['instructorArabic'] ?? '',
      schedule: json['schedule'] ?? '',
      status: json['status'] ?? 'active',
      grade: json['grade']?.toDouble(),
      hasEvaluation: json['hasEvaluation'] ?? false,
      evaluationDeadline: json['evaluationDeadline'] != null
          ? DateTime.parse(json['evaluationDeadline'])
          : null,
    );
  }
}

class SurveyAdditionalInfo {
  final String key;
  final String value;

  SurveyAdditionalInfo({
    required this.key,
    required this.value,
  });

  factory SurveyAdditionalInfo.fromJson(Map<String, dynamic> json) {
    return SurveyAdditionalInfo(
      key: json['key'] ?? '',
      value: json['value'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'key': key,
      'value': value,
    };
  }
}

class Survey {
  final String id;
  final String type;
  final String subject;
  final String description;
  final String status;
  final DateTime startDate;
  final DateTime endDate;
  final double? rating;
  final List<SurveyAdditionalInfo> additionalInfo;


  Survey({
    required this.id,
    required this.type,
    required this.subject,
    required this.description,
    required this.status,
    required this.startDate,
    required this.endDate,
    this.rating,
    this.additionalInfo = const [],
  });

  bool get isActive =>
      DateTime.now().isAfter(startDate) && DateTime.now().isBefore(endDate);
  
  bool get isCompleted =>
      status == 'completed_status';
  
  String? getInfo(String key) {
    try {
      return additionalInfo.firstWhere((info) => info.key == key).value;
    } catch (e) {
      return null;
    }
  }

  Map<String, String> get additionalInfoMap {
    return Map.fromEntries(
      additionalInfo.map((info) => MapEntry(info.key, info.value)),
    );
  }

  factory Survey.fromJson(Map<String, dynamic> json) {
    return Survey(
      id: json['id'] ?? '',
      type: json['type'] ?? '',
      subject: json['subject'] ?? '',
      description: json['description'] ?? '',
      status: json['status'] ?? '',
      startDate: DateTime.parse(json['startDate']),
      endDate: DateTime.parse(json['endDate']),
      rating: json['rating']?.toDouble(),
      additionalInfo: json['additionalInfo'] != null
          ? (json['additionalInfo'] as List)
              .map((item) => SurveyAdditionalInfo.fromJson(item))
              .toList()
          : [],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'subject': subject,
      'description': description,
      'status': status,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'rating': rating,
      'additionalInfo': additionalInfo.map((info) => info.toJson()).toList(),
    };
  }
}