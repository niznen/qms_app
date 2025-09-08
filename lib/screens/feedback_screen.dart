import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/student_provider.dart';
import '../utils/app_localizations.dart';
import '../utils/app_theme.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  int _selectedTabIndex = 0;

  AppLocalizations get localizations => AppLocalizations.of(context);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.feedback),
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          // Tab Selection
          Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedTabIndex = 0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _selectedTabIndex == 0 ? AppTheme.primaryColor : Colors.transparent,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Text(
                        localizations.myFeedback,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: _selectedTabIndex == 0 ? Colors.white : Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedTabIndex = 1),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _selectedTabIndex == 1 ? AppTheme.primaryColor : Colors.transparent,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Text(
                        localizations.analytics,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: _selectedTabIndex == 1 ? Colors.white : Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: _selectedTabIndex == 0
                ? _buildMyFeedbackTab()
                : _buildAnalyticsTab(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showGeneralFeedbackDialog(),
        backgroundColor: AppTheme.primaryColor,
        child: const Icon(Icons.add_comment, color: Colors.white),
      ),
    );
  }

  Widget _buildMyFeedbackTab() {
    return Consumer<StudentProvider>(
      builder: (context, provider, child) {
        final completedSurveys = provider.completedSurveys ?? [];

        if (completedSurveys.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.feedback_outlined,
                  size: 64,
                  color: Colors.grey,
                ),
                SizedBox(height: 16),
                Text(
                  localizations.noFeedback,
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Summary Cards
            Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Text(
                            '${completedSurveys.length}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                          Text(localizations.completed),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Text(
                            _getAverageRating().toStringAsFixed(1),
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.secondaryColor,
                            ),
                          ),
                          Text(localizations.avgRating),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Feedback History
            Text(
              localizations.feedbackHistory,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),

            ...completedSurveys.map((survey) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: AppTheme.primaryColor,
                  child: Icon(Icons.star, color: Colors.white),
                ),
                title: Text(localizations.getTranslation(survey.subject) ?? 'Survey'),
                subtitle: Text(localizations.getTranslation(survey.type) ?? 'Course'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      survey.rating?.toStringAsFixed(1) ?? 'N/A',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const Icon(Icons.star, color: Colors.amber, size: 16),
                  ],
                ),
                onTap: () => _showFeedbackDetails(survey),
              ),
            )),
          ],
        );
      },
    );
  }

  Widget _buildAnalyticsTab() {
    return Consumer<StudentProvider>(
      builder: (context, provider, child) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Course Performance Chart
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        localizations.coursePerformance,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 200,
                        child: BarChart(
                          BarChartData(
                            alignment: BarChartAlignment.spaceAround,
                            barGroups: _buildBarChartData(provider.courses ?? []),
                            titlesData: FlTitlesData(
                              leftTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 40,
                                  getTitlesWidget: (value, meta) {
                                    return Text(
                                      value.toInt().toString(),
                                      style: const TextStyle(fontSize: 12),
                                    );
                                  },
                                ),
                              ),
                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  getTitlesWidget: (value, meta) {
                                    final courses = provider.courses ?? [];
                                    if (value.toInt() < courses.length) {
                                      return Padding(
                                        padding: const EdgeInsets.only(top: 8),
                                        child: Text(
                                          courses[value.toInt()].code ?? 'Course',
                                          style: const TextStyle(fontSize: 10),
                                        ),
                                      );
                                    }
                                    return const SizedBox.shrink();
                                  },
                                ),
                              ),
                              rightTitles: AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                              topTitles: AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                            ),
                            borderData: FlBorderData(show: false),
                            gridData: FlGridData(show: true),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Feedback Distribution
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        localizations.feedbackDistribution,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      if ((provider.completedSurveys ?? []).isNotEmpty)
                        SizedBox(
                          height: 200,
                          child: PieChart(
                            PieChartData(
                              sections: _buildPieChartData(provider.completedSurveys ?? []),
                              borderData: FlBorderData(show: false),
                              sectionsSpace: 2,
                              centerSpaceRadius: 40,
                            ),
                          ),
                        )
                      else
                        const Center(
                          child: Text(
                            'No feedback data available',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Academic Insights
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        localizations.academicInsights,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      _buildInsightItem(
                        localizations.highestPerformanceCourse,
                        _getHighestPerformingCourse(provider.courses ?? []),
                        Icons.trending_up,
                        Colors.green,
                      ),
                      _buildInsightItem(
                        localizations.mostChallengingCourse,
                        _getMostChallengingCourse(provider.courses ?? []),
                        Icons.trending_down,
                        Colors.red,
                      ),
                      _buildInsightItem(
                        localizations.overallSatisfaction,
                        '${_getAverageRating().toStringAsFixed(1)}/5.0',
                        Icons.sentiment_satisfied,
                        Colors.blue,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  List<BarChartGroupData> _buildBarChartData(List<dynamic> courses) {
    return courses.asMap().entries.map<BarChartGroupData>((entry) {
      final index = entry.key;
      final course = entry.value;
      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: (course.grade as num?)?.toDouble() ?? 0,
            color: _getGradeColor((course.grade as num?)?.toDouble() ?? 0),
            width: 20,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      );
    }).toList();
  }

  List<PieChartSectionData> _buildPieChartData(List<dynamic> completedSurveys) {
    final Map<String, int> ratingCounts = {
      'Excellent (4.5-5.0)': 0,
      'Good (3.5-4.4)': 0,
      'Average (2.5-3.4)': 0,
      'Below Average (1.5-2.4)': 0,
      'Poor (1.0-1.4)': 0,
    };

    for (final survey in completedSurveys) {
      final rating = (survey.rating as num?)?.toDouble() ?? 0;
      if (rating >= 4.5) {
        ratingCounts['Excellent (4.5-5.0)'] = ratingCounts['Excellent (4.5-5.0)']! + 1;
      } else if (rating >= 3.5) {
        ratingCounts['Good (3.5-4.4)'] = ratingCounts['Good (3.5-4.4)']! + 1;
      } else if (rating >= 2.5) {
        ratingCounts['Average (2.5-3.4)'] = ratingCounts['Average (2.5-3.4)']! + 1;
      } else if (rating >= 1.5) {
        ratingCounts['Below Average (1.5-2.4)'] = ratingCounts['Below Average (1.5-2.4)']! + 1;
      } else {
        ratingCounts['Poor (1.0-1.4)'] = ratingCounts['Poor (1.0-1.4)']! + 1;
      }
    }

    const colors = [Colors.green, Colors.blue, Colors.orange, Colors.red, Colors.grey];

    return ratingCounts.entries.where((entry) => entry.value > 0).map((entry) {
      final index = ratingCounts.keys.toList().indexOf(entry.key);
      return PieChartSectionData(
        color: colors[index],
        value: entry.value.toDouble(),
        title: '${entry.value}',
        radius: 60,
        titleStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }

  Widget _buildInsightItem(String title, String value, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 255*0.1),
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
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  double _getAverageRating() {
    final provider = Provider.of<StudentProvider>(context, listen: false);
    final completedSurveys = provider.completedSurveys ?? [];

    if (completedSurveys.isEmpty) return 0.0;

    final surveysWithRating = completedSurveys
        .where((survey) => survey.rating != null)
        .toList();

    if (surveysWithRating.isEmpty) return 0.0;

    final totalRating = surveysWithRating
        .fold(0.0, (sum, survey) => sum + ((survey.rating as num?)?.toDouble() ?? 0));

    return totalRating / surveysWithRating.length;
  }

  String _getHighestPerformingCourse(List<dynamic> courses) {
    if (courses.isEmpty) return 'N/A';

    final courseWithGrades = courses
        .where((c) => c.grade != null)
        .toList();

    if (courseWithGrades.isEmpty) return 'N/A';

    // Fix: Explicit type casting to avoid dynamic comparison error
    courseWithGrades.sort((a, b) {
      final gradeA = (a.grade as num?)?.toDouble() ?? 0.0;
      final gradeB = (b.grade as num?)?.toDouble() ?? 0.0;
      return gradeB.compareTo(gradeA); // Descending order
    });

    final topCourse = courseWithGrades.first;
    final grade = (topCourse.grade as num?)?.toDouble() ?? 0.0;
    return '${topCourse.code ?? 'Course'} (${grade.toStringAsFixed(1)}%)';
  }

  String _getMostChallengingCourse(List<dynamic> courses) {
    if (courses.isEmpty) return 'N/A';

    final courseWithGrades = courses
        .where((c) => c.grade != null)
        .toList();

    if (courseWithGrades.isEmpty) return 'N/A';

    // Fix: Explicit type casting to avoid dynamic comparison error
    courseWithGrades.sort((a, b) {
      final gradeA = (a.grade as num?)?.toDouble() ?? 0.0;
      final gradeB = (b.grade as num?)?.toDouble() ?? 0.0;
      return gradeA.compareTo(gradeB); // Ascending order
    });

    final challengingCourse = courseWithGrades.first;
    final grade = (challengingCourse.grade as num?)?.toDouble() ?? 0.0;
    return '${challengingCourse.code ?? 'Course'} (${grade.toStringAsFixed(1)}%)';
  }

  Color _getGradeColor(double grade) {
    if (grade >= 90) return Colors.green;
    if (grade >= 80) return Colors.blue;
    if (grade >= 70) return Colors.orange;
    return Colors.red;
  }

  void _showFeedbackDetails(dynamic survey) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(survey.title ?? 'Survey Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Course: ${survey.courseName ?? 'N/A'}'),
            Text('Instructor: ${survey.instructorName ?? 'N/A'}'),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 20),
                const SizedBox(width: 4),
                Text(
                  'Rating: ${survey.rating?.toStringAsFixed(1) ?? 'N/A'}/5.0',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showGeneralFeedbackDialog() {
    final TextEditingController feedbackController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.generalFeedback),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Share your general feedback about the academic experience:'),
            const SizedBox(height: 16),
            TextFormField(
              controller: feedbackController,
              maxLines: 4,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter your feedback...',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (feedbackController.text.trim().isNotEmpty) {
                // In a real app, submit to backend
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Feedback submitted successfully!'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }
}