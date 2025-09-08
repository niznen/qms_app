// ==================== lib/models/instructor_models.dart ====================

class Instructor {
  final String id;
  final String instructorId;
  final String firstName;
  final String lastName;
  final String email;
  final String department;
  final String college;
  final String position; // Professor, Associate Professor, Assistant Professor, etc.
  final String specialization;
  final String officeLocation;
  final String phoneNumber;
  final String profilePicture;
  final List<String> qualifications;
  final DateTime hireDate;
  final double overallRating;
  final int totalEvaluations;

  Instructor({
    required this.id,
    required this.instructorId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.department,
    required this.college,
    required this.position,
    required this.specialization,
    required this.officeLocation,
    required this.phoneNumber,
    this.profilePicture = '',
    this.qualifications = const [],
    required this.hireDate,
    this.overallRating = 0.0,
    this.totalEvaluations = 0,
  });

  String get fullName => '$firstName $lastName';

  factory Instructor.fromJson(Map<String, dynamic> json) {
    return Instructor(
      id: json['id'] ?? '',
      instructorId: json['instructorId'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      department: json['department'] ?? '',
      college: json['college'] ?? '',
      position: json['position'] ?? '',
      specialization: json['specialization'] ?? '',
      officeLocation: json['officeLocation'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      profilePicture: json['profilePicture'] ?? '',
      qualifications: List<String>.from(json['qualifications'] ?? []),
      hireDate: DateTime.parse(json['hireDate']),
      overallRating: (json['overallRating'] ?? 0.0).toDouble(),
      totalEvaluations: json['totalEvaluations'] ?? 0,
    );
  }
}

class InstructorCourse {
  final String id;
  final String code;
  final String name;
  final String nameArabic;
  final int creditHours;
  final String schedule;
  final String semester;
  final String academicYear;
  final int enrolledStudents;
  final String status;
  final String classroom;
  final List<String> teachingMethods;
  final double? averageGrade;
  final bool hasEvaluations;
  final DateTime? evaluationDeadline;
  final int completedEvaluations;
  final int pendingEvaluations;
  final double? courseRating;

  InstructorCourse({
    required this.id,
    required this.code,
    required this.name,
    required this.nameArabic,
    required this.creditHours,
    required this.schedule,
    required this.semester,
    required this.academicYear,
    required this.enrolledStudents,
    required this.status,
    required this.classroom,
    this.teachingMethods = const [],
    this.averageGrade,
    this.hasEvaluations = false,
    this.evaluationDeadline,
    this.completedEvaluations = 0,
    this.pendingEvaluations = 0,
    this.courseRating,
  });

  double get evaluationCompletionRate {
    final total = completedEvaluations + pendingEvaluations;
    return total > 0 ? (completedEvaluations / total) * 100 : 0.0;
  }

  factory InstructorCourse.fromJson(Map<String, dynamic> json) {
    return InstructorCourse(
      id: json['id'] ?? '',
      code: json['code'] ?? '',
      name: json['name'] ?? '',
      nameArabic: json['nameArabic'] ?? '',
      creditHours: json['creditHours'] ?? 3,
      schedule: json['schedule'] ?? '',
      semester: json['semester'] ?? '',
      academicYear: json['academicYear'] ?? '',
      enrolledStudents: json['enrolledStudents'] ?? 0,
      status: json['status'] ?? 'active',
      classroom: json['classroom'] ?? '',
      teachingMethods: List<String>.from(json['teachingMethods'] ?? []),
      averageGrade: json['averageGrade']?.toDouble(),
      hasEvaluations: json['hasEvaluations'] ?? false,
      evaluationDeadline: json['evaluationDeadline'] != null
          ? DateTime.parse(json['evaluationDeadline'])
          : null,
      completedEvaluations: json['completedEvaluations'] ?? 0,
      pendingEvaluations: json['pendingEvaluations'] ?? 0,
      courseRating: json['courseRating']?.toDouble(),
    );
  }
}

class InstructorEvaluation {
  final String id;
  final String courseId;
  final String courseName;
  final String studentId;
  final String studentName;
  final double overallRating;
  final Map<String, double> criteriaRatings;
  final String comments;
  final String strengths;
  final String improvementAreas;
  final DateTime submissionDate;
  final String semester;
  final String academicYear;
  final bool isAnonymous;

  InstructorEvaluation({
    required this.id,
    required this.courseId,
    required this.courseName,
    required this.studentId,
    required this.studentName,
    required this.overallRating,
    required this.criteriaRatings,
    required this.comments,
    required this.strengths,
    required this.improvementAreas,
    required this.submissionDate,
    required this.semester,
    required this.academicYear,
    this.isAnonymous = true,
  });

  factory InstructorEvaluation.fromJson(Map<String, dynamic> json) {
    return InstructorEvaluation(
      id: json['id'] ?? '',
      courseId: json['courseId'] ?? '',
      courseName: json['courseName'] ?? '',
      studentId: json['studentId'] ?? '',
      studentName: json['studentName'] ?? '',
      overallRating: (json['overallRating'] ?? 0.0).toDouble(),
      criteriaRatings: Map<String, double>.from(json['criteriaRatings'] ?? {}),
      comments: json['comments'] ?? '',
      strengths: json['strengths'] ?? '',
      improvementAreas: json['improvementAreas'] ?? '',
      submissionDate: DateTime.parse(json['submissionDate']),
      semester: json['semester'] ?? '',
      academicYear: json['academicYear'] ?? '',
      isAnonymous: json['isAnonymous'] ?? true,
    );
  }
}

class CourseReport {
  final String id;
  final String courseId;
  final String courseName;
  final String courseCode;
  final String semester;
  final String academicYear;
  final String instructorId;
  final String instructorName;
  final int totalStudents;
  final int completedStudents;
  final Map<String, int> gradeDistribution;
  final double averageGrade;
  final double passRate;
  final List<String> learningOutcomes;
  final Map<String, double> cloAchievement;
  final String strengths;
  final String challenges;
  final String improvements;
  final List<String> evidenceFiles;
  final DateTime creationDate;
  final DateTime lastModified;
  final String status; // draft, submitted, approved

  CourseReport({
    required this.id,
    required this.courseId,
    required this.courseName,
    required this.courseCode,
    required this.semester,
    required this.academicYear,
    required this.instructorId,
    required this.instructorName,
    required this.totalStudents,
    required this.completedStudents,
    required this.gradeDistribution,
    required this.averageGrade,
    required this.passRate,
    required this.learningOutcomes,
    required this.cloAchievement,
    required this.strengths,
    required this.challenges,
    required this.improvements,
    required this.evidenceFiles,
    required this.creationDate,
    required this.lastModified,
    required this.status,
  });

  factory CourseReport.fromJson(Map<String, dynamic> json) {
    return CourseReport(
      id: json['id'] ?? '',
      courseId: json['courseId'] ?? '',
      courseName: json['courseName'] ?? '',
      courseCode: json['courseCode'] ?? '',
      semester: json['semester'] ?? '',
      academicYear: json['academicYear'] ?? '',
      instructorId: json['instructorId'] ?? '',
      instructorName: json['instructorName'] ?? '',
      totalStudents: json['totalStudents'] ?? 0,
      completedStudents: json['completedStudents'] ?? 0,
      gradeDistribution: Map<String, int>.from(json['gradeDistribution'] ?? {}),
      averageGrade: (json['averageGrade'] ?? 0.0).toDouble(),
      passRate: (json['passRate'] ?? 0.0).toDouble(),
      learningOutcomes: List<String>.from(json['learningOutcomes'] ?? []),
      cloAchievement: Map<String, double>.from(json['cloAchievement'] ?? {}),
      strengths: json['strengths'] ?? '',
      challenges: json['challenges'] ?? '',
      improvements: json['improvements'] ?? '',
      evidenceFiles: List<String>.from(json['evidenceFiles'] ?? []),
      creationDate: DateTime.parse(json['creationDate']),
      lastModified: DateTime.parse(json['lastModified']),
      status: json['status'] ?? 'draft',
    );
  }
}

class StudentPerformance {
  final String studentId;
  final String studentName;
  final String courseId;
  final String courseName;
  final double finalGrade;
  final String letterGrade;
  final Map<String, double> assessmentScores;
  final int attendancePercentage;
  final String status; // passed, failed, incomplete, withdrawn
  final List<String> achievements;
  final String comments;

  StudentPerformance({
    required this.studentId,
    required this.studentName,
    required this.courseId,
    required this.courseName,
    required this.finalGrade,
    required this.letterGrade,
    required this.assessmentScores,
    required this.attendancePercentage,
    required this.status,
    required this.achievements,
    required this.comments,
  });

  factory StudentPerformance.fromJson(Map<String, dynamic> json) {
    return StudentPerformance(
      studentId: json['studentId'] ?? '',
      studentName: json['studentName'] ?? '',
      courseId: json['courseId'] ?? '',
      courseName: json['courseName'] ?? '',
      finalGrade: (json['finalGrade'] ?? 0.0).toDouble(),
      letterGrade: json['letterGrade'] ?? 'F',
      assessmentScores: Map<String, double>.from(json['assessmentScores'] ?? {}),
      attendancePercentage: json['attendancePercentage'] ?? 0,
      status: json['status'] ?? 'enrolled',
      achievements: List<String>.from(json['achievements'] ?? []),
      comments: json['comments'] ?? '',
    );
  }
}