import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/student_provider.dart';
import '../providers/language_provider.dart';
import '../utils/app_localizations.dart';
import '../utils/app_theme.dart';
import '../widgets/app_drawer.dart';
import '../widgets/bottom_nav_bar.dart';
import 'courses_screen.dart';
import 'evaluations_screen.dart';
import 'feedback_screen.dart';
import 'profile_screen.dart';
import 'dashboard_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
      EnhancedDashboardTab(
        onNavigateToTab: (index) => _navigateToTab(index),
      ),
      const CoursesScreen(),
      const EvaluationsScreen(),
      const FeedbackScreen(),
      const ProfileScreen(),
    ];

    final List<String> screenTitles = [
      localizations.dashboard,
      localizations.myCourses,
      localizations.evaluations,
      localizations.feedback,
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
          
          // Language Toggle Action
          actions: [
            // Refresh Action for Dashboard
            if (_selectedIndex == 0)
              Consumer<StudentProvider>(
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
          
          // Leading icon (drawer) with RTL support
          leading: Builder(
            builder: (context) => IconButton(
              icon: Icon(
                isRTL ? Icons.menu : Icons.menu,
              ),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          ),
        ),

        // Drawer
        drawer: AppDrawer(
          currentRoute: _getCurrentRoute(),
          onNavigateToTab: _navigateToTab,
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
        bottomNavigationBar: BottomNavBar(
          currentIndex: _selectedIndex,
          onTap: _navigateToTab,
        ),

        // Floating Action Button with RTL positioning
        floatingActionButton: _buildFloatingActionButton(),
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

  String _getCurrentRoute() {
    switch (_selectedIndex) {
      case 0: return '/home';
      case 1: return '/courses';
      case 2: return '/evaluations';
      case 3: return '/feedback';
      case 4: return '/profile';
      default: return '/home';
    }
  }

  List<Widget> _buildAppBarActions() {
    final localizations = AppLocalizations.of(context);
    
    switch (_selectedIndex) {
      case 1: // Courses
        return [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            tooltip: 'المزيد',
            onSelected: (value) {
              switch (value) {
                case 'filter':
                  _showCourseFilter();
                  break;
                case 'sort':
                  _showCourseSort();
                  break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'filter',
                child: Row(
                  children: [
                    const Icon(Icons.filter_list),
                    const SizedBox(width: 8),
                    Text(localizations.filter),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'sort',
                child: Row(
                  children: [
                    const Icon(Icons.sort),
                    const SizedBox(width: 8),
                    Text(localizations.sort),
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
            tooltip: localizations.evaluationHelp,
            onPressed: _showEvaluationHelp,
          ),
        ];
      
      default:
        return [];
    }
  }

  Widget? _buildFloatingActionButton() {
    final localizations = AppLocalizations.of(context);
    final languageProvider = Provider.of<LanguageProvider>(context);
    final isRTL = languageProvider.isArabic;
    
    switch (_selectedIndex) {
      case 0: // Dashboard - Quick Evaluation Access
        return Consumer<StudentProvider>(
          builder: (context, provider, child) {
            if (provider.pendingSurveys.isEmpty) {
              return const SizedBox.shrink();
            }

            return FloatingActionButton.extended(
              onPressed: () => _navigateToTab(2),
              backgroundColor: AppTheme.accentColor,
              icon: const Icon(Icons.assignment_late, color: Colors.white),
              label: Text(
                '${provider.pendingSurveys.length} ${localizations.pending}',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: isRTL ? 'NotoSansArabic' : 'Roboto',
                ),
              ),
            );
          },
        );
      
      case 3: // Feedback - Add General Feedback
        return FloatingActionButton(
          onPressed: _showGeneralFeedback,
          backgroundColor: AppTheme.primaryColor,
          tooltip: localizations.feedback,
          child: const Icon(Icons.add_comment, color: Colors.white),
        );
      
      default:
        return null;
    }
  }

  void _showCourseFilter() {
    final localizations = AppLocalizations.of(context);
    final isRTL = Provider.of<LanguageProvider>(context).isArabic;
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        maxChildSize: 0.8,
        minChildSize: 0.4,
        builder: (context, scrollController) => Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Title
              Text(
                isRTL ? 'تصفية المقررات' : 'Filter Courses',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Filter Options
              Expanded(
                child: ListView(
                  controller: scrollController,
                  children: [
                    CheckboxListTile(
                      title: Text(isRTL ? 'المقررات النشطة' : 'Active Courses'),
                      value: true,
                      onChanged: (value) {},
                      controlAffinity: isRTL 
                        ? ListTileControlAffinity.leading 
                        : ListTileControlAffinity.platform,
                    ),
                    CheckboxListTile(
                      title: Text(isRTL ? 'المقررات مع التقييمات' : 'Courses with Evaluations'),
                      value: false,
                      onChanged: (value) {},
                      controlAffinity: isRTL 
                        ? ListTileControlAffinity.leading 
                        : ListTileControlAffinity.platform,
                    ),
                    CheckboxListTile(
                      title: Text(isRTL ? 'المقررات عالية الدرجات (>90%)' : 'High Grade Courses (>90%)'),
                      value: false,
                      onChanged: (value) {},
                      controlAffinity: isRTL 
                        ? ListTileControlAffinity.leading 
                        : ListTileControlAffinity.platform,
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(isRTL ? 'مسح' : 'Clear'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(isRTL ? 'تم تطبيق التصفية' : 'Filter applied'),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                      ),
                      child: Text(
                        isRTL ? 'تطبيق' : 'Apply',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCourseSort() {
    final isRTL = Provider.of<LanguageProvider>(context).isArabic;
    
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
              isRTL ? 'ترتيب المقررات' : 'Sort Courses',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            ListTile(
              leading: const Icon(Icons.sort_by_alpha),
              title: Text(isRTL ? 'أبجدياً' : 'Alphabetical'),
              trailing: Icon(isRTL ? Icons.chevron_left : Icons.chevron_right),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(isRTL ? 'تم الترتيب أبجدياً' : 'Sorted alphabetically'),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.grade),
              title: Text(isRTL ? 'حسب الدرجة (عالي إلى منخفض)' : 'By Grade (High to Low)'),
              trailing: Icon(isRTL ? Icons.chevron_left : Icons.chevron_right),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(isRTL ? 'تم الترتيب حسب الدرجة' : 'Sorted by grade'),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.schedule),
              title: Text(isRTL ? 'حسب المواعيد' : 'By Schedule'),
              trailing: Icon(isRTL ? Icons.chevron_left : Icons.chevron_right),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(isRTL ? 'تم الترتيب حسب المواعيد' : 'Sorted by schedule'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showEvaluationHelp() {
    final localizations = AppLocalizations.of(context);
    final isRTL = Provider.of<LanguageProvider>(context).isArabic;
    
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
            localizations.evaluationHelp, // You'll need to add this to localizations
            style: TextStyle(
              height: isRTL ? 1.8 : 1.5,
              fontFamily: isRTL ? 'NotoSansArabic' : 'Roboto',
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(isRTL ? 'فهمت' : 'Got it'),
          ),
        ],
      ),
    );
  }

  void _showGeneralFeedback() {
    final localizations = AppLocalizations.of(context);
    final isRTL = Provider.of<LanguageProvider>(context).isArabic;
    final TextEditingController feedbackController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(localizations.feedback),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              localizations.shareVoice,
              style: TextStyle(
                height: isRTL ? 1.8 : 1.5,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: feedbackController,
              maxLines: 4,
              textAlign: isRTL ? TextAlign.right : TextAlign.left,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                hintText: isRTL ? 'أدخل ملاحظاتك...' : 'Enter your feedback...',
              ),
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
              if (feedbackController.text.trim().isNotEmpty) {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(localizations.feedbackSubmitted),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
            ),
            child: Text(
              localizations.submit,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}