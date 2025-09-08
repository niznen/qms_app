// ==================== lib/screens/instructor_home_screen.dart ====================

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/instructor_provider.dart';
import '../providers/language_provider.dart';
import '../utils/app_localizations.dart';
import '../utils/app_theme.dart';
import 'instructor_dashboard_screen.dart';
import 'instructor_courses_screen.dart';
import 'instructor_evaluations_screen.dart';
import 'instructor_profile_screen.dart';

class InstructorHomeScreen extends StatefulWidget {
  const InstructorHomeScreen({super.key});

  @override
  State<InstructorHomeScreen> createState() => _InstructorHomeScreenState();
}

class _InstructorHomeScreenState extends State<InstructorHomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final languageProvider = Provider.of<LanguageProvider>(context);
    final isRTL = languageProvider.isArabic;

    final List<Widget> screens = [
      InstructorDashboardTab(
        onNavigateToTab: (index) => _navigateToTab(index),
      ),
      const InstructorCoursesScreen(),
      const InstructorEvaluationsScreen(),
      const InstructorProfileScreen(),
    ];

    final List<String> screenTitles = [
      localizations.dashboard,
      localizations.myCourses,
      localizations.evaluations,
      localizations.profile,
    ];

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        // App Bar
        appBar: AppBar(
          title: Text(
            screenTitles[_selectedIndex],
            style: TextStyle(
              fontFamily: isRTL ? 'NotoSansArabic' : 'Roboto',
              fontWeight: FontWeight.w600,
            ),
          ),
          backgroundColor: AppTheme.primaryColor,
          foregroundColor: Colors.white,
          elevation: 2,
          centerTitle: !isRTL,
          
          // Actions
          actions: [
            // Refresh Action for Dashboard
            if (_selectedIndex == 0)
              Consumer<InstructorProvider>(
                builder: (context, provider, child) {
                  return IconButton(
                    icon: const Icon(Icons.refresh),
                    tooltip: localizations.refresh,
                    onPressed: () => provider.refreshData(),
                  );
                },
              ),
            
            // Language Toggle Button
            Container(
              margin: EdgeInsets.only(
                left: isRTL ? 8 : 0,
                right: isRTL ? 0 : 8,
              ),
              child: Material(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => languageProvider.toggleLanguage(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.language,
                          color: Colors.white,
                          size: 18,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          isRTL ? 'EN' : 'ع',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            
            // Additional actions based on current screen
            ..._buildAppBarActions(),
          ],
          
          // Leading icon with RTL support
          leading: Builder(
            builder: (context) => IconButton(
              icon: Icon(
                isRTL ? Icons.menu : Icons.menu,
              ),
              onPressed: () => _showInstructorMenu(context),
            ),
          ),
        ),

        // Body with RTL-aware PageView
        body: PageView(
          controller: _pageController,
          onPageChanged: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          children: screens,
        ),

        // Bottom Navigation Bar
        bottomNavigationBar: _buildBottomNavigationBar(localizations, isRTL),

        // Floating Action Button with RTL positioning
        floatingActionButton: _buildFloatingActionButton(localizations, isRTL),
        floatingActionButtonLocation: isRTL 
          ? FloatingActionButtonLocation.startFloat
          : FloatingActionButtonLocation.endFloat,
      ),
    );
  }

  void _navigateToTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  List<Widget> _buildAppBarActions() {
    final localizations = AppLocalizations.of(context);
    
    switch (_selectedIndex) {
      case 1: // Courses
        return [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            tooltip: localizations.more,
            onSelected: (value) {
              switch (value) {
                case 'create_report':
                  _showCreateReportDialog();
                  break;
                case 'export_data':
                  _showExportDialog();
                  break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'create_report',
                child: Row(
                  children: [
                    const Icon(Icons.add_chart),
                    const SizedBox(width: 8),
                    Text(localizations.createReport),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'export_data',
                child: Row(
                  children: [
                    const Icon(Icons.download),
                    const SizedBox(width: 8),
                    Text(localizations.exportData),
                  ],
                ),
              ),
            ],
          ),
        ];
      
      case 2: // Evaluations
        return [
          IconButton(
            icon: const Icon(Icons.help_outline),
            tooltip: localizations.help,
            onPressed: _showEvaluationHelp,
          ),
        ];
      
      default:
        return [];
    }
  }

  Widget _buildBottomNavigationBar(AppLocalizations localizations, bool isRTL) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _navigateToTab,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: AppTheme.primaryColor,
        unselectedItemColor: Colors.grey[600],
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
          fontFamily: isRTL ? 'NotoSansArabic' : 'Roboto',
        ),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 11,
          fontFamily: isRTL ? 'NotoSansArabic' : 'Roboto',
        ),
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.dashboard),
            activeIcon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.dashboard, color: AppTheme.primaryColor),
            ),
            label: localizations.dashboard,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.school),
            activeIcon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.school, color: AppTheme.primaryColor),
            ),
            label: localizations.courses,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.assessment),
            activeIcon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.assessment, color: AppTheme.primaryColor),
            ),
            label: localizations.evaluations,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person),
            activeIcon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.person, color: AppTheme.primaryColor),
            ),
            label: localizations.profile,
          ),
        ],
      ),
    );
  }

  Widget? _buildFloatingActionButton(AppLocalizations localizations, bool isRTL) {
    switch (_selectedIndex) {
      case 0: // Dashboard - Quick Course Access
        return Consumer<InstructorProvider>(
          builder: (context, provider, child) {
            if (provider.coursesWithPendingEvaluations.isEmpty) {
              return const SizedBox.shrink();
            }

            return FloatingActionButton.extended(
              onPressed: () => _navigateToTab(2),
              backgroundColor: AppTheme.accentColor,
              icon: const Icon(Icons.feedback, color: Colors.white),
              label: Text(
                '${provider.coursesWithPendingEvaluations.length} ${localizations.pendingEvaluations}',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: isRTL ? 'NotoSansArabic' : 'Roboto',
                ),
              ),
            );
          },
        );
      
      case 1: // Courses - Add New Course
        return FloatingActionButton(
          onPressed: _showCreateCourseDialog,
          backgroundColor: AppTheme.primaryColor,
          tooltip: localizations.addCourse,
          child: const Icon(Icons.add, color: Colors.white),
        );
      
      case 2: // Evaluations - View Analytics
        return FloatingActionButton(
          onPressed: () => _showEvaluationAnalytics(),
          backgroundColor: AppTheme.primaryColor,
          tooltip: localizations.analytics,
          child: const Icon(Icons.analytics, color: Colors.white),
        );
      
      default:
        return null;
    }
  }

  void _showInstructorMenu(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final isRTL = Provider.of<LanguageProvider>(context).isArabic;
    
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            
            const SizedBox(height: 20),
            
            Text(
              localizations.instructorMenu,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 20),
            
            ListTile(
              leading: const Icon(Icons.add_chart, color: AppTheme.primaryColor),
              title: Text(localizations.createReport),
              subtitle: Text(localizations.createCourseReport),
              trailing: Icon(isRTL ? Icons.chevron_left : Icons.chevron_right),
              onTap: () {
                Navigator.pop(context);
                _showCreateReportDialog();
              },
            ),
            
            ListTile(
              leading: const Icon(Icons.analytics, color: Colors.blue),
              title: Text(localizations.viewAnalytics),
              subtitle: Text(localizations.coursePerformanceAnalytics),
              trailing: Icon(isRTL ? Icons.chevron_left : Icons.chevron_right),
              onTap: () {
                Navigator.pop(context);
                _showEvaluationAnalytics();
              },
            ),
            
            ListTile(
              leading: const Icon(Icons.download, color: Colors.green),
              title: Text(localizations.exportData),
              subtitle: Text(localizations.exportCourseData),
              trailing: Icon(isRTL ? Icons.chevron_left : Icons.chevron_right),
              onTap: () {
                Navigator.pop(context);
                _showExportDialog();
              },
            ),
            
            ListTile(
              leading: const Icon(Icons.help, color: Colors.orange),
              title: Text(localizations.help),
              subtitle: Text(localizations.helpAndSupport),
              trailing: Icon(isRTL ? Icons.chevron_left : Icons.chevron_right),
              onTap: () {
                Navigator.pop(context);
                _showHelpDialog();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showCreateReportDialog() {
    final localizations = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.add_chart, color: AppTheme.primaryColor),
            const SizedBox(width: 12),
            Text(localizations.createReport),
          ],
        ),
        content: Text(localizations.createReportDescription),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(localizations.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _showSnackBar(localizations.reportCreationStarted);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryColor),
            child: Text(localizations.create, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showCreateCourseDialog() {
    final localizations = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(localizations.addCourse),
        content: Text(localizations.addCourseDescription),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(localizations.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _showSnackBar(localizations.courseAdditionNotAvailable);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryColor),
            child: Text(localizations.add, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showEvaluationAnalytics() {
    final localizations = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.analytics, color: AppTheme.primaryColor),
            const SizedBox(width: 12),
            Text(localizations.analytics),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(localizations.analyticsDescription),
            const SizedBox(height: 16),
            Consumer<InstructorProvider>(
              builder: (context, provider, child) {
                return Column(
                  children: [
                    _buildAnalyticsRow(localizations.totalCourses, '${provider.courses.length}'),
                    _buildAnalyticsRow(localizations.totalEvaluations, '${provider.evaluations.length}'),
                    _buildAnalyticsRow(localizations.averageRating, '${provider.overallCourseRating.toStringAsFixed(1)}/5.0'),
                  ],
                );
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(localizations.close),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _navigateToTab(2);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryColor),
            child: Text(localizations.viewDetails, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalyticsRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  void _showExportDialog() {
    final localizations = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(localizations.exportData),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(localizations.selectDataToExport),
            const SizedBox(height: 16),
            CheckboxListTile(
              title: Text(localizations.courseData),
              value: true,
              onChanged: (value) {},
            ),
            CheckboxListTile(
              title: Text(localizations.evaluationData),
              value: true,
              onChanged: (value) {},
            ),
            CheckboxListTile(
              title: Text(localizations.studentGrades),
              value: false,
              onChanged: (value) {},
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(localizations.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _showSnackBar(localizations.exportStarted);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryColor),
            child: Text(localizations.export, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showEvaluationHelp() {
    final localizations = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.help, color: AppTheme.primaryColor),
            const SizedBox(width: 12),
            Text(localizations.evaluationHelp),
          ],
        ),
        content: SingleChildScrollView(
          child: Text(
            localizations.evaluationHelpText,
            style: const TextStyle(height: 1.5),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(localizations.gotIt),
          ),
        ],
      ),
    );
  }

  void _showHelpDialog() {
    final localizations = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(localizations.help),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(localizations.frequentlyAskedQuestions),
            const SizedBox(height: 8),
            Text('• ${localizations.howToCreateReport}'),
            Text('• ${localizations.howToViewEvaluations}'),
            Text('• ${localizations.howToExportData}'),
            Text('• ${localizations.howToUpdateProfile}'),
            const SizedBox(height: 16),
            Text(localizations.contactSupport),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(localizations.close),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _showContactSupport();
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryColor),
            child: Text(localizations.contactUs, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showContactSupport() {
    final localizations = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(localizations.contactSupport),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(localizations.getInTouchWithSupport),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.email, size: 16),
                SizedBox(width: 8),
                Text('support@university.edu.sa'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.phone, size: 16),
                SizedBox(width: 8),
                Text('+966 11 123 4567'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.schedule, size: 16),
                SizedBox(width: 8),
                Text(localizations.supportHours),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(localizations.close),
          ),
        ],
      ),
    );
  }

  void _showSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }
  }
}