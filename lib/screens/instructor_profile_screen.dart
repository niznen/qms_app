// ==================== lib/screens/instructor_profile_screen.dart ====================

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/instructor_provider.dart';
import '../utils/app_localizations.dart';
import '../utils/app_theme.dart';

class InstructorProfileScreen extends StatefulWidget {
  const InstructorProfileScreen({super.key});

  @override
  State<InstructorProfileScreen> createState() => _InstructorProfileScreenState();
}

class _InstructorProfileScreenState extends State<InstructorProfileScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return Scaffold(
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          final instructor = authProvider.currentInstructor;

          return CustomScrollView(
            slivers: [
              // Modern App Bar with Profile Header
              SliverAppBar(
                expandedHeight: 300,
                floating: false,
                pinned: true,
                automaticallyImplyLeading: false,
                backgroundColor: AppTheme.primaryColor,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppTheme.primaryColor,
                          AppTheme.primaryColor.withOpacity(0.8),
                        ],
                      ),
                    ),
                    child: SafeArea(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 20),
                          // Profile Avatar
                          Stack(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 20,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: CircleAvatar(
                                  radius: 50,
                                  backgroundColor: AppTheme.secondaryColor,
                                  backgroundImage: instructor?.profilePicture.isNotEmpty == true
                                      ? NetworkImage(instructor!.profilePicture)
                                      : null,
                                  child: instructor?.profilePicture.isEmpty != false
                                      ? Text(
                                    instructor?.firstName.substring(0, 1) ?? 'I',
                                    style: const TextStyle(
                                      fontSize: 36,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )
                                      : null,
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: IconButton(
                                    onPressed: () => _showProfilePictureOptions(localizations),
                                    icon: Icon(
                                      Icons.camera_alt,
                                      color: AppTheme.primaryColor,
                                      size: 20,
                                    ),
                                    padding: const EdgeInsets.all(8),
                                    constraints: const BoxConstraints(),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          // Instructor Name and Title
                          Text(
                            instructor?.fullName ?? 'Instructor Name',
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.white.withOpacity(0.3)),
                            ),
                            child: Text(
                              instructor?.position ?? 'Position',
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            instructor?.department ?? 'Department',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white.withOpacity(0.9),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                actions: [
                  Container(
                    margin: const EdgeInsets.only(right: 16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.edit, color: Colors.white, size: 20),
                      onPressed: () => _showEditProfileDialog(context, localizations),
                    ),
                  ),
                ],
              ),

              // Stats Section
              SliverToBoxAdapter(
                child: Transform.translate(
                  offset: const Offset(0, -30),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    child: Consumer<InstructorProvider>(
                      builder: (context, instructorProvider, child) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildModernStatCard(
                              localizations.courses,
                              '${instructorProvider.activeCourses.length}',
                              Icons.school,
                              AppTheme.primaryColor,
                            ),
                            _buildModernStatCard(
                              localizations.rating,
                              instructor?.overallRating.toStringAsFixed(1) ?? '0.0',
                              Icons.star,
                              Colors.amber,
                            ),
                            _buildModernStatCard(
                              localizations.students,
                              '${_getTotalStudents(instructorProvider.activeCourses)}',
                              Icons.people,
                              Colors.blue,
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),

              // Content Sections
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Professional Information Card
                      _buildModernSectionCard(
                        title: localizations.professionalInformation,
                        icon: Icons.work,
                        iconColor: Colors.blue,
                        children: [
                          _buildModernInfoTile(
                            localizations.instructorId,
                            instructor?.instructorId ?? 'N/A',
                            Icons.badge,
                          ),
                          _buildModernInfoTile(
                            localizations.department,
                            instructor?.department ?? 'N/A',
                            Icons.business,
                          ),
                          _buildModernInfoTile(
                            localizations.college,
                            instructor?.college ?? 'N/A',
                            Icons.school,
                          ),
                          _buildModernInfoTile(
                            localizations.specialization,
                            instructor?.specialization ?? 'N/A',
                            Icons.psychology,
                          ),
                          _buildModernInfoTile(
                            localizations.position,
                            instructor?.position ?? 'N/A',
                            Icons.military_tech,
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Contact Information Card
                      _buildModernSectionCard(
                        title: localizations.contactInformation,
                        icon: Icons.contact_phone,
                        iconColor: Colors.green,
                        children: [
                          _buildModernInfoTile(
                            localizations.emailAddress,
                            instructor?.email ?? 'N/A',
                            Icons.email,
                            onTap: () => _showContactOptions(instructor?.email, localizations),
                          ),
                          _buildModernInfoTile(
                            localizations.phoneNumber,
                            instructor?.phoneNumber ?? 'N/A',
                            Icons.phone,
                            onTap: () => _showContactOptions(instructor?.phoneNumber, localizations),
                          ),
                          _buildModernInfoTile(
                            localizations.officeLocation,
                            instructor?.officeLocation ?? 'N/A',
                            Icons.location_on,
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Qualifications Card
                      if (instructor?.qualifications.isNotEmpty == true)
                        _buildModernSectionCard(
                          title: localizations.qualifications,
                          icon: Icons.school,
                          iconColor: Colors.purple,
                          children: instructor!.qualifications.map((qualification) =>
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.purple.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.purple.withOpacity(0.3)),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.verified, color: Colors.purple, size: 20),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      qualification,
                                      style: const TextStyle(fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ).toList(),
                        ),

                      const SizedBox(height: 20),

                      // Teaching Performance Card
                      Consumer<InstructorProvider>(
                        builder: (context, instructorProvider, child) {
                          return _buildModernSectionCard(
                            title: localizations.teachingPerformance,
                            icon: Icons.analytics,
                            iconColor: Colors.orange,
                            children: [
                              _buildModernInfoTile(
                                localizations.activeCourses,
                                '${instructorProvider.activeCourses.length} ${localizations.courses}',
                                Icons.book_outlined,
                                hasAction: true,
                                onTap: () => Navigator.pushNamed(context, '/instructor_courses'),
                              ),
                              _buildModernInfoTile(
                                localizations.totalEvaluations,
                                '${instructor?.totalEvaluations ?? 0} ${localizations.received}',
                                Icons.feedback,
                                hasAction: true,
                                onTap: () => Navigator.pushNamed(context, '/instructor_evaluations'),
                              ),
                              _buildModernInfoTile(
                                localizations.overallRating,
                                '${instructor?.overallRating.toStringAsFixed(1) ?? '0.0'}/5.0',
                                Icons.star,
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: List.generate(5, (index) => Icon(
                                    index < (instructor?.overallRating.round() ?? 0) 
                                      ? Icons.star 
                                      : Icons.star_border,
                                    color: Colors.amber,
                                    size: 16,
                                  )),
                                ),
                              ),
                              _buildModernInfoTile(
                                localizations.yearsOfService,
                                '${_calculateYearsOfService(instructor?.hireDate)} ${localizations.years}',
                                Icons.calendar_today,
                              ),
                            ],
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      // App Settings Card
                      _buildModernSectionCard(
                        title: localizations.appSettings,
                        icon: Icons.settings,
                        iconColor: Colors.grey,
                        children: [
                          _buildModernSwitchTile(
                            localizations.notifications,
                            localizations.receiveNotifications,
                            Icons.notifications,
                            _notificationsEnabled,
                            (value) {
                              setState(() {
                                _notificationsEnabled = value;
                              });
                              _showSnackBar(localizations, '${localizations.notifications} ${value ? 'enabled' : 'disabled'}');
                            },
                          ),
                          _buildModernSwitchTile(
                            localizations.darkMode,
                            localizations.useDarkTheme,
                            Icons.dark_mode,
                            _darkModeEnabled,
                            (value) {
                              setState(() {
                                _darkModeEnabled = value;
                              });
                              _showSnackBar(localizations, 'Dark mode ${value ? 'enabled' : 'disabled'}');
                            },
                          ),
                          _buildModernInfoTile(
                            localizations.language,
                            authProvider.selectedLanguage == 'en' ? 'English' : 'العربية',
                            Icons.language,
                            hasAction: true,
                            onTap: () => _showLanguageDialog(context, authProvider, localizations),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Modern Logout Button
                      Container(
                        width: double.infinity,
                        height: 56,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.red, Colors.red.shade700],
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.red.withOpacity(0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () => _showLogoutDialog(context, localizations),
                            borderRadius: BorderRadius.circular(16),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.logout, color: Colors.white, size: 20),
                                  SizedBox(width: 8),
                                  Text(
                                    localizations.signOut,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildModernStatCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
          border: Border.all(color: color.withOpacity(0.1)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernSectionCard({
    required String title,
    required IconData icon,
    required Color iconColor,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.05),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
          ),
          ...children,
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildModernInfoTile(
    String title,
    String subtitle,
    IconData icon, {
    Widget? trailing,
    bool hasAction = false,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: onTap != null ? Colors.grey[50] : Colors.transparent,
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: Colors.grey[700]),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
            color: Colors.grey[800],
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 13,
          ),
        ),
        trailing: trailing ?? (hasAction ? Icon(Icons.chevron_right, color: Colors.grey[400]) : null),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildModernSwitchTile(
    String title,
    String subtitle,
    IconData icon,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: Colors.grey[700]),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
            color: Colors.grey[800],
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 13,
          ),
        ),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppTheme.primaryColor,
          activeTrackColor: AppTheme.primaryColor.withOpacity(0.3),
        ),
      ),
    );
  }

  int _getTotalStudents(List<dynamic> courses) {
    return courses.fold(0, (sum, course) => sum + (course.enrolledStudents as int));
  }

  int _calculateYearsOfService(DateTime? hireDate) {
    if (hireDate == null) return 0;
    final now = DateTime.now();
    return now.year - hireDate.year;
  }

  void _showEditProfileDialog(BuildContext context, AppLocalizations localizations) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final instructor = authProvider.currentInstructor;

    final TextEditingController firstNameController =
        TextEditingController(text: instructor?.firstName ?? '');
    final TextEditingController lastNameController =
        TextEditingController(text: instructor?.lastName ?? '');
    final TextEditingController emailController =
        TextEditingController(text: instructor?.email ?? '');
    final TextEditingController phoneController =
        TextEditingController(text: instructor?.phoneNumber ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(localizations.editProfile),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: firstNameController,
                decoration: InputDecoration(
                  labelText: localizations.firstName,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: lastNameController,
                decoration: InputDecoration(
                  labelText: localizations.lastName,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: localizations.emailAddress,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: phoneController,
                decoration: InputDecoration(
                  labelText: localizations.phoneNumber,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                keyboardType: TextInputType.phone,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(localizations.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _showSnackBar(localizations, localizations.profileUpdated);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryColor),
            child: Text(localizations.save, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showProfilePictureOptions(AppLocalizations localizations) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.camera_alt, color: AppTheme.primaryColor),
                title: Text(localizations.takePhoto),
                onTap: () {
                  Navigator.pop(context);
                  _showSnackBar(localizations, 'Camera functionality would be implemented here');
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library, color: AppTheme.primaryColor),
                title: Text(localizations.chooseFromGallery),
                onTap: () {
                  Navigator.pop(context);
                  _showSnackBar(localizations, 'Gallery functionality would be implemented here');
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: Text(localizations.removePhoto),
                onTap: () {
                  Navigator.pop(context);
                  _showSnackBar(localizations, localizations.photoRemoved);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, AuthProvider authProvider, AppLocalizations localizations) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(localizations.selectLanguage),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('English'),
              value: 'en',
              groupValue: authProvider.selectedLanguage,
              onChanged: (value) {
                authProvider.setLanguage(value!);
                Navigator.of(context).pop();
                _showSnackBar(localizations, 'Language changed to English');
              },
            ),
            RadioListTile<String>(
              title: const Text('العربية'),
              value: 'ar',
              groupValue: authProvider.selectedLanguage,
              onChanged: (value) {
                authProvider.setLanguage(value!);
                Navigator.of(context).pop();
                _showSnackBar(localizations, 'Language changed to Arabic');
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showContactOptions(String? contact, AppLocalizations localizations) {
    if (contact == null || contact.isEmpty) return;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.copy),
              title: Text(localizations.copy),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar(localizations, '${localizations.copied} $contact');
              },
            ),
            if (contact.contains('@')) ...[
              ListTile(
                leading: const Icon(Icons.email),
                title: Text(localizations.sendEmail),
                onTap: () {
                  Navigator.pop(context);
                  _showSnackBar(localizations, 'Email functionality would open here');
                },
              ),
            ] else ...[
              ListTile(
                leading: const Icon(Icons.phone),
                title: Text(localizations.call),
                onTap: () {
                  Navigator.pop(context);
                  _showSnackBar(localizations, 'Phone functionality would open here');
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, AppLocalizations localizations) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(localizations.signOut),
        content: Text(localizations.confirmSignOut),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(localizations.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              final authProvider = Provider.of<AuthProvider>(context, listen: false);
              Navigator.of(context).pop();

              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => const Center(
                  child: CircularProgressIndicator(),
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
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: Text(localizations.signOut),
          ),
        ],
      ),
    );
  }

  void _showSnackBar(AppLocalizations localizations, String message) {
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