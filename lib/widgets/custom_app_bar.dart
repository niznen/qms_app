import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/student_provider.dart';
import '../utils/app_theme.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool showDrawerButton;
  final bool centerTitle;
  final Widget? leading;
  final double? elevation;
  final Color? backgroundColor;
  final PreferredSizeWidget? bottom;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.showDrawerButton = true,
    this.centerTitle = false,
    this.leading,
    this.elevation = 2,
    this.backgroundColor,
    this.bottom,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: _buildTitle(context),
      backgroundColor: backgroundColor ?? AppTheme.primaryColor,
      foregroundColor: Colors.white,
      elevation: elevation,
      centerTitle: centerTitle,
      leading: leading ?? (showDrawerButton ? _buildDrawerButton(context) : null),
      actions: [
        ..._buildDefaultActions(context),
        if (actions != null) ...actions!,
      ],
      bottom: bottom,
      flexibleSpace: _buildFlexibleSpace(),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 20,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            // Language indicator
            if (authProvider.selectedLanguage == 'ar')
              Container(
                margin: const EdgeInsets.only(left: 8),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'عربي',
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget? _buildDrawerButton(BuildContext context) {
    return Builder(
      builder: (context) => Stack(
        children: [
          IconButton(
            icon: const Icon(
              Icons.menu_rounded,
              color: Colors.white,
              size: 26,
            ),
            tooltip: 'Open navigation menu',
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
          // Global notification badge
          Consumer<StudentProvider>(
            builder: (context, provider, child) {
              final pendingCount = provider.pendingSurveys.length;
              if (pendingCount == 0) return const SizedBox.shrink();

              return Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 18,
                    minHeight: 18,
                  ),
                  child: Text(
                    pendingCount > 99 ? '99+' : pendingCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  List<Widget> _buildDefaultActions(BuildContext context) {
    return [
      // Quick Evaluations Access
      Consumer<StudentProvider>(
        builder: (context, provider, child) {
          final pendingCount = provider.pendingSurveys.length;
          if (pendingCount == 0) return const SizedBox.shrink();

          return Stack(
            children: [
              IconButton(
                icon: const Icon(
                  Icons.assignment_late_rounded,
                  color: Colors.white,
                ),
                tooltip: 'Pending Evaluations ($pendingCount)',
                onPressed: () => _navigateToEvaluations(context),
              ),
              Positioned(
                right: 6,
                top: 6,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1),
                  ),
                  child: Text(
                    pendingCount > 9 ? '9+' : pendingCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),

      // Notifications Bell
      IconButton(
        icon: Stack(
          children: [
            const Icon(
              Icons.notifications_outlined,
              color: Colors.white,
            ),
            // Notification dot (simulate unread notifications)
            Positioned(
              right: 2,
              top: 2,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1),
                ),
              ),
            ),
          ],
        ),
        tooltip: 'Notifications',
        onPressed: () => _showNotifications(context),
      ),

      // Profile Quick Access
      Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          final student = authProvider.currentStudent;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => _showProfileQuickMenu(context),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Colors.white.withOpacity(0.2),
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: AppTheme.secondaryColor,
                  backgroundImage: student?.profilePicture.isNotEmpty == true
                      ? NetworkImage(student!.profilePicture)
                      : null,
                  child: student?.profilePicture.isEmpty != false
                      ? Text(
                    student?.firstName.substring(0, 1) ?? 'S',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                      : null,
                ),
              ),
            ),
          );
        },
      ),
    ];
  }

  Widget? _buildFlexibleSpace() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            backgroundColor ?? AppTheme.primaryColor,
            (backgroundColor ?? AppTheme.primaryColor).withOpacity(0.8),
          ],
        ),
      ),
    );
  }

  void _navigateToEvaluations(BuildContext context) {
    // Navigate to evaluations screen
    Navigator.of(context).pushNamed('/evaluations');
  }

  void _showNotifications(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            // Handle bar
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.notifications, color: AppTheme.primaryColor),
                      SizedBox(width: 12),
                      Text(
                        'Notifications',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () {
                      // Mark all as read
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('All notifications marked as read')),
                      );
                    },
                    child: const Text('Mark all read'),
                  ),
                ],
              ),
            ),

            const Divider(),

            // Notifications List
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _buildNotificationItem(
                    context,
                    'Course Evaluation Due',
                    'CS401 evaluation deadline is approaching in 2 days',
                    Icons.assignment_late_rounded,
                    Colors.orange,
                    '2 hours ago',
                    isUnread: true,
                  ),
                  _buildNotificationItem(
                    context,
                    'Grade Posted',
                    'Your CS403 Machine Learning assignment grade is now available',
                    Icons.grade_rounded,
                    Colors.green,
                    '4 hours ago',
                    isUnread: true,
                  ),
                  _buildNotificationItem(
                    context,
                    'New Announcement',
                    'Dr. Sarah Ahmed posted a new announcement in CS401',
                    Icons.announcement_rounded,
                    AppTheme.primaryColor,
                    '6 hours ago',
                    isUnread: false,
                  ),
                  _buildNotificationItem(
                    context,
                    'System Maintenance',
                    'Scheduled maintenance tonight 11 PM - 2 AM. Limited access expected.',
                    Icons.build_rounded,
                    Colors.grey,
                    '1 day ago',
                    isUnread: false,
                  ),
                  _buildNotificationItem(
                    context,
                    'Course Material Updated',
                    'New lecture slides uploaded for Software Engineering course',
                    Icons.library_books_rounded,
                    Colors.blue,
                    '2 days ago',
                    isUnread: false,
                  ),
                  _buildNotificationItem(
                    context,
                    'Registration Reminder',
                    'Next semester course registration opens in 5 days',
                    Icons.event_available_rounded,
                    Colors.purple,
                    '3 days ago',
                    isUnread: false,
                  ),
                ],
              ),
            ),
          ],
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
      String time, {
        bool isUnread = false,
      }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isUnread ? color.withOpacity(0.05) : Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isUnread ? color.withOpacity(0.3) : Colors.grey[200]!,
        ),
      ),
      child: InkWell(
        onTap: () {
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Opening: $title')),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: TextStyle(
                            fontWeight: isUnread ? FontWeight.bold : FontWeight.w600,
                            fontSize: 15,
                            color: isUnread ? Colors.black87 : Colors.black54,
                          ),
                        ),
                      ),
                      if (isUnread)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 13,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    time,
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.chevron_right_rounded,
              color: Colors.grey[400],
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _showProfileQuickMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Consumer<AuthProvider>(
          builder: (context, authProvider, child) {
            final student = authProvider.currentStudent;
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Handle bar
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

                // Profile Header
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: AppTheme.primaryColor,
                        backgroundImage: student?.profilePicture.isNotEmpty == true
                            ? NetworkImage(student!.profilePicture)
                            : null,
                        child: student?.profilePicture.isEmpty != false
                            ? Text(
                          student?.firstName.substring(0, 1) ?? 'S',
                          style: const TextStyle(
                            fontSize: 24,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                            : null,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              student?.fullName ?? 'Student Name',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              student?.studentId ?? 'STU000',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppTheme.secondaryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                'GPA: ${student?.gpa.toStringAsFixed(2) ?? '0.00'}',
                                style: TextStyle(
                                  color: AppTheme.secondaryColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Quick Actions
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.person_rounded,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                        title: const Text('View Profile'),
                        subtitle: const Text('Edit personal information'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () {
                          Navigator.of(context).pop();
                          Navigator.of(context).pushNamed('/profile');
                        },
                      ),

                      ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.orange.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.settings_rounded,
                            color: Colors.orange,
                          ),
                        ),
                        title: const Text('App Settings'),
                        subtitle: const Text('Notifications, language, theme'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () {
                          Navigator.of(context).pop();
                          _showAppSettings(context);
                        },
                      ),

                      ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.refresh_rounded,
                            color: Colors.green,
                          ),
                        ),
                        title: const Text('Refresh Data'),
                        subtitle: const Text('Update courses and evaluations'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () {
                          Navigator.of(context).pop();
                          final studentProvider = Provider.of<StudentProvider>(context, listen: false);
                          studentProvider.refreshData().then((_) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Data refreshed successfully!'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          });
                        },
                      ),

                      const Divider(),

                      ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.logout_rounded,
                            color: Colors.red,
                          ),
                        ),
                        title: const Text(
                          'Sign Out',
                          style: TextStyle(color: Colors.red),
                        ),
                        subtitle: const Text('Sign out of your account'),
                        onTap: () => _showLogoutConfirmation(context),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
              ],
            );
          },
        ),
      ),
    );
  }

  void _showAppSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Header
            Padding(
              padding: EdgeInsets.all(20),
              child: Row(
                children: [
                  Icon(Icons.settings, color: AppTheme.primaryColor),
                  SizedBox(width: 12),
                  Text(
                    'App Settings',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Settings Options
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  SwitchListTile(
                    secondary: const Icon(Icons.notifications_rounded),
                    title: const Text('Push Notifications'),
                    subtitle: const Text('Receive app notifications'),
                    value: true,
                    onChanged: (value) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Notifications ${value ? 'enabled' : 'disabled'}'),
                        ),
                      );
                    },
                    activeThumbColor: AppTheme.primaryColor,
                  ),

                  SwitchListTile(
                    secondary: const Icon(Icons.dark_mode_rounded),
                    title: const Text('Dark Mode'),
                    subtitle: const Text('Use dark theme'),
                    value: false,
                    onChanged: (value) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Dark mode ${value ? 'enabled' : 'disabled'}'),
                        ),
                      );
                    },
                    activeThumbColor: AppTheme.primaryColor,
                  ),

                  Consumer<AuthProvider>(
                    builder: (context, authProvider, child) {
                      return ListTile(
                        leading: const Icon(Icons.language_rounded),
                        title: const Text('Language'),
                        subtitle: Text(
                          authProvider.selectedLanguage == 'en' ? 'English' : 'العربية',
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => _showLanguageDialog(context, authProvider),
                      );
                    },
                  ),

                  ListTile(
                    leading: const Icon(Icons.data_usage_rounded),
                    title: const Text('Data Usage'),
                    subtitle: const Text('Monitor app data consumption'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      Navigator.of(context).pop();
                      _showDataUsage(context);
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, AuthProvider authProvider) {
    Navigator.of(context).pop(); // Close settings sheet
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('English'),
              subtitle: const Text('Switch to English'),
              value: 'en',
              groupValue: authProvider.selectedLanguage,
              activeColor: AppTheme.primaryColor,
              onChanged: (value) {
                authProvider.setLanguage(value!);
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Language changed to English')),
                );
              },
            ),
            RadioListTile<String>(
              title: const Text('العربية'),
              subtitle: const Text('التبديل إلى العربية'),
              value: 'ar',
              groupValue: authProvider.selectedLanguage,
              activeColor: AppTheme.primaryColor,
              onChanged: (value) {
                authProvider.setLanguage(value!);
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تم تغيير اللغة إلى العربية')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showDataUsage(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.data_usage, color: AppTheme.primaryColor),
            SizedBox(width: 12),
            Text('Data Usage'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Current Usage:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('• This session: 2.5 MB'),
            Text('• Today: 12.8 MB'),
            Text('• This month: 245.7 MB'),
            Text('• All time: 1.2 GB'),
            SizedBox(height: 16),
            Text(
              'Data Saving Tips:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('• Use Wi-Fi when available'),
            Text('• Enable data saver mode'),
            Text('• Limit automatic refreshes'),
            Text('• Compress images before upload'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Data saver enabled')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryColor),
            child: const Text('Enable Data Saver', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showLogoutConfirmation(BuildContext context) {
    Navigator.of(context).pop(); // Close profile menu
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.logout, color: Colors.red),
            SizedBox(width: 12),
            Text('Sign Out'),
          ],
        ),
        content: const Text(
          'Are you sure you want to sign out of your account? You will need to log in again to access your data.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final authProvider = Provider.of<AuthProvider>(context, listen: false);
              Navigator.of(context).pop(); // Close dialog

              // Show loading
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => Center(
                  child: Card(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 16),
                          Text('Signing out...'),
                        ],
                      ),
                    ),
                  ),
                ),
              );

              await authProvider.logout();

              if (context.mounted) {
                Navigator.of(context).pop(); // Close loading
                Navigator.of(context).pushNamedAndRemoveUntil(
                  '/login',
                      (route) => false,
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Sign Out', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));
}