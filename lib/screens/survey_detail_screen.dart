import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import '../models/student_models.dart';
import '../providers/student_provider.dart';
import '../utils/app_localizations.dart';
import '../utils/app_theme.dart';

class SurveyDetailScreen extends StatefulWidget {
  final Survey survey;

  const SurveyDetailScreen({super.key, required this.survey});

  @override
  State<SurveyDetailScreen> createState() => _SurveyDetailScreenState();
}

class _SurveyDetailScreenState extends State<SurveyDetailScreen> {
  final Map<String, dynamic> _responses = {};
  final PageController _pageController = PageController();
  bool _isSubmitting = false;
  int _currentPage = 0;
  AppLocalizations get localizations => AppLocalizations.of(context);


  final List<Map<String, dynamic>> _questions = [
    {
      'id': 'overall_rating',
      'type': 'rating',
      'question': 'overall_rating',
      'description': 'overall_rating_desc',
      'required': true,
    },
    {
      'id': 'content_quality',
      'type': 'rating',
      'question': 'content_quality',
      'description': 'content_quality_desc',
      'required': true,
    },
    {
      'id': 'instructor_effectiveness',
      'type': 'rating',
      'question': 'instructor_effectiveness',
      'description': 'instructor_effectiveness_desc',
      'required': true,
    },
    {
      'id': 'learning_objectives',
      'type': 'multiple_choice',
      'question': 'learning_objectives',
      'description': 'learning_objectives_desc',
      'options': ['strongly_agree', 'agree', 'neutral', 'disagree', 'strongly_disagree'],
      'required': true,
    },
    {
      'id': 'workload',
      'type': 'multiple_choice',
      'question': 'course_workload',
      'description': 'course_workload_desc',
      'options': ['too_heavy', 'heavy', 'just_right', 'light', 'too_light'],
      'required': true,
    },
    {
      'id': 'teaching_methods',
      'type': 'multiple_choice',
      'question': 'teaching_methods',
      'description': 'teaching_methods_desc',
      'options': ['excellent', 'very_good', 'good', 'fair', 'poor'],
      'required': true,
    },
    {
      'id': 'improvements',
      'type': 'text',
      'question': 'course_improvements',
      'description': 'course_improvements_desc',
      'required': false,
    },
    {
      'id': 'additional_comments',
      'type': 'text',
      'question': 'additional_comments',
      'description': 'additional_comments_desc',
      'required': false,
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.courseEvaluation),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => _showExitConfirmation(),
        ),
        actions: [
          TextButton(
            onPressed: _currentPage > 0 ? _previousPage : null,
            child: Text(
              localizations.previous,
              style: TextStyle(
                color: _currentPage > 0 ? Colors.white : Colors.white54,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Survey Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppTheme.primaryColor.withOpacity(0.1),
                  Colors.transparent,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  localizations.getTranslation(widget.survey.type),
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      _getSurveyTypeIcon(),
                      size: 16,
                      color: AppTheme.primaryColor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      localizations.getTranslation(widget.survey.subject),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                // Display additional info dynamically
                ...widget.survey.additionalInfo.map((info) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    children: [
                      Icon(
                        _getIconForKey(info.key),
                        size: 16,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${localizations.getTranslation(info.key)}: ',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          localizations.getTranslation(info.value),
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
                const SizedBox(height: 12),
                // Progress Bar
                Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        value: (_currentPage + 1) / _questions.length,
                        backgroundColor: Colors.grey[300],
                        valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${_currentPage + 1} of ${_questions.length}',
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

          // Questions PageView
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _questions.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                final question = _questions[index];
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: _buildQuestionCard(question, index),
                );
              },
            ),
          ),

          // Navigation Bar
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              children: [
                if (_currentPage < _questions.length - 1) ...[
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _nextPage,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(color: AppTheme.primaryColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        localizations.nextQuestion,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                    ),
                  ),
                ] else ...[
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isSubmitting ? null : _submitSurvey,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: _isSubmitting
                          ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                          : Text(
                        localizations.submitEvaluation,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(Map<String, dynamic> question, int index) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Question Header
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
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
                        localizations.getTranslation(question['question']),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (question['required'])
                        Text(
                          '${localizations.required} *',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Question Description
            if (question['description'] != null) ...[
              Text(
                localizations.getTranslation(question['description']),
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 24),
            ],

            // Question Input
            _buildQuestionInput(question),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionInput(Map<String, dynamic> question) {
    switch (question['type']) {
      case 'rating':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localizations.getTranslation('rate_from_1_to_5'),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: RatingBar.builder(
                initialRating: _responses[question['id']]?.toDouble() ?? 0,
                minRating: 1,
                direction: Axis.horizontal,
                allowHalfRating: false,
                itemCount: 5,
                itemSize: 40,
                itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                itemBuilder: (context, index) => Icon(
                  Icons.star,
                  color: AppTheme.accentColor,
                ),
                onRatingUpdate: (rating) {
                  setState(() {
                    _responses[question['id']] = rating.toInt();
                  });
                },
              ),
            ),
            const SizedBox(height: 12),
            if (_responses[question['id']] != null)
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _getRatingText(_responses[question['id']]),
                    style: TextStyle(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        );

      case 'multiple_choice':
        return Column(
          children: (question['options'] as List<String>).map((option) {
            final isSelected = _responses[question['id']] == option;
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () {
                  setState(() {
                    _responses[question['id']] = option;
                  });
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isSelected ? AppTheme.primaryColor : Colors.grey[300]!,
                      width: isSelected ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    color: isSelected ? AppTheme.primaryColor.withOpacity(0.05) : null,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected ? AppTheme.primaryColor : Colors.grey[400]!,
                            width: 2,
                          ),
                          color: isSelected ? AppTheme.primaryColor : null,
                        ),
                        child: isSelected
                            ? const Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 14,
                        )
                            : null,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          localizations.getTranslation(option),
                          style: TextStyle(
                            fontSize: 16,
                            color: isSelected ? AppTheme.primaryColor : Colors.black87,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        );

      case 'text':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              maxLines: 5,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppTheme.primaryColor, width: 2),
                ),
                hintText: localizations.getTranslation('enter_response_here'),
                hintStyle: TextStyle(color: Colors.grey[400]),
              ),
              onChanged: (value) {
                _responses[question['id']] = value;
              },
              initialValue: _responses[question['id']] ?? '',
            ),
            const SizedBox(height: 8),
            Text(
              localizations.getTranslation('optional_share_thoughts'),
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[500],
              ),
            ),
          ],
        );

      default:
        return const SizedBox.shrink();
    }
  }

  String _getRatingText(int rating) {
    switch (rating) {
      case 1:
        return localizations.poor;
      case 2:
        return localizations.fair;
      case 3:
        return localizations.good;
      case 4:
        return localizations.veryGood;
      case 5:
        return localizations.excellent;
      default:
        return '';
    }
  }

  void _nextPage() {
    if (_currentPage < _questions.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _submitSurvey() async {
    // Validate required fields
    final requiredQuestions = _questions.where((q) => q['required'] == true);
    for (final question in requiredQuestions) {
      if (_responses[question['id']] == null ||
          (_responses[question['id']] is String &&
              _responses[question['id']].toString().trim().isEmpty)) {

        // Navigate to the question that needs to be answered
        final questionIndex = _questions.indexOf(question);
        _pageController.animateToPage(
          questionIndex,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${localizations.getTranslation('answer_required')}: ${localizations.getTranslation(question['question'])}'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        );
        return;
      }
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      final studentProvider = Provider.of<StudentProvider>(context, listen: false);
      final success = await studentProvider.submitSurveyResponse(
        widget.survey.id,
        _responses,
      );

      if (success && mounted) {
        // Show success dialog
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green, size: 28),
                SizedBox(width: 12),
                Text(localizations.success),
              ],
            ),
            content: Text(
              localizations.getTranslation('evaluation_submitted'),
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close dialog
                  Navigator.of(context).pop(); // Close survey screen
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text(localizations.done, style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        );
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(localizations.getTranslation('evaluation_failed')),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(localizations.errorOccurred),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  void _showExitConfirmation() {
    if (_responses.isNotEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(localizations.exitEvaluation),
          content: Text(
            localizations.progressLost,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(localizations.continueEvaluation),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                Navigator.of(context).pop(); // Close survey screen
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text(localizations.exit, style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      );
    } else {
      Navigator.of(context).pop();
    }
  }

    IconData _getIconForKey(String key) {
    switch (key.toLowerCase()) {
      case 'course':
        return Icons.book;
      case 'instructor':
        return Icons.person;
      case 'department':
        return Icons.business;
      case 'semester':
        return Icons.calendar_today;
      case 'course code':
        return Icons.code;
      case 'credit hours':
        return Icons.access_time;
      case 'location':
        return Icons.location_on;
      case 'service':
        return Icons.support_agent;
      case 'facility':
        return Icons.business;
      default:
        return Icons.info_outline;
    }
  }
  IconData _getSurveyTypeIcon() {
    switch (widget.survey.type.toLowerCase()) {
      case 'course_evaluation':
        return Icons.school;
      case 'instructor_evaluation':
        return Icons.person_outline;
      case 'program_assessment':
        return Icons.assessment;
      case 'institutional_satisfaction':
        return Icons.sentiment_satisfied;
      case 'service_quality':
        return Icons.support_agent;
      case 'facility_assessment':
        return Icons.business;
      case 'graduate_outcome':
        return Icons.work_outline;
      case 'employer_feedback':
        return Icons.business_center;
      case 'peer_evaluation':
        return Icons.group;
      case 'self_assessment':
        return Icons.self_improvement;
      case 'exit_survey':
        return Icons.exit_to_app;
      case 'orientation_feedback':
        return Icons.explore;
      case 'training_evaluation':
        return Icons.fitness_center;
      case 'event_feedback':
        return Icons.event;
      default:
        return Icons.poll;
    }
  }
}