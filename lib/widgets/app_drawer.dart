import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/student_provider.dart';
import '../utils/app_localizations.dart';
import '../utils/app_theme.dart';

class AppDrawer extends StatelessWidget {
  final String currentRoute;
  final Function(int) onNavigateToTab;

  const AppDrawer({
    super.key,
    required this.currentRoute,
    required this.onNavigateToTab,
  });

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    
    return Drawer(
      backgroundColor: Colors.grey[50],
      child: Column(
        children: [
          // Improved Header with fixed overflow
          _buildImprovedHeader(context),
          
          // Navigation Content
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: [
                // Main Navigation Section
                _buildNavigationSection(context, localizations),
                const SizedBox(height: 16),
                
                // Academic Section
                _buildAcademicSection(context, localizations),
                const SizedBox(height: 16),
                
                // Services Section
                _buildServicesSection(context, localizations),
                const SizedBox(height: 16),
                
                // Account Section
                _buildAccountSection(context, localizations),
                const SizedBox(height: 20),
              ],
            ),
          ),
          
          // Modern Footer
          _buildModernFooter(context, localizations),
        ],
      ),
    );
  }

  Widget _buildImprovedHeader(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        final student = authProvider.currentStudent;
        return Container(
          height: 200, // Fixed height to prevent overflow
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppTheme.primaryColor.withOpacity(0.9),
                AppTheme.primaryColor,
                AppTheme.primaryColor.withOpacity(0.8),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Profile Avatar with improved design
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 32,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: AppTheme.secondaryColor,
                            backgroundImage: student?.profilePicture.isNotEmpty == true
                                ? NetworkImage(student!.profilePicture)
                                : null,
                            child: student?.profilePicture.isEmpty != false
                                ? Text(
                                    student?.firstName.substring(0, 1) ?? 'S',
                                    style: const TextStyle(
                                      fontSize: 24,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  )
                                : null,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      
                      // Student Info - Flexible to prevent overflow
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Name with proper overflow handling
                            Text(
                              student?.fullName ?? 'Student Name',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                height: 1.2,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            // Student ID
                            Text(
                              student?.studentId ?? 'STU000',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // GPA Badge - Better positioned
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.star,
                            color: Colors.white,
                            size: 14,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'GPA: ${student?.gpa.toStringAsFixed(2) ?? '0.00'}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavigationSection(BuildContext context, AppLocalizations localizations) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(localizations.getTranslation('main_navigation') ?? 'Main Navigation', Icons.dashboard),
        const SizedBox(height: 8),
        _buildModernDrawerTile(
          context: context,
          icon: Icons.home_rounded,
          title: localizations.dashboard ?? 'Dashboard',
          route: '/home',
          isSelected: currentRoute == '/home',
          onTap: () => _navigate(context, '/home'),
        ),
        _buildModernDrawerTile(
          context: context,
          icon: Icons.book_rounded,
          title: localizations.myCourses ?? 'My Courses',
          route: '/courses',
          isSelected: currentRoute == '/courses',
          onTap: () => _navigate(context, '/courses'),
        ),
        Consumer<StudentProvider>(
          builder: (context, studentProvider, child) {
            return _buildModernDrawerTile(
              context: context,
              icon: Icons.assignment_rounded,
              title: localizations.evaluations ?? 'Evaluations',
              route: '/evaluations',
              isSelected: currentRoute == '/evaluations',
              badge: studentProvider.pendingSurveys.isNotEmpty
                  ? studentProvider.pendingSurveys.length.toString()
                  : null,
              onTap: () => _navigate(context, '/evaluations'),
            );
          },
        ),
        _buildModernDrawerTile(
          context: context,
          icon: Icons.analytics_rounded,
          title: localizations.feedback ?? 'Feedback & Analytics',
          route: '/feedback',
          isSelected: currentRoute == '/feedback',
          onTap: () => _navigate(context, '/feedback'),
        ),
      ],
    );
  }

  Widget _buildAcademicSection(BuildContext context, AppLocalizations localizations) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(localizations.getTranslation('academic') ?? 'Academic', Icons.school),
        const SizedBox(height: 8),
        _buildModernDrawerTile(
          context: context,
          icon: Icons.grade_rounded,
          title: localizations.getTranslation('grades_transcripts') ?? 'Grades & Transcripts',
          onTap: () => _showComingSoon(context, localizations.getTranslation('grades_transcripts') ?? 'Grades & Transcripts'),
        ),
        _buildModernDrawerTile(
          context: context,
          icon: Icons.calendar_today_rounded,
          title: localizations.academicYear ?? 'Academic Calendar',
          onTap: () => _showComingSoon(context, localizations.academicYear ?? 'Academic Calendar'),
        ),
        _buildModernDrawerTile(
          context: context,
          icon: Icons.library_books_rounded,
          title: localizations.courses ?? 'Course Materials',
          onTap: () => _showComingSoon(context, localizations.courses ?? 'Course Materials'),
        ),
      ],
    );
  }

  Widget _buildServicesSection(BuildContext context, AppLocalizations localizations) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(localizations.studentServices ?? 'Services', Icons.support_agent),
        const SizedBox(height: 8),
        _buildModernDrawerTile(
          context: context,
          icon: Icons.support_agent_rounded,
          title: localizations.academicInformation ?? 'Academic Support',
          onTap: () => _showSupportDialog(context, localizations),
        ),
        _buildModernDrawerTile(
          context: context,
          icon: Icons.notifications_rounded,
          title: localizations.notifications ?? 'Notifications',
          onTap: () => _showNotifications(context, localizations),
        ),
        _buildModernDrawerTile(
          context: context,
          icon: Icons.language_rounded,
          title: localizations.language ?? 'Language',
          trailing: Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  authProvider.selectedLanguage == 'en' ? 'EN' : 'AR',
                  style: TextStyle(
                    color: AppTheme.primaryColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            },
          ),
          onTap: () => _showLanguageDialog(context, localizations),
        ),
      ],
    );
  }

  Widget _buildAccountSection(BuildContext context, AppLocalizations localizations) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(localizations.about ?? 'Account', Icons.person),
        const SizedBox(height: 8),
        _buildModernDrawerTile(
          context: context,
          icon: Icons.person_rounded,
          title: localizations.profile ?? 'Profile Settings',
          route: '/profile',
          isSelected: currentRoute == '/profile',
          onTap: () => _navigate(context, '/profile'),
        ),
        _buildModernDrawerTile(
          context: context,
          icon: Icons.settings_rounded,
          title: localizations.appSettings ?? 'App Settings',
          onTap: () => _showAppSettings(context, localizations),
        ),
        _buildModernDrawerTile(
          context: context,
          icon: Icons.help_rounded,
          title: localizations.helpCenter ?? 'Help & FAQ',
          onTap: () => _showHelpDialog(context, localizations),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      child: Row(
        children: [
          Icon(
            icon,
            size: 16,
            color: Colors.grey[600],
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(left: 12),
              height: 0.8,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.grey[400]!.withOpacity(0.5),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernDrawerTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    String? route,
    bool isSelected = false,
    String? badge,
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          splashColor: AppTheme.primaryColor.withOpacity(0.1),
          highlightColor: AppTheme.primaryColor.withOpacity(0.05),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected 
                  ? AppTheme.primaryColor.withOpacity(0.08)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: isSelected
                  ? Border.all(
                      color: AppTheme.primaryColor.withOpacity(0.2),
                      width: 1,
                    )
                  : null,
            ),
            child: Row(
              children: [
                // Icon container
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.primaryColor
                        : Colors.grey[100],
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppTheme.primaryColor.withOpacity(0.3),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                  child: Icon(
                    icon,
                    color: isSelected ? Colors.white : Colors.grey[600],
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                
                // Title
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: isSelected 
                          ? AppTheme.primaryColor
                          : Colors.grey[800],
                      fontSize: 14,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                
                // Trailing elements
                if (badge != null)
                  Container(
                    margin: const EdgeInsets.only(left: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      badge,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                if (trailing != null) ...[
                  const SizedBox(width: 8),
                  trailing,
                ],
                if (isSelected && badge == null && trailing == null)
                  Icon(
                    Icons.chevron_right_rounded,
                    color: AppTheme.primaryColor,
                    size: 18,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModernFooter(BuildContext context, AppLocalizations localizations) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey[200]!),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Quick Actions Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildQuickAction(
                icon: Icons.feedback_rounded,
                label: localizations.feedback ?? 'Feedback',
                color: AppTheme.secondaryColor,
                onTap: () => _showQuickFeedback(context, localizations),
              ),
              _buildQuickAction(
                icon: Icons.refresh_rounded,
                label: localizations.refresh ?? 'Refresh',
                color: AppTheme.primaryColor,
                onTap: () => _refreshData(context, localizations),
              ),
              _buildQuickAction(
                icon: Icons.logout_rounded,
                label: localizations.signOut ?? 'Sign Out',
                color: AppTheme.errorColor,
                onTap: () => _showLogoutDialog(context, localizations),
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          // App Version
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              'QMS Student Portal v1.0.0',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAction({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                size: 16,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: color,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // Navigation methods
  void _navigate(BuildContext context, String route) {
    Navigator.of(context).pop();
    int targetIndex;
    switch (route) {
      case '/home':
        targetIndex = 0;
        break;
      case '/courses':
        targetIndex = 1;
        break;
      case '/evaluations':
        targetIndex = 2;
        break;
      case '/feedback':
        targetIndex = 3;
        break;
      case '/profile':
        targetIndex = 4;
        break;
      default:
        targetIndex = 0;
    }
    onNavigateToTab(targetIndex);
  }

  void _showComingSoon(BuildContext context, String feature) {
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature - Coming Soon!'),
        backgroundColor: AppTheme.primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _showSupportDialog(BuildContext context, AppLocalizations localizations) {
    Navigator.of(context).pop();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.support_agent, color: AppTheme.primaryColor),
            const SizedBox(width: 12),
            Text(localizations.supportHelp ?? 'Academic Support'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            const SizedBox(height: 16),
            const SizedBox(height: 4),
            const Text('📧 support@university.edu.sa'),
            const Text('📞 +966 11 123 4567'),
            const Text('🕐 Sun-Thu: 8:00 AM - 6:00 PM'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(localizations.close ?? 'Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(localizations.supportHelp ?? 'Opening support contact...')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryColor),
            child: Text(localizations.contactSupport ?? 'Contact', style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showNotifications(BuildContext context, AppLocalizations localizations) {
    Navigator.of(context).pop();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        maxChildSize: 0.9,
        minChildSize: 0.5,
        builder: (context, scrollController) => Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              // Header
              Row(
                children: [
                  Icon(Icons.notifications, color: AppTheme.primaryColor),
                  const SizedBox(width: 12),
                  Text(
                    localizations.notifications ?? 'Notifications',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Notifications list
              Expanded(
                child: ListView(
                  controller: scrollController,
                  children: [
                    _buildNotificationItem(
                      context,
                      localizations.evaluationDeadline ?? 'Course Evaluation Due',
                      localizations.evaluationDeadline ?? 'CS401 evaluation deadline is in 2 days',
                      Icons.assignment_late,
                      Colors.orange,
                      '2 ${localizations.hoursAgo}',
                    ),
                    _buildNotificationItem(
                      context,
                      localizations.getTranslation('new_announcement') ?? 'New Announcement',
                      '${localizations.getTranslation('instructor_sarah_ahmed')} ${localizations.getTranslation('posted_update')}',
                      Icons.announcement,
                      AppTheme.primaryColor,
                      '4 ${localizations.hoursAgo}',
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationItem(
      BuildContext context,
      String title,
      String message,
      IconData icon,
      Color color,
      String time,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  message,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, AppLocalizations localizations) {
    Navigator.of(context).pop();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(localizations.language ?? 'Select Language'),
        content: Consumer<AuthProvider>(
          builder: (context, authProvider, child) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RadioListTile<String>(
                  title: Text('English'),
                  subtitle: Text('Switch to English'),
                  value: 'en',
                  groupValue: authProvider.selectedLanguage,
                  onChanged: (value) {
                    authProvider.setLanguage(value!);
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Language changed to English')),
                    );
                  },
                ),
                RadioListTile<String>(
                  title: Text('العربية'),
                  subtitle: Text('التبديل إلى العربية'),
                  value: 'ar',
                  groupValue: authProvider.selectedLanguage,
                  onChanged: (value) {
                    authProvider.setLanguage(value!);
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('تم تغيير اللغة إلى العربية')),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _showAppSettings(BuildContext context, AppLocalizations localizations) {
    Navigator.of(context).pop();
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localizations.appSettings ?? 'App Settings',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.notifications),
              title: Text(localizations.getTranslation('push_notifications') ?? 'Push Notifications'),
              trailing: Switch(
                value: true,
                onChanged: (value) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${localizations.getTranslation('push_notifications')} ${value ? 'enabled' : 'disabled'}')),
                  );
                },
                activeThumbColor: AppTheme.primaryColor,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.dark_mode),
              title: Text(localizations.getTranslation('dark_mode') ?? 'Dark Mode'),
              trailing: Switch(
                value: false,
                onChanged: (value) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${localizations.getTranslation('dark_mode')} ${value ? 'enabled' : 'disabled'}')),
                  );
                },
                activeThumbColor: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showHelpDialog(BuildContext context, AppLocalizations localizations) {
    Navigator.of(context).pop();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.help, color: AppTheme.primaryColor),
            const SizedBox(width: 12),
            Text(localizations.helpCenter ?? 'Help & FAQ'),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                localizations.getTranslation('frequently_asked_questions') ?? 'Frequently Asked Questions:',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(localizations.close ?? 'Close'),
          ),
        ],
      ),
    );
  }

  void _showQuickFeedback(BuildContext context, AppLocalizations localizations) {
    Navigator.of(context).pop();
    final TextEditingController feedbackController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(localizations.feedback ?? 'Quick Feedback'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(localizations.nextQuestion ?? 'Share your quick thoughts or suggestions:'),
            const SizedBox(height: 16),
            TextFormField(
              controller: feedbackController,
              maxLines: 3,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                hintText: localizations.feedback ?? 'Enter your feedback...',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(localizations.cancel ?? 'Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (feedbackController.text.trim().isNotEmpty) {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(localizations.shareThoughts ?? 'Thank you for your feedback!')),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryColor),
            child: Text(localizations.submit ?? 'Submit', style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _refreshData(BuildContext context, AppLocalizations localizations) {
    Navigator.of(context).pop();
    final studentProvider = Provider.of<StudentProvider>(context, listen: false);
    studentProvider.refreshData().then((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(localizations.noDataAvailable ?? 'Data refreshed successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    });
  }

  void _showLogoutDialog(BuildContext context, AppLocalizations localizations) {
    Navigator.of(context).pop();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(localizations.signOut ?? 'Sign Out'),
        content: Text(localizations.signOutConfirm ?? 'Are you sure you want to sign out of your account?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(localizations.cancel ?? 'Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final authProvider = Provider.of<AuthProvider>(context, listen: false);
              Navigator.of(context).pop();

              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => Center(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const CircularProgressIndicator(),
                          const SizedBox(height: 16),
                          Text(localizations.signOut ?? 'Signing out...'),
                        ],
                      ),
                    ),
                  ),
                ),
              );

              await authProvider.logout();

              if (context.mounted) {
                Navigator.of(context).pop();
                Navigator.of(context).pushNamedAndRemoveUntil(
                  '/login',
                  (route) => false,
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(localizations.signOut ?? 'Sign Out', style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}