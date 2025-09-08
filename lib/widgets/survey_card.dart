import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/student_models.dart';
import '../utils/app_localizations.dart';
import '../utils/app_theme.dart';

class SurveyCard extends StatelessWidget {
  final Survey survey;
  final VoidCallback? onTap;

  const SurveyCard({
    super.key,
    required this.survey,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isExpired = DateTime.now().isAfter(survey.endDate);
    final daysLeft = survey.endDate.difference(DateTime.now()).inDays;
    final localizations = AppLocalizations.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 3,
      child: InkWell(
        onTap: survey.isCompleted || isExpired ? null : onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _getSurveyTypeColor().withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      _getSurveyTypeIcon(),
                      size: 20,
                      color: _getSurveyTypeColor(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          localizations.getTranslation(survey.type),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: _getSurveyTypeColor(),
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getStatusColor().withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            localizations.getTranslation(survey.status),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                              color: _getStatusColor(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  if (survey.isCompleted && !isExpired)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: daysLeft <= 2 ? Colors.red.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '$daysLeft ${localizations.daysLeft}',
                        style: TextStyle(
                          fontSize: 10,
                          color: daysLeft <= 2 ? Colors.red : Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                localizations.getTranslation(survey.subject), // Using subject instead of title
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                localizations.getTranslation(survey.description),
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              
              // Display additional info dynamically
              ...survey.additionalInfo.map((info) => Padding(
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
              
              const SizedBox(height: 8),
              Row(
                children: [
                  if (survey.isCompleted && survey.rating != null)
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          size: 16,
                          color: Colors.amber,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          survey.rating!.toStringAsFixed(1),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  const Spacer(),
                  const SizedBox(width: 8),
                  Text(
                    '${localizations.due}: ${DateFormat('MMM dd').format(survey.endDate)}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    // return Card(
    //   margin: const EdgeInsets.only(bottom: 12),
    //   elevation: 3,
    //   child: InkWell(
    //     onTap: survey.isCompleted || isExpired ? null : onTap,
    //     borderRadius: BorderRadius.circular(12),
    //     child: Container(
    //       padding: const EdgeInsets.all(16),
    //       child: Column(
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [
    //           Row(
    //             children: [
    //               Container(
    //                 padding: const EdgeInsets.symmetric(
    //                   horizontal: 8,
    //                   vertical: 4,
    //                 ),
    //                 decoration: BoxDecoration(
    //                   color: _getStatusColor().withOpacity(0.1),
    //                   borderRadius: BorderRadius.circular(12),
    //                 ),
    //                 child: Text(
    //                   //_getStatusText(),
                      
    //                   style: TextStyle(
    //                     fontWeight: FontWeight.bold,
    //                     fontSize: 12,
    //                     color: _getStatusColor(),
    //                   ),
    //                 ),
    //               ),
    //               const Spacer(),
    //               if (!survey.isCompleted && !isExpired)
    //                 Container(
    //                   padding: const EdgeInsets.symmetric(
    //                     horizontal: 8,
    //                     vertical: 4,
    //                   ),
    //                   decoration: BoxDecoration(
    //                     color: daysLeft <= 2 ? Colors.red.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
    //                     borderRadius: BorderRadius.circular(12),
    //                   ),
    //                   child: Text(
    //                     daysLeft == 0 ? 'Due Today' : '$daysLeft days left',
    //                     style: TextStyle(
    //                       fontSize: 10,
    //                       color: daysLeft <= 2 ? Colors.red : Colors.orange,
    //                       fontWeight: FontWeight.bold,
    //                     ),
    //                   ),
    //                 ),
    //             ],
    //           ),
    //           const SizedBox(height: 12),
    //           Text(
    //             survey.title,
    //             style: const TextStyle(
    //               fontSize: 16,
    //               fontWeight: FontWeight.bold,
    //             ),
    //           ),
    //           const SizedBox(height: 4),
    //           Text(
    //             survey.titleArabic,
    //             style: TextStyle(
    //               fontSize: 14,
    //               color: Colors.grey[600],
    //             ),
    //           ),
    //           const SizedBox(height: 8),
    //           Text(
    //             survey.description,
    //             style: TextStyle(
    //               fontSize: 14,
    //               color: Colors.grey[700],
    //             ),
    //             maxLines: 2,
    //             overflow: TextOverflow.ellipsis,
    //           ),
    //           const SizedBox(height: 12),
    //           Row(
    //             children: [
    //               Icon(
    //                 Icons.book,
    //                 size: 16,
    //                 color: Colors.grey[600],
    //               ),
    //               const SizedBox(width: 4),
    //               Expanded(
    //                 child: Text(
    //                   survey.courseName,
    //                   style: TextStyle(
    //                     fontSize: 14,
    //                     color: Colors.grey[600],
    //                     fontWeight: FontWeight.w500,
    //                   ),
    //                 ),
    //               ),
    //               if (survey.isCompleted && survey.rating != null)
    //                 Row(
    //                   children: [
    //                     const Icon(
    //                       Icons.star,
    //                       size: 16,
    //                       color: Colors.amber,
    //                     ),
    //                     const SizedBox(width: 2),
    //                     Text(
    //                       survey.rating!.toStringAsFixed(1),
    //                       style: const TextStyle(
    //                         fontWeight: FontWeight.bold,
    //                       ),
    //                     ),
    //                   ],
    //                 ),
    //             ],
    //           ),
    //           const SizedBox(height: 8),
    //           Row(
    //             children: [
    //               Icon(
    //                 Icons.person,
    //                 size: 16,
    //                 color: Colors.grey[600],
    //               ),
    //               const SizedBox(width: 4),
    //               Text(
    //                 survey.instructorName,
    //                 style: TextStyle(
    //                   fontSize: 14,
    //                   color: Colors.grey[600],
    //                 ),
    //               ),
    //               const Spacer(),
    //               Text(
    //                 'Due: ${DateFormat('MMM dd').format(survey.endDate)}',
    //                 style: TextStyle(
    //                   fontSize: 12,
    //                   color: Colors.grey[600],
    //                 ),
    //               ),
    //             ],
    //           ),
    //         ],
    //       ),
    //     ),
    //   ),
    // );
  }

  Color _getStatusColor() {
    if (survey.isCompleted) return Colors.green;
    if (DateTime.now().isAfter(survey.endDate)) return Colors.red;
    return AppTheme.accentColor;
  }

  String _getStatusText() {
    if (survey.isCompleted) return 'Completed';
    if (DateTime.now().isAfter(survey.endDate)) return 'Expired';
    return survey.type == 'course_evaluation' ? 'Course Eval' : 'Instructor Eval';
  }

  // Helper method to get appropriate icon for additional info keys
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

  // Survey type icon mapping
  IconData _getSurveyTypeIcon() {
    switch (survey.type.toLowerCase()) {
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

  // Survey type color mapping
  Color _getSurveyTypeColor() {
    switch (survey.type.toLowerCase()) {
      case 'course_evaluation':
        return Colors.blue;
      case 'instructor_evaluation':
        return Colors.green;
      case 'program_assessment':
        return Colors.orange;
      case 'institutional_satisfaction':
        return Colors.purple;
      case 'service_quality':
        return Colors.cyan;
      case 'facility_assessment':
        return Colors.brown;
      case 'graduate_outcome':
        return Colors.indigo;
      case 'employer_feedback':
        return Colors.teal;
      case 'peer_evaluation':
        return Colors.pink;
      case 'self_assessment':
        return Colors.lime;
      case 'exit_survey':
        return Colors.red;
      case 'orientation_feedback':
        return Colors.amber;
      case 'training_evaluation':
        return Colors.deepOrange;
      case 'event_feedback':
        return Colors.deepPurple;
      default:
        return Colors.grey;
    }
  }
}