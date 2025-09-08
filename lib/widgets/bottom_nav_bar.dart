import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';
import '../utils/app_localizations.dart';
import '../utils/app_theme.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final isRTL = Provider.of<LanguageProvider>(context).isArabic;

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
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: onTap,
        selectedItemColor: AppTheme.primaryColor,
        unselectedItemColor: Colors.grey[600],
        backgroundColor: Colors.white,
        elevation: 0,
        
        // RTL-aware text style
        selectedLabelStyle: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          fontFamily: isRTL ? 'NotoSansArabic' : 'Roboto',
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w400,
          fontFamily: isRTL ? 'NotoSansArabic' : 'Roboto',
        ),
        
        items: [
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.dashboard_outlined, Icons.dashboard, 0),
            label: localizations.dashboard,
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.book_outlined, Icons.book, 1),
            label: localizations.courses,
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.assignment_outlined, Icons.assignment, 2),
            label: localizations.evaluations,
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.analytics_outlined, Icons.analytics, 3),
            label: localizations.feedback,
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.person_outline, Icons.person, 4),
            label: localizations.profile,
          ),
        ],
      ),
    );
  }

  Widget _buildNavIcon(IconData outlinedIcon, IconData filledIcon, int index) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: Icon(
        currentIndex == index ? filledIcon : outlinedIcon,
        key: ValueKey(currentIndex == index),
        size: 24,
      ),
    );
  }
}
