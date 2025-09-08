// ==================== lib/utils/app_localizations.dart ====================
import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of(context, AppLocalizations);
  }

  bool get isRTL => locale.languageCode == 'ar';

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // App General
      'app_title': 'QMS Portal',
      'quality_management_system': 'Quality Management System',
      'welcome_back': 'Welcome back',
      'loading': 'Loading...',
      'refresh': 'Refresh',
      'submit': 'Submit',
      'cancel': 'Cancel',
      'close': 'Close',
      'save': 'Save',
      'delete': 'Delete',
      'edit': 'Edit',
      'view_all': 'View All',
      'view_courses': 'View Courses',
      'search': 'Search',
      'filter': 'Filter',
      'sort': 'Sort',
      'required': 'Required',
      'optional': 'Optional',
      'yes': 'Yes',
      'no': 'No',
      'ok': 'OK',
      'done': 'Done',
      'next': 'Next',
      'previous': 'Previous',
      'continue': 'Continue',
      'back': 'Back',
      'status': 'Status',
      'draft': 'Draft',
      
      // Authentication
      'login': 'Login',
      'logout': 'Sign Out',
      'sign_out': 'Sign Out',
      'student_id_email': 'Student ID / Email',
      'password': 'Password',
      'forgot_password': 'Forgot Password?',
      'remember_me': 'Remember Me',
      'demo_credentials': 'Demo Credentials',
      'demo_instructions': 'Use any username and password to login',
      'invalid_credentials': 'Invalid credentials. Please try again.',
      'sign_out_confirm': 'Are you sure you want to sign out of your account?',
      'exit_evaluation': 'Exit Evaluation?',
      'exit': 'Exit',
      'progress_lost': 'Your progress will be lost if you exit now. Are you sure you want to continue?',
      'continue_evaluation': 'Continue Evaluation',
      'login_required': 'Please enter your Student ID or Email',
      'password_required': 'Please enter your password',
      
      // Navigation
      'dashboard': 'Dashboard',
      'courses': 'My Courses',
      'evaluations': 'Evaluations',
      'feedback': 'Feedback & Analytics',
      'profile': 'Profile',
      'home': 'Home',
      'settings': 'Settings',
      'notifications': 'Notifications',
      
      // Dashboard
      'welcome': 'Welcome',
      'quick_actions': 'Quick Actions',
      'pending_evaluations': 'Pending Evaluations',
      'recent_activity': 'Recent Activity',
      'academic_progress': 'Academic Progress',
      'all_caught_up': 'All Caught Up!',
      'no_pending_evaluations': 'No pending evaluations at the moment.',
      'quality_champion_score': 'Quality Champion Score',
      'contribution_quality': 'Your contribution to institutional quality',
      'ncaaa_standards_progress': 'NCAAA Standards Progress',
      'role_institutional_excellence': 'Your role in institutional excellence',
      'quality_engagement': 'Your Quality Engagement',
      'track_contribution': 'Track your contribution to continuous improvement',
      'evaluation_categories': 'Evaluation Categories',
      'share_voice': 'Share your voice across different areas',
      'voice_creates_change': 'Your Voice Creates Change',
      'feedback_drives_improvements': 'See how your feedback drives improvements',
      'quality_insights_tips': 'Quality Insights & Tips',
      'student_view': 'Student View',
      'your_impact': 'Your Impact on Quality',
      'every_feedback_creates_change': 'Every piece of feedback creates positive change',
      
      // Academic Stats
      'gpa': 'GPA',
      'semester': 'Semester',
      'current_semester': 'Current Semester',
      'courses_count': 'Courses',
      'current_courses': 'Current Courses',
      'pending': 'Pending',
      'completed': 'Completed',
      'active_enrollment': 'Active Enrollment',
      'enrolled': 'enrolled',
      'academic_excellence': 'Academic Excellence',
      'academic_excellence_quality': 'Academic Excellence & Quality',
      'in_progress': 'In Progress',
      'total_credits': 'Total Credits',
      'earned_credits': 'Earned Credits',
      'remaining_credits': 'Remaining Credits',
      
      // Courses
      'my_courses': 'My Courses',
      'no_courses_found': 'No courses found',
      'course_code': 'Course Code',
      'credit_hours': 'Credit Hours',
      'classroom': 'Classroom',
      'filter_courses': 'Filter Courses',
      'instructor': 'Instructor',
      'schedule': 'Schedule',
      'current_grade': 'Current Grade',
      'course_details': 'Course Details',
      'evaluation_required': 'Evaluation Required',
      'evaluation_deadline': 'Course evaluation deadline',
      'complete_evaluation': 'Complete Evaluation',
      'course_name': 'Course Name',
      'course_description': 'Course Description',
      'prerequisites': 'Prerequisites',
      'learning_outcomes': 'Learning Outcomes',
      'sort_courses': 'Sort Courses',
      'active_courses': 'Active Courses',
      'courses_with_evaluations': 'Courses with Evaluations',
      'high_grade_courses': 'High Grade Courses (>90%)',
      'highRatedCourses': 'High Rated Courses',
      'alphabetical': 'Alphabetical',
      'by_grade': 'By Grade (High to Low)',
      'by_schedule': 'By Schedule',
      'filter_applied': 'Filter applied',
      'sorted_alphabetically': 'Sorted alphabetically',
      'sorted_by_grade': 'Sorted by grade',
      'sorted_by_schedule': 'Sorted by schedule',
      'clear': 'Clear',
      'apply': 'Apply',
      'not_set': 'Not Set',
      'courseInformation': 'Course Information',
      'enrollment': 'Enrollment',
      'enrolledStudents': 'Enrolled Students',
      'teachingMethods': 'Teaching Methods',
      'viewStudents': 'View Students',
      'noStudentsEnrolled': 'No students enrolled in this course.',
      'finalGrade': 'Final Grade',
      'passed': 'Passed',
      'failed': 'Failed',
      'incomplete': 'Incomplete',
      'withdrawn': 'Withdrawn',

      // Course names
      'course_advanced_database_systems': 'Advanced Database Systems',
      'course_software_engineering': 'Software Engineering',
      'course_machine_learning': 'Machine Learning',

      // Program name
      'program_computer_science': 'Computer Science Program',
      'college_of_engineering': 'College of Engineering',

      // Instructors
      'instructor_sarah_ahmed': 'Dr. Sarah Ahmed',
      'instructor_mohammed_ali': 'Dr. Mohammed Ali',
      'instructor_fatima_hassan': 'Dr. Fatima Hassan',
      
      // Evaluations
      'course_evaluation': 'Course Evaluation',
      'instructor_evaluation': 'Instructor Evaluation',
      'program_assessment': 'Program Assessment',
      'institutional_satisfaction': 'Institutional Satisfaction',
      'service_quality': 'Service Quality',
      'facility_assessment': 'Facility Assessment',
      'graduate_outcome': 'Graduate Outcome',
      'employer_feedback': 'Employer Feedback',
      'evaluation_help': 'Evaluation Help',
      'no_pending_evaluations_msg': 'No pending evaluations',
      'no_completed_evaluations': 'No completed evaluations',
      'completed_evaluations': 'Completed evaluations',
      'completed_evaluations_placeholder': 'Your completed evaluations will appear here',
      'evaluation_submitted': 'Thank you for your feedback! Your evaluation has been submitted successfully.',
      'evaluation_failed': 'Failed to submit evaluation. Please try again.',
      'answer_required': 'Please answer',
      'submit_evaluation': 'Submit Evaluation',
      'next_question': 'Next Question',
      'previous_question': 'Previous Question',
      'question_of': 'of',
      'rate_from_1_to_5': 'Rate from 1 (Poor) to 5 (Excellent):',
      'enter_response_here': 'Enter your response here...',
      'optional_share_thoughts': 'Optional: Share your detailed thoughts',
      'eval_due': 'Eval Due',
      'evaluated': 'Evaluated',
      
      //Surveys
      'survey_course_evaluation_desc': 'Evaluate the course content, teaching methods, and overall experience',
      'survey_instructor_evaluation_desc': 'Rate the instructor\'s teaching effectiveness and communication',
      'survey_program_assessment_desc': 'Overall assessment of the Computer Science program',

      // Survey Questions
      'overall_rating': 'Overall, how would you rate this course?',
      'overall_rating_desc': 'Please provide an overall rating considering all aspects of the course.',
      'content_quality': 'How would you rate the quality of course content?',
      'content_quality_desc': 'Consider the relevance, depth, and organization of the course materials.',
      'instructor_effectiveness': 'How effective was the instructor in teaching this course?',
      'instructor_effectiveness_desc': 'Rate the instructor\'s teaching methods, communication, and availability.',
      'learning_objectives': 'Were the learning objectives clearly communicated?',
      'learning_objectives_desc': 'Consider how well the course objectives were explained and achieved.',
      'course_workload': 'How would you describe the course workload?',
      'course_workload_desc': 'Consider assignments, projects, and study requirements.',
      'teaching_methods': 'How effective were the teaching methods used?',
      'teaching_methods_desc': 'Consider lectures, discussions, activities, and technology use.',
      'course_improvements': 'What suggestions do you have for improving this course?',
      'course_improvements_desc': 'Please provide specific suggestions for course improvement.',
      'additional_comments': 'Any additional comments?',
      'additional_comments_desc': 'Share any other thoughts or feedback about your experience.',
      
      // Rating Labels
      'poor': 'Poor',
      'fair': 'Fair',
      'good': 'Good',
      'very_good': 'Very Good',
      'excellent': 'Excellent',
      'strongly_agree': 'Strongly Agree',
      'agree': 'Agree',
      'neutral': 'Neutral',
      'disagree': 'Disagree',
      'strongly_disagree': 'Strongly Disagree',
      'too_heavy': 'Too Heavy',
      'heavy': 'Heavy',
      'just_right': 'Just Right',
      'light': 'Light',
      'too_light': 'Too Light',
      
      // Profile
      'academic_information': 'Academic Information',
      'performance_overview': 'Performance Overview',
      'app_settings': 'App Settings',
      'support_help': 'Support & Help',
      'program': 'Program',
      'college': 'College',
      'email_address': 'Email Address',
      'academic_year': 'Academic Year',
      'year': 'Year',
      'push_notifications': 'Push Notifications',
      'receive_reminders': 'Receive reminders and updates',
      'dark_mode': 'Dark Mode',
      'use_dark_theme': 'Use dark theme',
      'language': 'Language',
      'data_usage': 'Data Usage',
      'manage_data_usage': 'Manage app data usage',
      'help_center': 'Help Center',
      'contact_support': 'Contact Support',
      'privacy_policy': 'Privacy Policy',
      'about': 'About',
      'edit_profile': 'Edit Profile',
      'first_name': 'First Name',
      'last_name': 'Last Name',
      'student_id': 'Student ID',
      'phone_number': 'Phone Number',
      'address': 'Address',
      'emergency_contact': 'Emergency Contact',
      'take_photo': 'Take Photo',
      'choose_from_gallery': 'Choose from Gallery',
      'remove_photo': 'Remove Photo',
      'select_language': 'Select Language',
      'english': 'English',
      'arabic': 'العربية',
      'current_session': 'Current session',
      'this_month': 'This month',
      'all_time': 'All time',
      'tips_reduce_usage': 'Tips to reduce data usage:',
      'use_wifi': '• Use Wi-Fi when available',
      'download_offline': '• Download content for offline use',
      'compress_images': '• Compress images before upload',
      'send_email': 'Send Email',
      'copy_email': 'Copy Email',
      'email_copied': 'Email copied to clipboard',
      'photo_removed': 'Photo removed',
      'camera_functionality': 'Camera functionality would be implemented here',
      'gallery_functionality': 'Gallery functionality would be implemented here',
      
      // Feedback & Analytics
      'my_feedback': 'My Feedback',
      'analytics': 'Analytics',
      'feedback_history': 'Feedback History',
      'no_feedback_submitted': 'No feedback submitted yet',
      'course_performance': 'Course Performance',
      'feedback_distribution': 'Feedback Distribution',
      'academic_insights': 'Academic Insights',
      'highest_performing_course': 'Highest Performing Course',
      'most_challenging_course': 'Most Challenging Course',
      'overall_satisfaction': 'Overall Satisfaction',
      'avg_rating': 'Avg Rating',
      'avgGrade': 'Avg Grade',
      'general_feedback': 'General Feedback',
      'share_thoughts': 'Share your thoughts about the overall academic experience:',
      'enter_feedback': 'Enter your feedback...',
      'feedback_submitted': 'Thank you for your feedback!',
      'survey': 'Survey',
      'rating': 'Rating',
      'survey_details': 'Survey Details',
      'course': 'Course',
      'share_analytics': 'Share Analytics',
      'analytics_sharing': 'Analytics sharing feature coming soon!',
      'no_feedback_data': 'No feedback data available',
      'performance': 'Performance',
      'courseRating': 'Course Rating',
      'performanceSummary': 'Performance Summary',
      'evaluationRate': 'Evaluation Rate',
      
      // Success Messages
      'profile_updated': 'Profile updated successfully!',
      'notifications_enabled': 'Notifications enabled',
      'notifications_disabled': 'Notifications disabled',
      'dark_mode_enabled': 'Dark mode enabled',
      'dark_mode_disabled': 'Dark mode disabled',
      'language_changed_english': 'Language changed to English',
      'language_changed_arabic': 'Language changed to Arabic',
      'data_refreshed': 'Data refreshed successfully',
      'settings_saved': 'Settings saved',
      'success': 'Success',
      
      // Error Messages
      'error_occurred': 'An error occurred. Please try again.',
      'no_data_available': 'No data available',
      'connection_error': 'Connection error. Please check your internet.',
      'timeout_error': 'Request timeout. Please try again.',
      'server_error': 'Server error. Please try again later.',
      'validation_error': 'Please check your input and try again.',
      
      // Help Content
      'evaluation_help_title': 'How to Complete Evaluations',
      'evaluation_help_content': 'How to Complete Evaluations:\n\n1. Click on a pending evaluation from the list\n2. Answer all required questions (marked with *)\n3. Use the Next/Previous buttons to navigate\n4. Submit when all required fields are completed\n\nTips:\n• Be honest in your responses\n• Provide constructive feedback\n• Complete evaluations before the deadline\n• Your responses are confidential',
      'help': 'Help',
      'frequently_asked_questions': 'Frequently Asked Questions:',
      'faq_complete_evaluations': '• How to complete evaluations?',
      'faq_view_grades': '• How to view my grades?',
      'faq_update_profile': '• How to update my profile?',
      'faq_submit_feedback': '• How to submit feedback?',
      'for_more_help': 'For more help, contact support.',
      'got_it': 'Got it',
      'contact_info': 'Get in touch with our support team:',
      'support_email': 'support@university.edu.sa',
      'support_phone': '+966 11 123 4567',
      'support_hours': 'Sun-Thu: 8:00 AM - 6:00 PM',
      'privacy_content': 'This app respects your privacy and is committed to protecting your personal information. We collect and use your data only for educational purposes and to improve your academic experience. Your evaluation responses are confidential and used only for quality improvement purposes. We do not share your personal information with third parties without your consent.',
      'app_description': 'Quality Management System Student Portal helps you manage your academic evaluations, track your progress, and provide feedback to improve educational quality.',
      
      // Activity Messages
      'evaluation_completed': 'Evaluation Completed',
      'grade_updated': 'Grade Updated',
      'new_announcement': 'New Announcement',
      'posted_update': 'posted an update',
      'hours_ago': 'hours ago',
      'days_ago': 'days ago',
      'days_left': 'days left',
      'day_ago': 'day ago',
      'hour_ago': 'hour ago',
      'minutes_ago': 'minutes ago',
      'just_now': 'just now',
      'due': 'due',
      'today': 'today',
      'yesterday': 'yesterday',
      
      // Days and Times
      'sun': 'Sun',
      'mon': 'Mon',
      'tue': 'Tue',
      'wed': 'Wed',
      'thu': 'Thu',
      'fri': 'Fri',
      'sat': 'Sat',
      'sunday': 'Sunday',
      'monday': 'Monday',
      'tuesday': 'Tuesday',
      'wednesday': 'Wednesday',
      'thursday': 'Thursday',
      'friday': 'Friday',
      'saturday': 'Saturday',
      
      //Menu
      'main_navigation': 'Main Navigation',
      'academic': 'Academic',
      'grades_transcripts': 'Grades & Transcripts',

      // Quality & NCAAA Related
      'mission_planning': 'Mission & Planning',
      'governance_administration': 'Governance & Administration',
      'quality_improvement': 'Quality Improvement',
      'learning_teaching': 'Learning & Teaching',
      'student_services': 'Student Support Services',
      'learning_resources': 'Learning Resources',
      'community_partnership': 'Community Partnership',
      'ncaaa_compliance': 'NCAAA Compliance',
      'institutional_effectiveness': 'Institutional Effectiveness',
      'survey_participation': 'Survey participation',
      'feedback_evaluations': 'Feedback & evaluations',
      'course_evaluations': 'Course evaluations',
      'service_feedback': 'Service feedback',
      'resource_evaluation': 'Resource evaluation',
      'completion_rate': 'Survey Completion',
      'feedback_quality': 'Feedback Quality',
      'response_time': 'Response Time',
      'days': 'days',
      'complete_pending': 'Complete Pending Evaluations',
      'pending_evaluations_desc': 'You have 2 course evaluations due this week. Your input helps improve teaching quality.',
      'quality_champion_status': 'Quality Champion Status',
      'quality_champion_desc': 'Complete 2 more evaluations this month to earn Quality Champion badge!',
      'feedback_impact': 'Feedback Impact',
      'feedback_impact_desc': 'Your recent feedback contributed to 3 successful improvements across campus.',
      'take_action': 'Take Action',
      
      // Improvement Actions
      'extended_library_hours': 'Extended Library Hours',
      'library_hours_desc': 'Library now opens 2 hours earlier based on student feedback about study space availability.',
      'enhanced_wifi': 'Enhanced WiFi Coverage',
      'wifi_desc': 'Additional WiFi access points installed in common areas after connectivity complaints.',
      'course_material_updates': 'Course Material Updates',
      'material_updates_desc': 'CS401 curriculum revised to include latest industry practices based on student suggestions.',
      'student_facility_survey': 'Student Facility Survey',
      'student_feedback_source': 'Student Feedback',
      'course_evaluation_source': 'Course Evaluation',
      'improved_study_environment': 'Improved study environment',
      'better_learning_experience': 'Better learning experience',
      'more_relevant_content': 'More relevant content',
      'completed_status': 'Completed',
      'in_progress_status': 'In Progress',
      'planned_status': 'Planned',
      'quality_alignment': 'Quality Alignment',
      'courses_aligned': 'Your courses aligned with quality standards',

      // Instructor Specific
      'doctor': 'Dr.',
      'instructor_menu': 'Instructor Menu',
      'active': 'Active',
      'students': 'Students',
      'received': 'Received',
      'reports': 'Reports',
      'no_evaluations_yet': 'No evaluations yet',
      'no_comments': 'No comments',
      'submitted': 'Submitted',
      'anonymous': 'Anonymous',
      'strengths': 'Strengths',
      'improvements': 'Improvements',
      'detailed_ratings': 'Detailed Ratings',
      'recent_evaluations': 'Recent Evaluations',
      'pending_tasks': 'Pending Tasks',
      'all_tasks_completed': 'All tasks completed!',
      'course_report': 'Course Report',
      'create_report': 'Create Report',
      'create_report_description': 'Generate a comprehensive report for your courses',
      'report_creation_started': 'Report creation started',
      'add_course': 'Add Course',
      'add_course_description': 'Add a new course to your teaching portfolio',
      'course_addition_not_available': 'Course addition is not available at this time',
      'analytics_description': 'View detailed analytics for your courses',
      'total_courses': 'Total Courses',
      'total_evaluations': 'Total Evaluations',
      'average_rating': 'Average Rating',
      'averageGrade': 'Average Grade',
      'view_details': 'View Details',
      'export_data': 'Export Data',
      'select_data_to_export': 'Select data to export',
      'course_data': 'Course Data',
      'evaluation_data': 'Evaluation Data',
      'student_grades': 'Student Grades',
      'export_started': 'Export started',
      'evaluation_help_text': 'Evaluations help you understand student feedback and improve your teaching methods. View detailed analytics and track your progress over time.',
      'how_to_create_report': 'How to create a report?',
      'how_to_view_evaluations': 'How to view evaluations?',
      'how_to_export_data': 'How to export data?',
      'how_to_update_profile': 'How to update profile?',
      'contact_us': 'Contact Us',
      'get_in_touch_with_support': 'Get in touch with our support team',
      'create_course_report': 'Create a report for your courses',
      'view_analytics': 'View Analytics',
      'course_performance_analytics': 'Course performance analytics',
      'export_course_data': 'Export your course data',
      'help_and_support': 'Help & Support',
      
      
      // Instructor Evaluations
      'all_courses': 'All Courses',
      'no_evaluations_data': 'No evaluations data available',
      'no_feedback_yet': 'No feedback yet',
      'positive_ratings': 'Positive Ratings',
      'rating_distribution': 'Rating Distribution',
      'criteria_breakdown': 'Criteria Breakdown',
      'rating_trends': 'Rating Trends',
      'comments': 'Comments',
      
      // Instructor Profile
      'professional_information': 'Professional Information',
      'contact_information': 'Contact Information',
      'qualifications': 'Qualifications',
      'teaching_performance': 'Teaching Performance',
      'instructor_id': 'Instructor ID',
      'department': 'Department',
      'specialization': 'Specialization',
      'position': 'Position',
      'office_location': 'Office Location',
      'years_of_service': 'Years of Service',
      'years': 'years',
      'receive_notifications': 'Receive notifications and updates',

      'view': 'View',
      'more': 'More',
      'create': 'Create',
      'add': 'Add',
      'update': 'Update',
      'complete': 'Complete',
      'export': 'Export',
      'copy': 'Copy',
      'copied': 'Copied',
      'call': 'Call',
      
      'confirm_sign_out': 'Are you sure you want to sign out?',

},
    
    'ar': {
      // App General
      'app_title': 'بوابة نظام إدارة الجودة',
      'quality_management_system': 'نظام إدارة الجودة',
      'welcome_back': 'مرحباً بعودتك',
      'loading': 'جاري التحميل...',
      'refresh': 'تحديث',
      'submit': 'إرسال',
      'cancel': 'إلغاء',
      'close': 'إغلاق',
      'save': 'حفظ',
      'delete': 'حذف',
      'edit': 'تعديل',
      'view_all': 'عرض الكل',
      'view_courses': 'عرض المقررات',
      'search': 'بحث',
      'filter': 'تصفية',
      'sort': 'ترتيب',
      'required': 'مطلوب',
      'optional': 'اختياري',
      'yes': 'نعم',
      'no': 'لا',
      'ok': 'موافق',
      'done': 'تم',
      'next': 'التالي',
      'previous': 'السابق',
      'continue': 'متابعة',
      'back': 'رجوع',
      'status': 'الحالة',
      'draft': 'مسودة',
      
      // Authentication
      'login': 'تسجيل الدخول',
      'logout': 'تسجيل الخروج',
      'sign_out': 'تسجيل الخروج',
      'student_id_email': 'رقم الطالب / البريد الإلكتروني',
      'password': 'كلمة المرور',
      'forgot_password': 'نسيت كلمة المرور؟',
      'remember_me': 'تذكرني',
      'demo_credentials': 'بيانات تجريبية',
      'demo_instructions': 'استخدم أي اسم مستخدم وكلمة مرور للدخول',
      'invalid_credentials': 'بيانات الدخول غير صحيحة. يرجى المحاولة مرة أخرى.',
      'sign_out_confirm': 'هل أنت متأكد من تسجيل الخروج من حسابك؟',
      'exit_evaluation': 'إنهاء التقييم؟',
      'exit': 'إنهاء',
      'progress_lost': 'سيتم فقدان تقدمك إذا خرجت الآن. هل أنت متأكد من المتابعة؟',
      'continue_evaluation': 'متابعة التقييم',
      'login_required': 'يرجى إدخال رقم الطالب أو البريد الإلكتروني',
      'password_required': 'يرجى إدخال كلمة المرور',
      
      // Navigation
      'dashboard': 'لوحة التحكم',
      'courses': 'مقرراتي',
      'evaluations': 'التقييمات',
      'feedback': 'التغذية الراجعة والتحليلات',
      'profile': 'الملف الشخصي',
      'home': 'الرئيسية',
      'settings': 'الإعدادات',
      'notifications': 'الإشعارات',
      
      // Dashboard
      'welcome': 'مرحباً',
      'quick_actions': 'إجراءات سريعة',
      'pending_evaluations': 'التقييمات المعلقة',
      'recent_activity': 'النشاط الأخير',
      'academic_progress': 'التقدم الأكاديمي',
      'all_caught_up': 'جميع المهام مكتملة!',
      'no_pending_evaluations': 'لا توجد تقييمات معلقة في الوقت الحالي.',
      'quality_champion_score': 'نقاط بطل الجودة',
      'contribution_quality': 'مساهمتك في جودة المؤسسة',
      'ncaaa_standards_progress': 'تقدم معايير المركز الوطني للتقويم والاعتماد الأكاديمي',
      'role_institutional_excellence': 'دورك في التميز المؤسسي',
      'quality_engagement': 'مشاركتك في الجودة',
      'track_contribution': 'تتبع مساهمتك في التحسين المستمر',
      'evaluation_categories': 'فئات التقييم',
      'share_voice': 'شارك صوتك عبر المجالات المختلفة',
      'voice_creates_change': 'صوتك يصنع التغيير',
      'feedback_drives_improvements': 'شاهد كيف تؤدي ملاحظاتك إلى التحسينات',
      'quality_insights_tips': 'رؤى ونصائح الجودة',
      'student_view': 'رؤية الطالب',
      'your_impact': 'تأثيرك على الجودة',
      'every_feedback_creates_change': 'كل تغذية راجعة تخلق تغييراً إيجابياً',
      
      // Academic Stats
      'gpa': 'المعدل التراكمي',
      'semester': 'الفصل الدراسي',
      'current_semester': 'الفصل الدراسي الحالي',
      'courses_count': 'المقررات',
      'current_courses': 'المقررات الحالية',
      'pending': 'معلق',
      'completed': 'مكتمل',
      'active_enrollment': 'التسجيل النشط',
      'enrolled': 'مسجل',
      'academic_excellence': 'التميز الأكاديمي',
      'academic_excellence_quality': 'التميز الأكاديمي والجودة',
      'in_progress': 'قيد التنفيذ',
      'total_credits': 'إجمالي الوحدات',
      'earned_credits': 'الوحدات المكتسبة',
      'remaining_credits': 'الوحدات المتبقية',
      
      // Courses
      'my_courses': 'مقرراتي',
      'no_courses_found': 'لم يتم العثور على مقررات',
      'course_code': 'رمز المقرر',
      'credit_hours': 'الساعات المعتمدة',
      'classroom': 'فصل دراسي',
      'instructor': 'المدرس',
      'schedule': 'المواعيد',
      'current_grade': 'الدرجة الحالية',
      'course_details': 'تفاصيل المقرر',
      'evaluation_required': 'تقييم مطلوب',
      'evaluation_deadline': 'موعد انتهاء تقييم المقرر',
      'complete_evaluation': 'إكمال التقييم',
      'course_name': 'اسم المقرر',
      'course_description': 'وصف المقرر',
      'prerequisites': 'المتطلبات السابقة',
      'learning_outcomes': 'مخرجات التعلم',
      'filter_courses': 'تصفية المقررات',
      'sort_courses': 'ترتيب المقررات',
      'active_courses': 'المقررات النشطة',
      'courses_with_evaluations': 'المقررات مع التقييمات',
      'high_grade_courses': 'المقررات عالية الدرجات (أكثر من 90%)',
      'highRatedCourses': 'المقررات الأعلى تقييماً',
      'alphabetical': 'أبجدياً',
      'by_grade': 'حسب الدرجة (عالي إلى منخفض)',
      'by_schedule': 'حسب المواعيد',
      'filter_applied': 'تم تطبيق التصفية',
      'sorted_alphabetically': 'تم الترتيب أبجدياً',
      'sorted_by_grade': 'تم الترتيب حسب الدرجة',
      'sorted_by_schedule': 'تم الترتيب حسب المواعيد',
      'clear': 'مسح',
      'apply': 'تطبيق',
      'not_set': 'لم يتم تعيينه',
      'courseInformation': 'معلومات المقرر',
      'enrollment': 'التسجيل',
      'enrolledStudents': 'الطلاب المسجلون',
      'teachingMethods': 'أساليب التدريس',
      'viewStudents': 'عرض الطلاب',
      'noStudentsEnrolled': 'لا يوجد طلاب مسجلون في هذا المقرر.',
      'finalGrade': 'الدرجة النهائية',
      'passed': 'ناجح',
      'failed': 'راسب',
      'incomplete': 'غير مكتمل',
      'withdrawn': 'منسحب',

    // Course names
      'course_advanced_database_systems': 'أنظمة قواعد البيانات المتقدمة',
      'course_software_engineering': 'هندسة البرمجيات',
      'course_machine_learning': 'تعلم الآلة',

      // Instructors
      'instructor_sarah_ahmed': 'د. سارة أحمد',
      'instructor_mohammed_ali': 'د. محمد علي',
      'instructor_fatima_hassan': 'د. فاطمة حسن',

      // Program name
      'program_computer_science': 'برنامج علوم الحاسب',
      'college_of_engineering': 'كلية الهندسة',

      // Evaluations
      'course_evaluation': 'تقييم المقرر',
      'instructor_evaluation': 'تقييم المدرس',
      'program_assessment': 'تقييم البرنامج',
      'institutional_satisfaction': 'الرضا المؤسسي',
      'service_quality': 'جودة الخدمات',
      'facility_assessment': 'تقييم المرافق',
      'graduate_outcome': 'مخرجات الخريجين',
      'employer_feedback': 'تغذية راجعة من أرباب العمل',
      'evaluation_help': 'مساعدة التقييم',
      'no_pending_evaluations_msg': 'لا توجد تقييمات معلقة',
      'no_completed_evaluations': 'لا توجد تقييمات مكتملة',
      'completed_evaluations': 'التقييمات المكتملة',
      'completed_evaluations_placeholder': 'تقييماتك المكتملة ستظهر هنا',
      'evaluation_submitted': 'شكراً لك على ملاحظاتك! تم إرسال تقييمك بنجاح.',
      'evaluation_failed': 'فشل في إرسال التقييم. يرجى المحاولة مرة أخرى.',
      'answer_required': 'يرجى الإجابة على',
      'submit_evaluation': 'إرسال التقييم',
      'next_question': 'السؤال التالي',
      'previous_question': 'السؤال السابق',
      'question_of': 'من',
      'rate_from_1_to_5': 'قيم من 1 (ضعيف) إلى 5 (ممتاز):',
      'enter_response_here': 'أدخل إجابتك هنا...',
      'optional_share_thoughts': 'اختياري: شارك أفكارك التفصيلية',
      'eval_due': 'تقييم مستحق',
      'evaluated': 'تم تقييمهم',
      
      //Surveys
      'survey_course_evaluation_desc': 'قيم محتوى المقرر وطرق التدريس والتجربة العامة',
      'survey_instructor_evaluation_desc': 'قيم فعالية التدريس والتواصل للمدرس',
      'survey_program_assessment_desc': 'تقييم شامل لبرنامج علوم الحاسب',


      // Survey Questions
      'overall_rating': 'بشكل عام، كيف تقيم هذا المقرر؟',
      'overall_rating_desc': 'يرجى تقديم تقييم شامل مع مراعاة جميع جوانب المقرر.',
      'content_quality': 'كيف تقيم جودة محتوى المقرر؟',
      'content_quality_desc': 'اعتبر مدى صلة وعمق وتنظيم مواد المقرر.',
      'instructor_effectiveness': 'مدى فعالية المدرس في تدريس هذا المقرر؟',
      'instructor_effectiveness_desc': 'قيم طرق التدريس والتواصل وتوفر المدرس.',
      'learning_objectives': 'هل تم توضيح أهداف التعلم بوضوح؟',
      'learning_objectives_desc': 'اعتبر مدى وضوح شرح أهداف المقرر وتحقيقها.',
      'course_workload': 'كيف تصف عبء العمل في المقرر؟',
      'course_workload_desc': 'اعتبر الواجبات والمشاريع ومتطلبات الدراسة.',
      'teaching_methods': 'مدى فعالية طرق التدريس المستخدمة؟',
      'teaching_methods_desc': 'اعتبر المحاضرات والمناقشات والأنشطة واستخدام التكنولوجيا.',
      'course_improvements': 'ما اقتراحاتك لتحسين هذا المقرر؟',
      'course_improvements_desc': 'يرجى تقديم اقتراحات محددة لتحسين المقرر.',
      'additional_comments': 'أي تعليقات إضافية؟',
      'additional_comments_desc': 'شارك أي أفكار أو ملاحظات أخرى حول تجربتك.',
      
      // Rating Labels
      'poor': 'ضعيف',
      'fair': 'مقبول',
      'good': 'جيد',
      'very_good': 'جيد جداً',
      'excellent': 'ممتاز',
      'strongly_agree': 'أوافق بشدة',
      'agree': 'أوافق',
      'neutral': 'محايد',
      'disagree': 'لا أوافق',
      'strongly_disagree': 'لا أوافق بشدة',
      'too_heavy': 'ثقيل جداً',
      'heavy': 'ثقيل',
      'just_right': 'مناسب',
      'light': 'خفيف',
      'too_light': 'خفيف جداً',
      
      // Profile
      'academic_information': 'المعلومات الأكاديمية',
      'performance_overview': 'نظرة عامة على الأداء',
      'app_settings': 'إعدادات التطبيق',
      'support_help': 'الدعم والمساعدة',
      'program': 'البرنامج',
      'college': 'الكلية',
      'email_address': 'عنوان البريد الإلكتروني',
      'academic_year': 'السنة الأكاديمية',
      'year': 'سنة',
      'push_notifications': 'الإشعارات الفورية',
      'receive_reminders': 'تلقي التذكيرات والتحديثات',
      'dark_mode': 'الوضع الداكن',
      'use_dark_theme': 'استخدام الوضع الداكن',
      'language': 'اللغة',
      'data_usage': 'استخدام البيانات',
      'manage_data_usage': 'ادارة استخدام التطبيق للبيانات',
      'help_center': 'مركز المساعدة',
      'contact_support': 'اتصل بالدعم',
      'privacy_policy': 'سياسة الخصوصية',
      'about': 'حول التطبيق',
      'edit_profile': 'تعديل الملف الشخصي',
      'first_name': 'الاسم الأول',
      'last_name': 'اسم العائلة',
      'student_id': 'رقم الطالب',
      'phone_number': 'رقم الهاتف',
      'address': 'العنوان',
      'emergency_contact': 'جهة اتصال للطوارئ',
      'take_photo': 'التقاط صورة',
      'choose_from_gallery': 'اختيار من المعرض',
      'remove_photo': 'إزالة الصورة',
      'select_language': 'اختيار اللغة',
      'english': 'English',
      'arabic': 'العربية',
      'current_session': 'الجلسة الحالية',
      'this_month': 'هذا الشهر',
      'all_time': 'كل الأوقات',
      'tips_reduce_usage': 'نصائح لتقليل استخدام البيانات:',
      'use_wifi': '• استخدم الواي فاي عند الإمكان',
      'download_offline': '• حمل المحتوى للاستخدام غير المتصل',
      'compress_images': '• اضغط الصور قبل التحميل',
      'send_email': 'إرسال بريد إلكتروني',
      'copy_email': 'نسخ البريد الإلكتروني',
      'email_copied': 'تم نسخ البريد الإلكتروني للحافظة',
      'photo_removed': 'تم إزالة الصورة',
      'camera_functionality': 'سيتم تنفيذ وظيفة الكاميرا هنا',
      'gallery_functionality': 'سيتم تنفيذ وظيفة المعرض هنا',
      
      // Feedback & Analytics
      'my_feedback': 'تغذيتي الراجعة',
      'analytics': 'التحليلات',
      'feedback_history': 'تاريخ التغذية الراجعة',
      'no_feedback_submitted': 'لم يتم إرسال أي تغذية راجعة بعد',
      'course_performance': 'أداء المقررات',
      'feedback_distribution': 'توزيع التغذية الراجعة',
      'academic_insights': 'رؤى أكاديمية',
      'highest_performing_course': 'أفضل مقرر أداءً',
      'most_challenging_course': 'أكثر مقرر تحدياً',
      'overall_satisfaction': 'الرضا العام',
      'avg_rating': 'متوسط التقييم',
      'avgGrade': 'متوسط الدرجة',
      'general_feedback': 'تغذية راجعة عامة',
      'share_thoughts': 'شارك أفكارك حول التجربة الأكاديمية العامة:',
      'enter_feedback': 'أدخل تغذيتك الراجعة...',
      'feedback_submitted': 'شكراً لك على تغذيتك الراجعة!',
      'survey': 'استطلاع',
      'rating': 'التقييم',
      'survey_details': 'تفاصيل الاستطلاع',
      'course': 'المقرر',
      'share_analytics': 'مشاركة التحليلات',
      'analytics_sharing': 'ميزة مشاركة التحليلات قريباً!',
      'no_feedback_data': 'لا توجد بيانات تغذية راجعة متاحة',
      'performance': 'الأداء',
      'courseRating': 'تقييم المقرر',
      'performanceSummary': 'ملخص الأداء',
      'evaluationRate': 'معدل التقييم',
      
      // Success Messages
      'profile_updated': 'تم تحديث الملف الشخصي بنجاح!',
      'notifications_enabled': 'تم تفعيل الإشعارات',
      'notifications_disabled': 'تم إلغاء تفعيل الإشعارات',
      'dark_mode_enabled': 'تم تفعيل الوضع الداكن',
      'dark_mode_disabled': 'تم إلغاء تفعيل الوضع الداكن',
      'language_changed_english': 'تم تغيير اللغة إلى الإنجليزية',
      'language_changed_arabic': 'تم تغيير اللغة إلى العربية',
      'data_refreshed': 'تم تحديث البيانات بنجاح',
      'settings_saved': 'تم حفظ الإعدادات',
      'success': 'تم بنجاح',
      
      // Error Messages
      'error_occurred': 'حدث خطأ. يرجى المحاولة مرة أخرى.',
      'no_data_available': 'لا توجد بيانات متاحة',
      'connection_error': 'خطأ في الاتصال. يرجى التحقق من الإنترنت.',
      'timeout_error': 'انتهت مهلة الطلب. يرجى المحاولة مرة أخرى.',
      'server_error': 'خطأ في الخادم. يرجى المحاولة لاحقاً.',
      'validation_error': 'يرجى التحقق من البيانات المدخلة والمحاولة مرة أخرى.',
      
      // Help Content
      'evaluation_help_title': 'كيفية إكمال التقييمات',
      'evaluation_help_content': 'كيفية إكمال التقييمات:\n\n١. انقر على تقييم معلق من القائمة\n٢. أجب على جميع الأسئلة المطلوبة (المميزة بـ *)\n٣. استخدم أزرار التالي/السابق للتنقل\n٤. أرسل عند إكمال جميع الحقول المطلوبة\n\nنصائح:\n• كن صادقاً في إجاباتك\n• قدم تغذية راجعة بناءة\n• أكمل التقييمات قبل الموعد النهائي\n• إجاباتك سرية',
      'help': 'المساعدة',
      'frequently_asked_questions': 'الأسئلة الشائعة:',
      'faq_complete_evaluations': '• كيفية إكمال التقييمات؟',
      'faq_view_grades': '• كيفية عرض درجاتي؟',
      'faq_update_profile': '• كيفية تحديث ملفي الشخصي؟',
      'faq_submit_feedback': '• كيفية إرسال التغذية الراجعة؟',
      'for_more_help': 'للمزيد من المساعدة، اتصل بالدعم.',
      'got_it': 'فهمت',
      'contact_info': 'تواصل مع فريق الدعم لدينا:',
      'support_email': 'support@university.edu.sa',
      'support_phone': '+966 11 123 4567',
      'support_hours': 'الأحد-الخميس: 8:00 ص - 6:00 م',
      'privacy_content': 'يحترم هذا التطبيق خصوصيتك ويلتزم بحماية معلوماتك الشخصية. نحن نجمع ونستخدم بياناتك فقط للأغراض التعليمية ولتحسين تجربتك الأكاديمية. إجاباتك في التقييمات سرية وتُستخدم فقط لأغراض تحسين الجودة. لا نشارك معلوماتك الشخصية مع أطراف ثالثة دون موافقتك.',
      'app_description': 'تساعدك بوابة الطالب لنظام إدارة الجودة في إدارة تقييماتك الأكاديمية وتتبع تقدمك وتقديم التغذية الراجعة لتحسين الجودة التعليمية.',
      
      // Activity Messages
      'evaluation_completed': 'تم إكمال التقييم',
      'grade_updated': 'تم تحديث الدرجة',
      'new_announcement': 'إعلان جديد',
      'posted_update': 'نشر تحديثاً',
      'hours_ago': 'منذ ساعات',
      'days_ago': 'منذ أيام',
      'days_left': 'أيام متبقية',
      'day_ago': 'منذ يوم',
      'hour_ago': 'منذ ساعة',
      'minutes_ago': 'منذ دقائق',
      'just_now': 'الآن',
      'due': 'مستحق',
      'today': 'اليوم',
      'yesterday': 'أمس',
      
      // Days and Times
      'sun': 'أحد',
      'mon': 'اثنين',
      'tue': 'ثلاثاء',
      'wed': 'أربعاء',
      'thu': 'خميس',
      'fri': 'جمعة',
      'sat': 'سبت',
      'sunday': 'الأحد',
      'monday': 'الاثنين',
      'tuesday': 'الثلاثاء',
      'wednesday': 'الأربعاء',
      'thursday': 'الخميس',
      'friday': 'الجمعة',
      'saturday': 'السبت',

      //Menu
      'main_navigation': 'التصفح الرئيسي',
      'academic': 'القسم الأكاديمي',
      'grades_transcripts': 'الدرجات والنتائج',

      
      // Quality & NCAAA Related
      'mission_planning': 'الرسالة والتخطيط الاستراتيجي',
      'governance_administration': 'الحوكمة والإدارة',
      'quality_improvement': 'التحسين المستمر للجودة',
      'learning_teaching': 'التعليم والتعلم',
      'student_services': 'خدمات دعم الطلاب',
      'learning_resources': 'مصادر التعلم',
      'community_partnership': 'الشراكة المجتمعية',
      'ncaaa_compliance': 'الامتثال لمعايير المركز الوطني',
      'institutional_effectiveness': 'الفعالية المؤسسية',
      'survey_participation': 'المشاركة في الاستطلاعات',
      'feedback_evaluations': 'التغذية الراجعة والتقييمات',
      'course_evaluations': 'تقييمات المقررات',
      'service_feedback': 'تغذية راجعة عن الخدمات',
      'resource_evaluation': 'تقييم المصادر',
      'completion_rate': 'معدل الإكمال',
      'feedback_quality': 'جودة التغذية الراجعة',
      'response_time': 'وقت الاستجابة',
      'days': 'أيام',
      'complete_pending': 'أكمل التقييمات المعلقة',
      'pending_evaluations_desc': 'لديك تقييمان لمقررات مستحقان هذا الأسبوع. مدخلاتك تساعد في تحسين جودة التدريس.',
      'quality_champion_status': 'حالة بطل الجودة',
      'quality_champion_desc': 'أكمل تقييمين إضافيين هذا الشهر لتحصل على شارة بطل الجودة!',
      'feedback_impact': 'تأثير التغذية الراجعة',
      'feedback_impact_desc': 'ساهمت تغذيتك الراجعة الأخيرة في ٣ تحسينات ناجحة عبر الحرم الجامعي.',
      'take_action': 'اتخذ إجراءً',
      
      // Improvement Actions
      'extended_library_hours': 'تمديد ساعات المكتبة',
      'library_hours_desc': 'تفتح المكتبة الآن ساعتين أبكر بناءً على تغذية راجعة من الطلاب حول توفر أماكن الدراسة.',
      'enhanced_wifi': 'تحسين تغطية الواي فاي',
      'wifi_desc': 'تم تركيب نقاط واي فاي إضافية في المناطق العامة بعد شكاوى الاتصال.',
      'course_material_updates': 'تحديثات مواد المقرر',
      'material_updates_desc': 'تم مراجعة منهج CS401 لتضمين أحدث ممارسات الصناعة بناءً على اقتراحات الطلاب.',
      'student_facility_survey': 'استطلاع مرافق الطلاب',
      'student_feedback_source': 'تغذية راجعة من الطلاب',
      'course_evaluation_source': 'تقييم المقرر',
      'improved_study_environment': 'بيئة دراسية محسنة',
      'better_learning_experience': 'تجربة تعلم أفضل',
      'more_relevant_content': 'محتوى أكثر صلة',
      'completed_status': 'مكتمل',
      'in_progress_status': 'قيد التنفيذ',
      'planned_status': 'مخطط',
      'quality_alignment': 'توافق الجودة',
      'courses_aligned': 'دوراتك متوافقة مع معايير الجودة',

       // Instructor Specific
      'doctor': 'د.',
      'instructor_menu': 'قائمة المدرس',
      'active': 'نشط',
      'students': 'الطلاب',
      'received': 'مستلم',
      'reports': 'التقارير',
      'no_evaluations_yet': 'لا توجد تقييمات بعد',
      'no_comments': 'لا توجد تعليقات',
      'submitted': 'مرسل',
      'anonymous': 'مجهول',
      'strengths': 'نقاط القوة',
      'improvements': 'التحسينات',
      'detailed_ratings': 'التقييمات التفصيلية',
      'recent_evaluations': 'التقييمات الأخيرة',
      'pending_tasks': 'المهام المعلقة',
      'all_tasks_completed': 'جميع المهام مكتملة!',
      'course_report': 'تقرير المقرر',
      'create_report': 'إنشاء تقرير',
      'create_report_description': 'إنشاء تقرير شامل لمقرراتك',
      'report_creation_started': 'بدأ إنشاء التقرير',
      'add_course': 'إضافة مقرر',
      'add_course_description': 'إضافة مقرر جديد إلى محفظة التدريس الخاصة بك',
      'course_addition_not_available': 'إضافة المقرر غير متاحة حالياً',
      'analytics_description': 'عرض التحليلات التفصيلية لمقرراتك',
      'total_courses': 'إجمالي المقررات',
      'total_evaluations': 'إجمالي التقييمات',
      'average_rating': 'متوسط التقييم',
      'averageGrade': 'متوسط الدرجة',
      'view_details': 'عرض التفاصيل',
      'export_data': 'تصدير البيانات',
      'select_data_to_export': 'اختر البيانات للتصدير',
      'course_data': 'بيانات المقرر',
      'evaluation_data': 'بيانات التقييم',
      'student_grades': 'درجات الطلاب',
      'export_started': 'بدأ التصدير',
      'evaluation_help_text': 'تساعدك التقييمات على فهم ملاحظات الطلاب وتحسين أساليب التدريس. اعرض التحليلات التفصيلية وتتبع تقدمك بمرور الوقت.',
      'how_to_create_report': 'كيفية إنشاء تقرير؟',
      'how_to_view_evaluations': 'كيفية عرض التقييمات؟',
      'how_to_export_data': 'كيفية تصدير البيانات؟',
      'how_to_update_profile': 'كيفية تحديث الملف الشخصي؟',
      'contact_us': 'اتصل بنا',
      'get_in_touch_with_support': 'تواصل مع فريق الدعم لدينا',
      'create_course_report': 'إنشاء تقرير لمقرراتك',
      'view_analytics': 'عرض التحليلات',
      'course_performance_analytics': 'تحليلات أداء المقرر',
      'export_course_data': 'تصدير بيانات المقرر',
      'help_and_support': 'المساعدة والدعم',
      
      // Instructor Evaluations
      'all_courses': 'جميع المقررات',
      'no_evaluations_data': 'لا توجد بيانات تقييمات متاحة',
      'no_feedback_yet': 'لا توجد تغذية راجعة بعد',
      'positive_ratings': 'التقييمات الإيجابية',
      'rating_distribution': 'توزيع التقييمات',
      'criteria_breakdown': 'تفصيل المعايير',
      'rating_trends': 'اتجاهات التقييم',
      'comments': 'التعليقات',
      
      // Instructor Profile
      'professional_information': 'المعلومات المهنية',
      'contact_information': 'معلومات الاتصال',
      'qualifications': 'المؤهلات',
      'teaching_performance': 'أداء التدريس',
      'instructor_id': 'رقم المدرس',
      'department': 'القسم',
      'specialization': 'التخصص',
      'position': 'المنصب',
      'office_location': 'موقع المكتب',
      'years_of_service': 'سنوات الخدمة',
      'years': 'سنوات',
      'receive_notifications': 'تلقي الإشعارات والتحديثات',

      // App General
      'view': 'عرض',
      'more': 'المزيد',
      'create': 'إنشاء',
      'add': 'إضافة',
      'update': 'تحديث',
      'complete': 'إكمال',
      'export': 'تصدير',
      'copy': 'نسخ',
      'copied': 'تم النسخ',
      'call': 'اتصال',
      'confirm_sign_out': 'هل أنت متأكد من تسجيل الخروج؟',
      
    },
  };

  // Helper method to get localized string
  String _get(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? 
           _localizedValues['en']?[key] ?? 
           key;
  }

  // All getter methods for easy access throughout the app
  String getTranslation(String key){
    return _get(key);
  }
  
  // App General
  String get appTitle => _get('app_title');
  String get qualityManagementSystem => _get('quality_management_system');
  String get welcomeBack => _get('welcome_back');
  String get loading => _get('loading');
  String get refresh => _get('refresh');
  String get submit => _get('submit');
  String get cancel => _get('cancel');
  String get close => _get('close');
  String get save => _get('save');
  String get delete => _get('delete');
  String get edit => _get('edit');
  String get viewAll => _get('view_all');
  String get viewCourses => _get('view_courses');
  String get search => _get('search');
  String get filter => _get('filter');
  String get sort => _get('sort');
  String get required => _get('required');
  String get optional => _get('optional');
  String get yes => _get('yes');
  String get no => _get('no');
  String get ok => _get('ok');
  String get done => _get('done');
  String get next => _get('next');
  String get nextQuestion => _get('next_question');
  String get previous => _get('previous');
  String get continueText => _get('continue');
  String get back => _get('back');
  
  // Authentication
  String get login => _get('login');
  String get logout => _get('logout');
  String get signOut => _get('sign_out');
  String get studentIdEmail => _get('student_id_email');
  String get password => _get('password');
  String get forgotPassword => _get('forgot_password');
  String get rememberMe => _get('remember_me');
  String get demoCredentials => _get('demo_credentials');
  String get demoInstructions => _get('demo_instructions');
  String get invalidCredentials => _get('invalid_credentials');
  String get signOutConfirm => _get('sign_out_confirm');
  String get exitEvaluation => _get('exit_evaluation');
  String get exit => _get('exit');
  String get progressLost => _get('progress_lost');
  String get continueEvaluation => _get('continue_evaluation');
  String get loginRequired => _get('login_required');
  String get passwordRequired => _get('password_required');
  
  // Navigation
  String get dashboard => _get('dashboard');
  String get courses => _get('courses');
  String get evaluations => _get('evaluations');
  String get feedback => _get('feedback');
  String get profile => _get('profile');
  String get home => _get('home');
  String get settings => _get('settings');
  String get notifications => _get('notifications');
  
  // Dashboard
  String get welcome => _get('welcome');
  String get quickActions => _get('quick_actions');
  String get pendingEvaluations => _get('pending_evaluations');
  String get recentActivity => _get('recent_activity');
  String get academicProgress => _get('academic_progress');
  String get allCaughtUp => _get('all_caught_up');
  String get noPendingEvaluations => _get('no_pending_evaluations');
  String get noCompletedEvaluations => _get('no_completed_evaluations');
  String get completedEvaluations => _get('completed_evaluations');
  String get completedEvaluationsPlaceholder => _get('completed_evaluations_placeholder');
  String get qualityChampionScore => _get('quality_champion_score');
  String get contributionQuality => _get('contribution_quality');
  String get ncaaaStandardsProgress => _get('ncaaa_standards_progress');
  String get roleInstitutionalExcellence => _get('role_institutional_excellence');
  String get qualityEngagement => _get('quality_engagement');
  String get trackContribution => _get('track_contribution');
  String get evaluationCategories => _get('evaluation_categories');
  String get shareVoice => _get('share_voice');
  String get voiceCreatesChange => _get('voice_creates_change');
  String get feedbackDrivesImprovements => _get('feedback_drives_improvements');
  String get qualityInsightsTips => _get('quality_insights_tips');
  String get studentView => _get('student_view');
  String get yourImpact => _get('your_impact');
  String get everyFeedbackCreatesChange => _get('every_feedback_creates_change');
  
  // Academic Stats
  String get gpa => _get('gpa');
  String get semester => _get('semester');
  String get currentSemester => _get('current_semester');
  String get currentCourses => _get('current_courses');
  String get coursesCount => _get('courses_count');
  String get pending => _get('pending');
  String get completed => _get('completed');
  String get activeEnrollment => _get('active_enrollment');
  String get enrolled => _get('enrolled');
  String get academicExcellence => _get('academic_excellence');
  String get academicExcellenceQuality => _get('academic_excellence_quality');
  String get inProgress => _get('in_progress');
  String get totalCredits => _get('total_credits');
  String get earnedCredits => _get('earned_credits');
  String get remainingCredits => _get('remaining_credits');
  String get coursesAligned => _get('courses_aligned');

  // Courses
  String get myCourses => _get('my_courses');
  String get noCoursesFound => _get('no_courses_found');
  String get courseCode => _get('course_code');
  String get creditHours => _get('credit_hours');
  String get classroom => _get('classroom');
  String get filterCourses => _get('filter_courses');
  String get instructor => _get('instructor');
  String get schedule => _get('schedule');
  String get currentGrade => _get('current_grade');
  String get courseDetails => _get('course_details');
  String get evaluationRequired => _get('evaluation_required');
  String get evaluationDeadline => _get('evaluation_deadline');
  String get completeEvaluation => _get('complete_evaluation');
  String get courseName => _get('course_name');
  String get courseDescription => _get('course_description');
  String get prerequisites => _get('prerequisites');
  String get learningOutcomes => _get('learning_outcomes');
  String get highRatedCourses => _get('highRatedCourses');
  String get coursesWithEvaluations => _get('courses_with_evaluations');
  
  
  // More getters for all other strings...
  String get evaluationHelp => _get('evaluation_help');
  String get courseEvaluation => _get('course_evaluation');
  String get instructorEvaluation => _get('instructor_evaluation');
  String get programAssessment => _get('program_assessment');
  String get institutionalSatisfaction => _get('institutional_satisfaction');
  String get serviceQuality => _get('service_quality');
  String get facilityAssessment => _get('facility_assessment');
  String get graduateOutcome => _get('graduate_outcome');
  String get employerFeedback => _get('employer_feedback');
  String get evaluated => _get('evaluated');
  
  // Rating labels
  String get poor => _get('poor');
  String get fair => _get('fair');
  String get good => _get('good');
  String get veryGood => _get('very_good');
  String get excellent => _get('excellent');
  String get stronglyAgree => _get('strongly_agree');
  String get agree => _get('agree');
  String get neutral => _get('neutral');
  String get disagree => _get('disagree');
  String get stronglyDisagree => _get('strongly_disagree');
  
  // Profile
  String get academicInformation => _get('academic_information');
  String get performanceOverview => _get('performance_overview');
  String get appSettings => _get('app_settings');
  String get supportHelp => _get('support_help');
  String get program => _get('program');
  String get college => _get('college');
  String get emailAddress => _get('email_address');
  String get academicYear => _get('academic_year');
  String get language => _get('language');
  String get helpCenter => _get('help_center');
  String get contactSupport => _get('contact_support');
  String get privacyPolicy => _get('privacy_policy');
  String get about => _get('about');
  String get editProfile => _get('edit_profile');
  
  // Success/Error Messages
  String get profileUpdated => _get('profile_updated');
  String get errorOccurred => _get('error_occurred');
  String get noDataAvailable => _get('no_data_available');
  String get connectionError => _get('connection_error');
  String get success => _get('success');
  
  // Feedback & Analytics
  String get myFeedback => _get('my_feedback');
  String get analytics => _get('analytics');
  String get feedbackHistory => _get('feedback_history');
  String get coursePerformance => _get('course_performance');
  String get feedbackDistribution => _get('feedback_distribution');
  String get academicInsights => _get('academic_insights');
  String get overallSatisfaction => _get('overall_satisfaction');
  String get avgRating => _get('avg_rating');
  String get avgGrade => _get('avgGrade');
  String get generalFeedback => _get('general_feedback');
  String get shareThoughts => _get('share_thoughts');
  String get enterFeedback => _get('enter_feedback');
  String get feedbackSubmitted => _get('feedback_submitted');
  String get submitEvaluation => _get('submit_evaluation');
  String get noFeedback => _get('no_feedback_submitted');
  String get highestPerformanceCourse => _get('highest_performing_course');
  String get mostChallengingCourse => _get('most_challenging_course');
  String get performance => _get('performance');
  String get courseRating => _get('courseRating');
  String get performanceSummary => _get('performanceSummary');
  String get evaluationRate => _get('evaluationRate');
  
  // Time-related
  String get today => _get('today');
  String get yesterday => _get('yesterday');
  String get hoursAgo => _get('hours_ago');
  String get daysAgo => _get('days_ago');
  String get daysLeft => _get('days_left');
  String get justNow => _get('just_now');
  String get due => _get('due');
  
  // Days of week
  String get sun => _get('sun');
  String get mon => _get('mon');
  String get tue => _get('tue');
  String get wed => _get('wed');
  String get thu => _get('thu');
  String get fri => _get('fri');
  String get sat => _get('sat');
  
  // Quality-related
  String get missionPlanning => _get('mission_planning');
  String get governanceAdministration => _get('governance_administration');
  String get qualityImprovement => _get('quality_improvement');
  String get learningTeaching => _get('learning_teaching');
  String get studentServices => _get('student_services');
  String get learningResources => _get('learning_resources');
  String get communityPartnership => _get('community_partnership');
  String get ncaaaCompliance => _get('ncaaa_compliance');
  String get institutionalEffectiveness => _get('institutional_effectiveness');
  String get completionRate => _get('completion_rate');

  // Instructor Specific
  String get doctor => _get('doctor');
  String get instructorMenu => _get('instructor_menu');
  String get active => _get('active');
  String get students => _get('students');
  String get rating => _get('rating');
  String get received => _get('received');
  String get reports => _get('reports');
  String get noEvaluationsYet => _get('no_evaluations_yet');
  String get noComments => _get('no_comments');
  String get submitted => _get('submitted');
  String get anonymous => _get('anonymous');
  String get strengths => _get('strengths');
  String get improvements => _get('improvements');
  String get detailedRatings => _get('detailed_ratings');
  String get recentEvaluations => _get('recent_evaluations');
  String get pendingTasks => _get('pending_tasks');
  String get allTasksCompleted => _get('all_tasks_completed');
  String get courseReport => _get('course_report');
  String get createReport => _get('create_report');
  String get createReportDescription => _get('create_report_description');
  String get reportCreationStarted => _get('report_creation_started');
  String get addCourse => _get('add_course');
  String get addCourseDescription => _get('add_course_description');
  String get courseAdditionNotAvailable => _get('course_addition_not_available');
  String get analyticsDescription => _get('analytics_description');
  String get totalCourses => _get('total_courses');
  String get totalEvaluations => _get('total_evaluations');
  String get averageRating => _get('average_rating');
  String get averageGrade => _get('averageGrade');
  String get viewDetails => _get('view_details');
  String get exportData => _get('export_data');
  String get selectDataToExport => _get('select_data_to_export');
  String get courseData => _get('course_data');
  String get evaluationData => _get('evaluation_data');
  String get studentGrades => _get('student_grades');
  String get exportStarted => _get('export_started');
  String get evaluationHelpText => _get('evaluation_help_text');
  String get gotIt => _get('got_it');
  String get frequentlyAskedQuestions => _get('frequently_asked_questions');
  String get howToCreateReport => _get('how_to_create_report');
  String get howToViewEvaluations => _get('how_to_view_evaluations');
  String get howToExportData => _get('how_to_export_data');
  String get howToUpdateProfile => _get('how_to_update_profile');
  String get contactUs => _get('contact_us');
  String get getInTouchWithSupport => _get('get_in_touch_with_support');
  String get supportHours => _get('support_hours');
  String get createCourseReport => _get('create_course_report');
  String get viewAnalytics => _get('view_analytics');
  String get coursePerformanceAnalytics => _get('course_performance_analytics');
  String get exportCourseData => _get('export_course_data');
  String get help => _get('help');
  String get helpAndSupport => _get('help_and_support');
  String get courseInformation => _get('courseInformation');
  String get enrollment => _get('enrollment');
  String get enrolledStudents => _get('enrolledStudents');
  String get status => _get('status');
  String get draft => _get('draft');
  String get teachingMethods => _get('teachingMethods');
  String get viewStudents => _get('viewStudents');
  String get noStudentsEnrolled => _get('noStudentsEnrolled');
  String get finalGrade => _get('finalGrade');
  String get passed => _get('passed');
  String get failed => _get('failed');
  String get incomplete => _get('incomplete');
  String get withdrawn => _get('withdrawn');
  
  
  // Evaluations
  String get allCourses => _get('all_courses');
  String get noEvaluationsData => _get('no_evaluations_data');
  String get noFeedbackYet => _get('no_feedback_yet');
  String get positiveRatings => _get('positive_ratings');
  String get ratingDistribution => _get('rating_distribution');
  String get criteriaBreakdown => _get('criteria_breakdown');
  String get ratingTrends => _get('rating_trends');
  String get comments => _get('comments');
  
  // Profile
  String get professionalInformation => _get('professional_information');
  String get contactInformation => _get('contact_information');
  String get qualifications => _get('qualifications');
  String get teachingPerformance => _get('teaching_performance');
  String get instructorId => _get('instructor_id');
  String get department => _get('department');
  String get specialization => _get('specialization');
  String get position => _get('position');
  String get phoneNumber => _get('phone_number');
  String get officeLocation => _get('office_location');
  String get activeCourses => _get('active_courses');
  String get overallRating => _get('overall_rating');
  String get yearsOfService => _get('years_of_service');
  String get years => _get('years');
  String get receiveNotifications => _get('receive_notifications');
  String get darkMode => _get('dark_mode');
  String get useDarkTheme => _get('use_dark_theme');
  String get selectLanguage => _get('select_language');
  String get firstName => _get('first_name');
  String get lastName => _get('last_name');
  String get takePhoto => _get('take_photo');
  String get chooseFromGallery => _get('choose_from_gallery');
  String get removePhoto => _get('remove_photo');
  String get photoRemoved => _get('photo_removed');
  String get sendEmail => _get('send_email');
  String get settingsSaved => _get('settings_saved');
  String get view => _get('view');
  String get more => _get('more');
  String get create => _get('create');
  String get add => _get('add');
  String get apply => _get('apply');
  String get update => _get('update');
  String get complete => _get('complete');
  String get export => _get('export');
  String get copy => _get('copy');
  String get copied => _get('copied');
  String get call => _get('call');
  String get confirmSignOut => _get('confirm_sign_out');
  
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) {
    return Future.value(AppLocalizations(locale));
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}