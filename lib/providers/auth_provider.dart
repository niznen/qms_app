// ==================== lib/providers/auth_provider.dart (FIXED) ====================

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/student_models.dart';
import '../models/instructor_models.dart';

enum UserType { student, instructor }

class AuthProvider with ChangeNotifier {
  bool _isAuthenticated = false;
  bool _isLoading = false;
  Student? _currentStudent;
  Instructor? _currentInstructor;
  UserType? _userType;
  String _selectedLanguage = 'en';
  String? _token;

  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  Student? get currentStudent => _currentStudent;
  Instructor? get currentInstructor => _currentInstructor;
  UserType? get userType => _userType;
  String get selectedLanguage => _selectedLanguage;
  String? get token => _token;

  bool get isStudent => _userType == UserType.student;
  bool get isInstructor => _userType == UserType.instructor;

  AuthProvider() {
    _loadSavedState();
  }

  Future<void> _loadSavedState() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('token');
    _selectedLanguage = prefs.getString('language') ?? 'en';
    final userTypeString = prefs.getString('userType');

    if (_token != null && userTypeString != null) {
      _userType = userTypeString == 'student' ? UserType.student : UserType.instructor;
      _isAuthenticated = true;
      
      if (_userType == UserType.student) {
        _loadMockStudent();
      } else {
        _loadMockInstructor();
      }
    }

    notifyListeners();
  }

  void _loadMockStudent() {
    _currentStudent = Student(
      id: '1',
      studentId: 'STU001',
      firstName: 'Ahmad',
      lastName: 'Al-Rashid',
      email: 'ahmad.rashid@example.edu.sa',
      program: 'program_computer_science',
      college: 'college_of_engineering',
      currentSemester: 6,
      gpa: 3.75,
    );
  }

  void _loadMockInstructor() {
    _currentInstructor = Instructor(
      id: '1',
      instructorId: 'INS001',
      firstName: 'Sarah',
      lastName: 'Ahmed',
      email: 'sarah.ahmed@example.edu.sa',
      department: 'Computer Science',
      college: 'College of Engineering',
      position: 'Associate Professor',
      specialization: 'Database Systems, Data Mining',
      officeLocation: 'Engineering Building, Room 205',
      phoneNumber: '+966 11 123 4567',
      qualifications: ['Ph.D. Computer Science', 'M.Sc. Information Technology'],
      hireDate: DateTime(2018, 9, 1),
      overallRating: 4.3,
      totalEvaluations: 156,
    );
  }

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    // Mock authentication logic based on username prefix
    if (username.isNotEmpty && password.isNotEmpty) {
      _token = 'mock_jwt_token_12345';
      _isAuthenticated = true;

      // Determine user type based on username prefix
      if (username.toLowerCase().startsWith('s') || 
          username.toLowerCase().startsWith('stu')) {
        _userType = UserType.student;
        _loadMockStudent();
        _currentInstructor = null;
      } else if (username.toLowerCase().startsWith('t') || 
                 username.toLowerCase().startsWith('ins')) {
        _userType = UserType.instructor;
        _loadMockInstructor();
        _currentStudent = null;
      } else {
        // Default to student for any other username
        _userType = UserType.student;
        _loadMockStudent();
        _currentInstructor = null;
      }

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', _token!);
      await prefs.setString('userType', _userType == UserType.student ? 'student' : 'instructor');

      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<void> logout() async {
    _isAuthenticated = false;
    _currentStudent = null;
    _currentInstructor = null;
    _userType = null;
    _token = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('userType');

    notifyListeners();
  }

  Future<void> setLanguage(String language) async {
    _selectedLanguage = language;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', language);
    notifyListeners();
  }

  String get currentUserName {
    if (_userType == UserType.student) {
      return _currentStudent?.fullName ?? 'Student';
    } else if (_userType == UserType.instructor) {
      return _currentInstructor?.fullName ?? 'Instructor';
    }
    return 'User';
  }

  String get currentUserId {
    if (_userType == UserType.student) {
      return _currentStudent?.studentId ?? '';
    } else if (_userType == UserType.instructor) {
      return _currentInstructor?.instructorId ?? '';
    }
    return '';
  }

  String get currentUserEmail {
    if (_userType == UserType.student) {
      return _currentStudent?.email ?? '';
    } else if (_userType == UserType.instructor) {
      return _currentInstructor?.email ?? '';
    }
    return '';
  }
}