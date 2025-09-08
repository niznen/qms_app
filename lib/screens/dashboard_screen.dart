// ==================== lib/screens/enhanced_dashboard_screen.dart ====================
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/auth_provider.dart';
import '../providers/student_provider.dart';
import '../utils/app_localizations.dart';
import '../utils/app_theme.dart';

class EnhancedDashboardTab extends StatelessWidget {
  final Function(int) onNavigateToTab;

  const EnhancedDashboardTab({super.key, required this.onNavigateToTab});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final studentProvider = Provider.of<StudentProvider>(context);
    final student = authProvider.currentStudent;

    return RefreshIndicator(
      onRefresh: studentProvider.refreshData,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Enhanced Welcome Card with Quality Metrics
            _buildWelcomeCard(context, student, studentProvider),

            const SizedBox(height: 24),

            // NCAAA Standards Progress
            _buildNCAAStandardsSection(context),

            const SizedBox(height: 24),

            // Student Quality Engagement Metrics
            _buildQualityEngagementSection(context, studentProvider),

            const SizedBox(height: 24),

            // Survey Categories Grid
            _buildSurveyCategoriesGrid(context, studentProvider),

            const SizedBox(height: 24),

            // Your Impact: Improvement Actions
            _buildImprovementImpactSection(context),

            const SizedBox(height: 24),

            // Academic Progress with Quality Indicators
            _buildAcademicQualitySection(context, studentProvider),

            const SizedBox(height: 24),

            // Quality Insights & Recommendations
            _buildQualityInsightsSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeCard(
    BuildContext context,
    dynamic student,
    dynamic studentProvider,
  ) {
    final localizations = AppLocalizations.of(context);
    final qualityScore = _calculateQualityParticipationScore(studentProvider);

    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.primaryColor.withValues(alpha: 0.1*255),
              AppTheme.secondaryColor.withValues(alpha: 0.05*255),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Responsive Header Row
            LayoutBuilder(
              builder: (context, constraints) {
                final isNarrow = constraints.maxWidth < 350;

                if (isNarrow) {
                  // Stack layout for very narrow screens
                  return Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.primaryColor.withValues(alpha: 255*0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 30,
                          backgroundColor: AppTheme.primaryColor,
                          child: Text(
                            student?.firstName?.substring(0, 1) ?? 'S',
                            style: const TextStyle(
                              fontSize: 24,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            localizations.welcomeBack,
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            student?.fullName ?? 'Student',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryColor.withValues(alpha: 255*0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${localizations.getTranslation(student?.program) ?? 'Program'} • ${localizations.semester} ${student?.currentSemester ?? '0'}',
                              style: TextStyle(
                                color: AppTheme.primaryColor,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                } else {
                  // Side-by-side layout for wider screens
                  return Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.primaryColor.withValues(alpha: 255*0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: constraints.maxWidth < 500 ? 25 : 35,
                          backgroundColor: AppTheme.primaryColor,
                          child: Text(
                            student?.firstName?.substring(0, 1) ?? 'S',
                            style: TextStyle(
                              fontSize: constraints.maxWidth < 500 ? 20 : 28,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              localizations.welcomeBack,
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: constraints.maxWidth < 500 ? 12 : 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              student?.fullName ?? 'Student',
                              style: TextStyle(
                                fontSize: constraints.maxWidth < 500 ? 18 : 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor.withValues(alpha: 255*0.1),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(
                                '${localizations.getTranslation(student?.program) ?? 'Program'} • ${localizations.semester} ${student?.currentSemester ?? '0'}',
                                style: TextStyle(
                                  color: AppTheme.primaryColor,
                                  fontSize: constraints.maxWidth < 500
                                      ? 10
                                      : 12,
                                  fontWeight: FontWeight.w600,
                                ),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }
              },
            ),

            const SizedBox(height: 20),

            // Academic & Quality Stats - Enhanced Responsive
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 255*0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Enhanced Responsive Stats Layout
                  LayoutBuilder(
                    builder: (context, constraints) {
                      if (constraints.maxWidth < 300) {
                        // Single column for very narrow screens
                        return Column(
                          children: [
                            _buildCompactStatItem(
                              localizations.gpa,
                              student?.gpa?.toStringAsFixed(2) ?? '0.00',
                              Icons.military_tech,
                              Colors.amber,
                              subtitle: localizations.academicExcellence,
                            ),
                            const SizedBox(height: 12),
                            _buildCompactStatItem(
                              localizations.coursesCount,
                              '${studentProvider.courses?.length ?? 0}',
                              Icons.library_books,
                              AppTheme.primaryColor,
                              subtitle: localizations.activeEnrollment,
                            ),
                            const SizedBox(height: 12),
                            _buildCompactStatItem(
                              localizations.pending,
                              '${studentProvider.pendingSurveys?.length ?? 0}',
                              Icons.assignment_late,
                              (studentProvider.pendingSurveys?.length ?? 0) > 0
                                  ? Colors.orange
                                  : Colors.green,
                              subtitle: localizations.evaluations,
                            ),
                          ],
                        );
                      } else if (constraints.maxWidth < 500) {
                        // Two columns for medium screens
                        return Wrap(
                          alignment: WrapAlignment.spaceEvenly,
                          runSpacing: 12,
                          spacing: 8,
                          children: [
                            SizedBox(
                              width: (constraints.maxWidth - 24) / 2,
                              child: _buildCompactStatItem(
                                localizations.gpa,
                                student?.gpa?.toStringAsFixed(2) ?? '0.00',
                                Icons.military_tech,
                                Colors.amber,
                                subtitle: localizations.academicExcellence,
                              ),
                            ),
                            SizedBox(
                              width: (constraints.maxWidth - 24) / 2,
                              child: _buildCompactStatItem(
                                localizations.coursesCount,
                                '${studentProvider.courses?.length ?? 0}',
                                Icons.library_books,
                                AppTheme.primaryColor,
                                subtitle: localizations.activeEnrollment,
                              ),
                            ),
                            SizedBox(
                              width: constraints.maxWidth,
                              child: _buildCompactStatItem(
                                localizations.pending,
                                '${studentProvider.pendingSurveys?.length ?? 0}',
                                Icons.assignment_late,
                                (studentProvider.pendingSurveys?.length ?? 0) >
                                        0
                                    ? Colors.orange
                                    : Colors.green,
                                subtitle: localizations.evaluations,
                              ),
                            ),
                          ],
                        );
                      } else {
                        // Three columns for wide screens
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: _buildEnhancedStatItem(
                                localizations.gpa,
                                student?.gpa?.toStringAsFixed(2) ?? '0.00',
                                Icons.military_tech,
                                Colors.amber,
                                subtitle: localizations.academicExcellence,
                              ),
                            ),
                            _buildDivider(),
                            Expanded(
                              child: _buildEnhancedStatItem(
                                localizations.coursesCount,
                                '${studentProvider.courses?.length ?? 0}',
                                Icons.library_books,
                                AppTheme.primaryColor,
                                subtitle: localizations.activeEnrollment,
                              ),
                            ),
                            _buildDivider(),
                            Expanded(
                              child: _buildEnhancedStatItem(
                                localizations.pending,
                                '${studentProvider.pendingSurveys?.length ?? 0}',
                                Icons.assignment_late,
                                (studentProvider.pendingSurveys?.length ?? 0) >
                                        0
                                    ? Colors.orange
                                    : Colors.green,
                                subtitle: localizations.evaluations,
                              ),
                            ),
                          ],
                        );
                      }
                    },
                  ),

                  const SizedBox(height: 16),

                  // Quality Participation Score - Responsive
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          qualityScore >= 80
                              ? Colors.green
                              : qualityScore >= 60
                              ? Colors.orange
                              : Colors.red,
                          (qualityScore >= 80
                                  ? Colors.green
                                  : qualityScore >= 60
                                  ? Colors.orange
                                  : Colors.red)
                              .withValues(alpha: 255*0.1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        if (constraints.maxWidth < 300) {
                          // Compact layout for narrow screens
                          return Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 255*0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.emoji_events,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                localizations.qualityChampionScore,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              Text(
                                '${qualityScore.toInt()}%',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                localizations.contributionQuality,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 255*0.9),
                                  fontSize: 10,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          );
                        } else {
                          // Row layout for wider screens
                          return Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 255*0.2),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Icons.emoji_events,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      localizations.qualityChampionScore,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      localizations.contributionQuality,
                                      style: TextStyle(
                                        color: Colors.white.withValues(alpha: 255*0.9),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '${qualityScore.toInt()}%',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Add this new helper method to your class:
  Widget _buildCompactStatItem(
    String label,
    String value,
    IconData icon,
    Color color, {
    String? subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 255*0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 255*0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 255*0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 8, color: Colors.grey[600]),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNCAAStandardsSection(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final standards = _getMockNCAAStandards();

    for (var item in standards) {
      item['title'] = localizations.getTranslation(item['title']);
      item['studentRole'] = localizations.getTranslation(item['studentRole']);
    }

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header - Responsive
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 400) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        localizations.ncaaaStandardsProgress,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        localizations.roleInstitutionalExcellence,
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withValues(alpha: 255*0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.school,
                              size: 14,
                              color: AppTheme.primaryColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              localizations.studentView,
                              style: TextStyle(
                                fontSize: 10,
                                color: AppTheme.primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                } else {
                  return Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              localizations.ncaaaStandardsProgress,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              localizations.roleInstitutionalExcellence,
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withValues(alpha: 255*0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.school,
                              size: 16,
                              color: AppTheme.primaryColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              localizations.studentView,
                              style: TextStyle(
                                fontSize: 12,
                                color: AppTheme.primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }
              },
            ),

            const SizedBox(height: 20),

            // Standards Cards - Fully Responsive
            LayoutBuilder(
              builder: (context, constraints) {
                // Calculate responsive dimensions
                double cardWidth;
                double cardHeight = 150;

                if (constraints.maxWidth < 400) {
                  // Very small screens: single column
                  cardWidth = constraints.maxWidth;
                  return Column(
                    children: standards
                        .map(
                          (standard) => Container(
                            width: cardWidth,
                            height: cardHeight,
                            margin: const EdgeInsets.only(bottom: 16),
                            child: _buildStandardCard(
                              standard,
                              cardWidth,
                              true,
                            ),
                          ),
                        )
                        .toList(),
                  );
                } else if (constraints.maxWidth < 600) {
                  // Medium screens: 2 columns
                  cardWidth = (constraints.maxWidth - 32) / 2;
                  return Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: standards
                        .map(
                          (standard) => SizedBox(
                            width: cardWidth,
                            height: cardHeight,
                            child: _buildStandardCard(
                              standard,
                              cardWidth,
                              false,
                            ),
                          ),
                        )
                        .toList(),
                  );
                } else {
                  // Large screens: horizontal scroll
                  cardWidth = constraints.maxWidth > 800 ? 200 : 180;
                  return SizedBox(
                    height: 150,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: standards.length,
                      itemBuilder: (context, index) {
                        final standard = standards[index];
                        return Container(
                          width: cardWidth,
                          margin: EdgeInsets.only(
                            right: index < standards.length - 1 ? 16 : 0,
                          ),
                          child: _buildStandardCard(standard, cardWidth, false),
                        );
                      },
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  // Add this new helper method to your class:
  Widget _buildStandardCard(
    Map<String, dynamic> standard,
    double cardWidth,
    bool isCompact,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _getStandardColor(standard['score']).withValues(alpha: 255*0.1),
            _getStandardColor(standard['score']).withValues(alpha: 255*0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _getStandardColor(standard['score']).withValues(alpha: 255*0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isCompact ? 6 : 8,
                  vertical: isCompact ? 4 : 6,
                ),
                decoration: BoxDecoration(
                  color: _getStandardColor(standard['score']).withValues(alpha: 0.2*255),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  standard['id'],
                  style: TextStyle(
                    fontSize: isCompact ? 10 : 12,
                    fontWeight: FontWeight.bold,
                    color: _getStandardColor(standard['score']),
                  ),
                ),
              ),
              Text(
                '${standard['score'].toInt()}%',
                style: TextStyle(
                  fontSize: isCompact ? 14 : 16,
                  fontWeight: FontWeight.bold,
                  color: _getStandardColor(standard['score']),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Title - Responsive text sizing
          Expanded(
            child: Text(
              standard['title'],
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: isCompact ? 12 : 14,
              ),
              maxLines: isCompact ? 3 : 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          const SizedBox(height: 8),

          // Progress Bar
          LinearProgressIndicator(
            value: standard['score'] / 100,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(
              _getStandardColor(standard['score']),
            ),
            minHeight: isCompact ? 4 : 6,
          ),

          const SizedBox(height: 4),

          // Role Text
          Text(
            standard['studentRole'],
            style: TextStyle(fontSize: isCompact ? 9 : 10, color: Colors.grey),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildQualityEngagementSection(
    BuildContext context,
    dynamic studentProvider,
  ) {
    final engagementMetrics = _getEngagementMetrics(studentProvider);
    final localizations = AppLocalizations.of(context);
    for (var item in engagementMetrics) {
      item['label'] = localizations.getTranslation(item['label']);
    }

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localizations.qualityEngagement,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              localizations.trackContribution,
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),

            const SizedBox(height: 20),

            // Enhanced Responsive Layout for Chart and Metrics
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 400) {
                  // Vertical stack for narrow screens
                  return Column(
                    children: [
                      // Chart Section
                      SizedBox(
                        height: 180,
                        width: double.infinity,
                        child: Center(
                          child: SizedBox(
                            height: 120,
                            width: 120,
                            child: PieChart(
                              PieChartData(
                                sectionsSpace: 2,
                                centerSpaceRadius: 30,
                                sections: _buildEngagementPieData(
                                  engagementMetrics,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Metrics in single column
                      ...engagementMetrics.map(
                        (metric) => Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: metric['color'].withValues(alpha: 255*0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: metric['color'].withValues(alpha: 255*0.3),
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: metric['color'],
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  metric['label'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Text(
                                '${metric['value'].toStringAsFixed(1)}${metric['unit']}',
                                style: TextStyle(
                                  color: metric['color'],
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                } else if (constraints.maxWidth < 600) {
                  // Compact side-by-side for medium screens
                  return Row(
                    children: [
                      // Chart - smaller
                      Expanded(
                        flex: 2,
                        child: SizedBox(
                          height: 160,
                          child: Center(
                            child: SizedBox(
                              height: 120,
                              width: 120,
                              child: PieChart(
                                PieChartData(
                                  sectionsSpace: 2,
                                  centerSpaceRadius: 30,
                                  sections: _buildEngagementPieData(
                                    engagementMetrics,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Metrics - compact
                      Expanded(
                        flex: 3,
                        child: Column(
                          children: engagementMetrics
                              .map(
                                (metric) => Container(
                                  width: double.infinity,
                                  margin: const EdgeInsets.only(bottom: 8),
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: metric['color'].withValues(alpha: 255*0.1),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: metric['color'].withValues(alpha: 255*0.3),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 8,
                                        height: 8,
                                        decoration: BoxDecoration(
                                          color: metric['color'],
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              metric['label'],
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 10,
                                              ),
                                            ),
                                            Text(
                                              '${metric['value'].toStringAsFixed(1)}${metric['unit']}',
                                              style: TextStyle(
                                                color: metric['color'],
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ],
                  );
                } else {
                  // Full side-by-side for large screens
                  return Row(
                    children: [
                      // Chart
                      Expanded(
                        flex: 2,
                        child: SizedBox(
                          height: 180,
                          child: Center(
                            child: SizedBox(
                              height: 150,
                              width: 150,
                              child: PieChart(
                                PieChartData(
                                  sectionsSpace: 2,
                                  centerSpaceRadius: 40,
                                  sections: _buildEngagementPieData(
                                    engagementMetrics,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      // Metrics
                      Expanded(
                        flex: 3,
                        child: Column(
                          children: engagementMetrics
                              .map(
                                (metric) => Container(
                                  width: double.infinity,
                                  margin: const EdgeInsets.only(bottom: 12),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: metric['color'].withValues(alpha: 255*0.1),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: metric['color'].withValues(alpha: 255*0.3),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 12,
                                        height: 12,
                                        decoration: BoxDecoration(
                                          color: metric['color'],
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              metric['label'],
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12,
                                              ),
                                            ),
                                            Text(
                                              '${metric['value'].toStringAsFixed(1)}${metric['unit']}',
                                              style: TextStyle(
                                                color: metric['color'],
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ],
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSurveyCategoriesGrid(
    BuildContext context,
    dynamic studentProvider,
  ) {
    final categories = SurveyCategory.values.take(6).toList();
    final localizations = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          localizations.evaluationCategories,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          localizations.shareVoice,
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
        const SizedBox(height: 16),

        LayoutBuilder(
          builder: (context, constraints) {
            // Responsive grid configuration
            int crossAxisCount = 2;
            double childAspectRatio = 1.2;

            if (constraints.maxWidth < 350) {
              crossAxisCount = 1;
              childAspectRatio = 2.5;
            } else if (constraints.maxWidth < 600) {
              crossAxisCount = 2;
              childAspectRatio = 1.3;
            } else if (constraints.maxWidth < 900) {
              crossAxisCount = 3;
              childAspectRatio = 1.2;
            } else {
              crossAxisCount = 3;
              childAspectRatio = 1.4;
            }

            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                childAspectRatio: childAspectRatio,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final pendingCount = _getPendingCountByCategory(category);
                final completedCount = _getCompletedCountByCategory(category);

                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: InkWell(
                    onTap: () => onNavigateToTab(2),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Icon with Badge
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                padding: EdgeInsets.all(
                                  crossAxisCount == 1 ? 16 : 12,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTheme.primaryColor.withValues(alpha: 255*0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  _getCategoryIcon(category),
                                  size: crossAxisCount == 1 ? 32 : 24,
                                  color: AppTheme.primaryColor,
                                ),
                              ),
                              if (pendingCount > 0)
                                Positioned(
                                  right: -4,
                                  top: -4,
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                    constraints: const BoxConstraints(
                                      minWidth: 16,
                                      minHeight: 16,
                                    ),
                                    child: Text(
                                      pendingCount.toString(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 9,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          // Title
                          Flexible(
                            child: Text(
                              localizations.getTranslation(
                                category.displayName,
                              ),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: crossAxisCount == 1 ? 14 : 10,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),

                          const SizedBox(height: 8),

                          // Status Row
                          Flexible(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (pendingCount > 0) ...[
                                  Icon(
                                    Icons.pending_actions,
                                    size: crossAxisCount == 1 ? 14 : 12,
                                    color: Colors.orange,
                                  ),
                                  const SizedBox(width: 4),
                                  Flexible(
                                    child: Text(
                                      '$pendingCount ${localizations.pending}',
                                      style: TextStyle(
                                        fontSize: crossAxisCount == 1 ? 12 : 9,
                                        color: Colors.orange,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                  ),
                                ] else ...[
                                  Icon(
                                    Icons.check_circle,
                                    size: crossAxisCount == 1 ? 14 : 12,
                                    color: Colors.green,
                                  ),
                                  const SizedBox(width: 4),
                                  Flexible(
                                    child: Text(
                                      '$completedCount ${localizations.completed}',
                                      style: TextStyle(
                                        fontSize: crossAxisCount == 1 ? 12 : 9,
                                        color: Colors.green,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildImprovementImpactSection(BuildContext context) {
    final improvements = _getMockImprovementActions();
    final localizations = AppLocalizations.of(context);
    for (var item in improvements) {
      item['title'] = localizations.getTranslation(item['title']);
      item['description'] = localizations.getTranslation(item['description']);
      item['source'] = localizations.getTranslation(item['source']);
      item['impact'] = localizations.getTranslation(item['impact']);
    }

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Responsive Header
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 400) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        localizations.voiceCreatesChange,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        localizations.feedbackDrivesImprovements,
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                      const SizedBox(height: 8),
                      TextButton.icon(
                        onPressed: () =>
                            _showAllImprovements(context, improvements),
                        icon: const Icon(Icons.visibility, size: 14),
                        label: Text(
                          localizations.viewAll,
                          style: const TextStyle(fontSize: 11),
                        ),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                        ),
                      ),
                    ],
                  );
                } else {
                  return Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              localizations.voiceCreatesChange,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              localizations.feedbackDrivesImprovements,
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () =>
                            _showAllImprovements(context, improvements),
                        icon: const Icon(Icons.visibility, size: 16),
                        label: Text(
                          localizations.viewAll,
                          style: const TextStyle(fontSize: 12),
                        ),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                        ),
                      ),
                    ],
                  );
                }
              },
            ),

            const SizedBox(height: 20),

            // Improvement Items - Responsive Layout
            ...improvements
                .take(3)
                .map(
                  (improvement) => Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                improvement['status'].color.withValues(alpha: 255*0.1),
                                improvement['status'].color.withValues(alpha: 255*0.05),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: improvement['status'].color.withValues(alpha: 255*
                                0.3,
                              ),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Header Row - Responsive
                              LayoutBuilder(
                                builder: (context, headerConstraints) {
                                  if (headerConstraints.maxWidth < 350) {
                                    // Vertical layout for narrow screens
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.all(6),
                                              decoration: BoxDecoration(
                                                color: improvement['status']
                                                    .color
                                                    .withValues(alpha: 255*0.2),
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: Icon(
                                                Icons.trending_up,
                                                size: 14,
                                                color:
                                                    improvement['status'].color,
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Text(
                                                improvement['title'],
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 14,
                                                ),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 3,
                                          ),
                                          decoration: BoxDecoration(
                                            color: improvement['status'].color,
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Text(
                                            localizations.getTranslation(
                                              improvement['status'].displayName,
                                            ),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 9,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  } else {
                                    // Horizontal layout for wider screens
                                    return Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: improvement['status'].color
                                                .withValues(alpha: 255*0.2),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.trending_up,
                                            size: 16,
                                            color: improvement['status'].color,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            improvement['title'],
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: improvement['status'].color,
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          child: Text(
                                            localizations.getTranslation(
                                              improvement['status'].displayName,
                                            ),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  }
                                },
                              ),

                              const SizedBox(height: 12),

                              // Description - Responsive text sizing
                              LayoutBuilder(
                                builder: (context, textConstraints) {
                                  return Text(
                                    improvement['description'],
                                    style: TextStyle(
                                      color: Colors.grey[700],
                                      fontSize: textConstraints.maxWidth < 350
                                          ? 12
                                          : 13,
                                      height: 1.4,
                                    ),
                                    maxLines: textConstraints.maxWidth < 350
                                        ? 3
                                        : null,
                                    overflow: textConstraints.maxWidth < 350
                                        ? TextOverflow.ellipsis
                                        : null,
                                  );
                                },
                              ),

                              const SizedBox(height: 12),

                              // Footer Row - Responsive
                              LayoutBuilder(
                                builder: (context, footerConstraints) {
                                  if (footerConstraints.maxWidth < 350) {
                                    // Vertical layout for narrow
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 6,
                                            vertical: 3,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.blue.withValues(alpha: 255*0.1),
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                          ),
                                          child: Text(
                                            improvement['source'],
                                            style: const TextStyle(
                                              fontSize: 9,
                                              color: Colors.blue,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          improvement['impact'],
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Colors.grey[600],
                                            fontStyle: FontStyle.italic,
                                          ),
                                        ),
                                      ],
                                    );
                                  } else {
                                    // Horizontal layout
                                    return Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.blue.withValues(alpha: 255*0.1),
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                          ),
                                          child: Text(
                                            improvement['source'],
                                            style: const TextStyle(
                                              fontSize: 10,
                                              color: Colors.blue,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                        const Spacer(),
                                        Expanded(
                                          child: Text(
                                            improvement['impact'],
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.grey[600],
                                              fontStyle: FontStyle.italic,
                                            ),
                                            textAlign: TextAlign.right,
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                          ),
                                        ),
                                      ],
                                    );
                                  }
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildAcademicQualitySection(
    BuildContext context,
    dynamic studentProvider,
  ) {
    final localizations = AppLocalizations.of(context);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Responsive Header
            LayoutBuilder(
              builder: (context, constraints) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizations.academicExcellenceQuality,
                      style: TextStyle(
                        fontSize: constraints.maxWidth < 400 ? 18 : 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      localizations.coursesAligned,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: constraints.maxWidth < 400 ? 12 : 14,
                      ),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 20),

            // Course Cards - Enhanced Responsive
            ...((studentProvider.courses ?? []).map((course) {
              final qualityAlignment = _calculateCourseQualityAlignment(course);
              final hasEvaluation = course.hasEvaluation ?? false;

              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                child: Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Course Header - Responsive
                            LayoutBuilder(
                              builder: (context, headerConstraints) {
                                if (headerConstraints.maxWidth < 350) {
                                  // Vertical layout for narrow
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        localizations.getTranslation(
                                              course.name,
                                            ) ??
                                            'Course Name',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${course.code ?? 'CODE'} • ${localizations.getTranslation(course.instructor) ?? 'Instructor'}',
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 11,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      if (course.grade != null) ...[
                                        const SizedBox(height: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: _getGradeColor(
                                              course.grade!,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                          ),
                                          child: Text(
                                            '${course.grade!.toStringAsFixed(1)}%',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  );
                                } else {
                                  // Horizontal layout
                                  return Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              localizations.getTranslation(
                                                    course.name,
                                                  ) ??
                                                  'Course Name',
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              '${course.code ?? 'CODE'} • ${localizations.getTranslation(course.instructor) ?? 'Instructor'}',
                                              style: TextStyle(
                                                color: Colors.grey[600],
                                                fontSize: 12,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (course.grade != null)
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            color: _getGradeColor(
                                              course.grade!,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          child: Text(
                                            '${course.grade!.toStringAsFixed(1)}%',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                    ],
                                  );
                                }
                              },
                            ),

                            const SizedBox(height: 16),

                            // Quality Metrics - Enhanced Responsive
                            LayoutBuilder(
                              builder: (context, metricsConstraints) {
                                if (metricsConstraints.maxWidth < 300) {
                                  // Vertical stack for very narrow screens
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Quality Alignment
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.auto_graph,
                                                size: 12,
                                                color:
                                                    qualityAlignment['color'],
                                              ),
                                              const SizedBox(width: 4),
                                              Expanded(
                                                child: Text(
                                                  '${localizations.getTranslation('quality_alignment')}: ${qualityAlignment['score'].toInt()}%',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color:
                                                        qualityAlignment['color'],
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          LinearProgressIndicator(
                                            value:
                                                qualityAlignment['score'] / 100,
                                            backgroundColor: Colors.grey[300],
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                  qualityAlignment['color'],
                                                ),
                                            minHeight: 3,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      // Evaluation Status
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: hasEvaluation
                                              ? Colors.orange.withValues(alpha: 255*0.1)
                                              : Colors.green.withValues(alpha: 255*0.1),
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          border: Border.all(
                                            color: hasEvaluation
                                                ? Colors.orange
                                                : Colors.green,
                                            width: 1,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              hasEvaluation
                                                  ? Icons.pending_actions
                                                  : Icons.check_circle,
                                              size: 12,
                                              color: hasEvaluation
                                                  ? Colors.orange
                                                  : Colors.green,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              hasEvaluation
                                                  ? localizations
                                                        .getTranslation(
                                                          'eval_due',
                                                        )
                                                  : localizations
                                                        .getTranslation(
                                                          'completed',
                                                        ),
                                              style: TextStyle(
                                                fontSize: 9,
                                                color: hasEvaluation
                                                    ? Colors.orange
                                                    : Colors.green,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  );
                                } else {
                                  // Horizontal layout for wider screens
                                  return Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.auto_graph,
                                                  size: 14,
                                                  color:
                                                      qualityAlignment['color'],
                                                ),
                                                const SizedBox(width: 4),
                                                Expanded(
                                                  child: Text(
                                                    '${localizations.getTranslation('quality_alignment')}: ${qualityAlignment['score'].toInt()}%',
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      color:
                                                          qualityAlignment['color'],
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 4),
                                            LinearProgressIndicator(
                                              value:
                                                  qualityAlignment['score'] /
                                                  100,
                                              backgroundColor: Colors.grey[300],
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                    qualityAlignment['color'],
                                                  ),
                                              minHeight: 4,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: hasEvaluation
                                              ? Colors.orange.withValues(alpha: 255*0.1)
                                              : Colors.green.withValues(alpha: 255*0.1),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          border: Border.all(
                                            color: hasEvaluation
                                                ? Colors.orange
                                                : Colors.green,
                                            width: 1,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              hasEvaluation
                                                  ? Icons.pending_actions
                                                  : Icons.check_circle,
                                              size: 14,
                                              color: hasEvaluation
                                                  ? Colors.orange
                                                  : Colors.green,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              hasEvaluation
                                                  ? localizations
                                                        .getTranslation(
                                                          'eval_due',
                                                        )
                                                  : localizations
                                                        .getTranslation(
                                                          'completed',
                                                        ),
                                              style: TextStyle(
                                                fontSize: 10,
                                                color: hasEvaluation
                                                    ? Colors.orange
                                                    : Colors.green,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  );
                                }
                              },
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              );
            })),
          ],
        ),
      ),
    );
  }

  Widget _buildQualityInsightsSection(BuildContext context) {
    final insights = _getQualityInsights();
    final localizations = AppLocalizations.of(context);
    for (var item in insights) {
      item['title'] = localizations.getTranslation(item['title']);
      item['description'] = localizations.getTranslation(item['description']);
    }

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Responsive Header
            LayoutBuilder(
              builder: (context, constraints) {
                return Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.blue.withValues(alpha: 255*0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.lightbulb_outline,
                        color: Colors.blue,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        localizations.qualityInsightsTips,
                        style: TextStyle(
                          fontSize: constraints.maxWidth < 400 ? 18 : 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 20),

            // Insights List - Enhanced Responsive
            ...insights.map(
              (insight) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: insight['color'].withValues(alpha: 255*0.05),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: insight['color'].withValues(alpha: 255*0.2),
                        ),
                      ),
                      child: constraints.maxWidth < 350
                          ?
                            // Vertical layout for narrow screens
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      insight['icon'],
                                      color: insight['color'],
                                      size: 18,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        insight['title'],
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  insight['description'],
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 11,
                                    height: 1.3,
                                  ),
                                ),
                                if (insight['actionable']) ...[
                                  const SizedBox(height: 8),
                                  TextButton(
                                    onPressed: () => onNavigateToTab(2),
                                    style: TextButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 2,
                                      ),
                                      minimumSize: Size.zero,
                                    ),
                                    child: Text(
                                      localizations.getTranslation(
                                        'take_action',
                                      ),
                                      style: TextStyle(
                                        fontSize: 9,
                                        color: insight['color'],
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            )
                          :
                            // Horizontal layout for wider screens
                            Row(
                              children: [
                                Icon(
                                  insight['icon'],
                                  color: insight['color'],
                                  size: 20,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        insight['title'],
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                        ),
                                      ),
                                      Text(
                                        insight['description'],
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 12,
                                          height: 1.3,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (insight['actionable'])
                                  TextButton(
                                    onPressed: () => onNavigateToTab(2),
                                    style: TextButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      minimumSize: Size.zero,
                                    ),
                                    child: Text(
                                      localizations.getTranslation(
                                        'take_action',
                                      ),
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: insight['color'],
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper Widgets
  Widget _buildEnhancedStatItem(
    String label,
    String value,
    IconData icon,
    Color color, {
    String? subtitle,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 255*0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          textAlign: TextAlign.center,
        ),
        if (subtitle != null)
          Text(
            subtitle,
            style: TextStyle(fontSize: 9, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1,
      height: 50,
      color: Colors.grey[300],
      margin: const EdgeInsets.symmetric(horizontal: 16),
    );
  }

  // Helper Methods
  double _calculateQualityParticipationScore(dynamic studentProvider) {
    final completed = studentProvider?.completedSurveys?.length ?? 0;
    final pending = studentProvider?.pendingSurveys?.length ?? 0;
    final total = completed + pending;

    if (total == 0) return 85.0;

    final completionRate = (completed / total) * 100;
    final engagementBonus = completed > 5 ? 10.0 : 0.0;

    return (completionRate * 0.8 + engagementBonus).clamp(0.0, 100.0);
  }

  List<Map<String, dynamic>> _getMockNCAAStandards() {
    return [
      {
        'id': 'STD 1',
        'title': 'mission_planning',
        'score': 88.5,
        'studentRole': 'survey_participation',
      },
      {
        'id': 'STD 3',
        'title': 'quality_improvement',
        'score': 92.0,
        'studentRole': 'feedback_evaluations',
      },
      {
        'id': 'STD 4',
        'title': 'learning_teaching',
        'score': 85.5,
        'studentRole': 'course_evaluations',
      },
      {
        'id': 'STD 5',
        'title': 'student_services',
        'score': 78.0,
        'studentRole': 'service_feedback',
      },
      {
        'id': 'STD 7',
        'title': 'learning_resources',
        'score': 82.5,
        'studentRole': 'resource_evaluation',
      },
    ];
  }

  Color _getStandardColor(double score) {
    if (score >= 90) return Colors.green;
    if (score >= 80) return Colors.blue;
    if (score >= 70) return Colors.orange;
    return Colors.red;
  }

  List<Map<String, dynamic>> _getEngagementMetrics(dynamic studentProvider) {
    return [
      {
        'label': 'completion_rate',
        'value': 87.0,
        'unit': '%',
        'color': Colors.green,
      },
      {
        'label': 'feedback_quality',
        'value': 4.3,
        'unit': '/5',
        'color': Colors.blue,
      },
      {
        'label': 'response_time',
        'value': 2.1,
        'unit': ' days',
        'color': Colors.orange,
      },
    ];
  }

  List<PieChartSectionData> _buildEngagementPieData(
    List<Map<String, dynamic>> metrics,
  ) {
    return metrics
        .map(
          (metric) => PieChartSectionData(
            color: metric['color'],
            value: metric['value'] is double && metric['unit'] == '%'
                ? metric['value']
                : metric['value'] * 20, // Scale for visualization
            title: '${metric['value']}${metric['unit']}',
            radius: 30,
            titleStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        )
        .toList();
  }

  int _getPendingCountByCategory(SurveyCategory category) {
    // Mock data - in real app, filter by category
    switch (category) {
      case SurveyCategory.courseEvaluation:
        return 2;
      case SurveyCategory.instructorEvaluation:
        return 1;
      case SurveyCategory.serviceQuality:
        return 1;
      default:
        return 0;
    }
  }

  int _getCompletedCountByCategory(SurveyCategory category) {
    // Mock data - in real app, filter by category
    switch (category) {
      case SurveyCategory.courseEvaluation:
        return 5;
      case SurveyCategory.instructorEvaluation:
        return 3;
      case SurveyCategory.programAssessment:
        return 1;
      default:
        return 2;
    }
  }

  IconData _getCategoryIcon(SurveyCategory category) {
    switch (category) {
      case SurveyCategory.courseEvaluation:
        return Icons.school;
      case SurveyCategory.instructorEvaluation:
        return Icons.person;
      case SurveyCategory.programAssessment:
        return Icons.assessment;
      case SurveyCategory.institutionalSatisfaction:
        return Icons.sentiment_satisfied;
      case SurveyCategory.serviceQuality:
        return Icons.support_agent;
      case SurveyCategory.facilityAssessment:
        return Icons.business;
      case SurveyCategory.graduateOutcome:
        return Icons.work;
      case SurveyCategory.employerFeedback:
        return Icons.business_center;
    }
  }

  List<Map<String, dynamic>> _getMockImprovementActions() {
    return [
      {
        'title': 'extended_library_hours',
        'description': 'library_hours_desc',
        'source': 'student_facility_survey',
        'status': ActionStatus.completed,
        'impact': 'improved_study_environment',
      },
      {
        'title': 'enhanced_wifi',
        'description': 'wifi_desc',
        'source': 'student_feedback_source',
        'status': ActionStatus.inProgress,
        'impact': 'better_learning_experience',
      },
      {
        'title': 'course_material_updates',
        'description': 'material_updates_desc',
        'source': 'course_evaluation_source',
        'status': ActionStatus.completed,
        'impact': 'more_relevant_content',
      },
    ];
  }

  Map<String, dynamic> _calculateCourseQualityAlignment(dynamic course) {
    double baseScore = 75.0;
    Color color = Colors.orange;

    // Bonus for completed evaluations
    if (!(course?.hasEvaluation ?? true)) {
      baseScore += 15.0;
      color = Colors.green;
    }

    // Grade-based adjustment
    if (course?.grade != null) {
      if (course.grade >= 85) {
        baseScore += 10.0;
        color = Colors.green;
      } else if (course.grade >= 75) {
        baseScore += 5.0;
        color = Colors.blue;
      }
    }

    return {'score': baseScore.clamp(0.0, 100.0), 'color': color};
  }

  Color _getGradeColor(double grade) {
    if (grade >= 90) return Colors.green;
    if (grade >= 80) return Colors.blue;
    if (grade >= 70) return Colors.orange;
    return Colors.red;
  }

  List<Map<String, dynamic>> _getQualityInsights() {
    return [
      {
        'title': 'complete_pending',
        'description': 'pending_evaluations_desc',
        'icon': Icons.assignment_late,
        'color': Colors.orange,
        'actionable': true,
      },
      {
        'title': 'quality_champion_status',
        'description': 'quality_champion_desc',
        'icon': Icons.emoji_events,
        'color': Colors.purple,
        'actionable': true,
      },
      {
        'title': 'feedback_impact',
        'description': 'feedback_impact_desc',
        'icon': Icons.trending_up,
        'color': Colors.green,
        'actionable': false,
      },
    ];
  }

  void _showAllImprovements(
    BuildContext context,
    List<Map<String, dynamic>> improvements,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        maxChildSize: 0.9,
        minChildSize: 0.5,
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

              const Text(
                'Your Impact on Quality',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              const Text(
                'Every piece of feedback creates positive change',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: improvements.length,
                  itemBuilder: (context, index) {
                    final improvement = improvements[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: improvement['status'].color
                                        .withValues(alpha: 255*0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.auto_awesome,
                                    color: improvement['status'].color,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    improvement['title'],
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: improvement['status'].color,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    improvement['status'].displayName,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 12),

                            Text(
                              improvement['description'],
                              style: const TextStyle(fontSize: 14, height: 1.5),
                            ),

                            const SizedBox(height: 12),

                            Row(
                              children: [
                                Chip(
                                  label: Text(
                                    improvement['source'],
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                  backgroundColor: Colors.blue.withValues(alpha: 255*0.1),
                                  side: BorderSide.none,
                                  padding: EdgeInsets.zero,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                const Spacer(),
                                Text(
                                  improvement['impact'],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Mock enums and classes for completeness
enum SurveyCategory {
  courseEvaluation,
  instructorEvaluation,
  programAssessment,
  institutionalSatisfaction,
  serviceQuality,
  facilityAssessment,
  graduateOutcome,
  employerFeedback;

  String get displayName {
    switch (this) {
      case SurveyCategory.courseEvaluation:
        return 'course_evaluation';
      case SurveyCategory.instructorEvaluation:
        return 'instructor_evaluation';
      case SurveyCategory.programAssessment:
        return 'program_assessment';
      case SurveyCategory.institutionalSatisfaction:
        return 'institutional_satisfaction';
      case SurveyCategory.serviceQuality:
        return 'service_quality';
      case SurveyCategory.facilityAssessment:
        return 'facility_assessment';
      case SurveyCategory.graduateOutcome:
        return 'graduate_outcome';
      case SurveyCategory.employerFeedback:
        return 'employer_feedback';
    }
  }
}

enum ActionStatus {
  completed,
  inProgress,
  planned;

  String get displayName {
    switch (this) {
      case ActionStatus.completed:
        return 'completed_status';
      case ActionStatus.inProgress:
        return 'in_progress_status';
      case ActionStatus.planned:
        return 'planned_status';
    }
  }

  Color get color {
    switch (this) {
      case ActionStatus.completed:
        return Colors.green;
      case ActionStatus.inProgress:
        return Colors.orange;
      case ActionStatus.planned:
        return Colors.blue;
    }
  }
}
