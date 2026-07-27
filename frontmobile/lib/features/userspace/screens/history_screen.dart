import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';
import 'package:go_router/go_router.dart';

const _primary = AppColors.sidebarTop;
const _primaryLight = AppColors.sidebarBottom;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;
const _bgColor = AppColors.scaffoldBackground;

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
} 

class _HistoryScreenState extends State<HistoryScreen> {
  final List<LearningActivity> _activities = [
    LearningActivity(
      type: ActivityType.lesson,
      title: 'Sécurité de votre compte',
      moduleTitle: 'Commencement et sécurité',
      date: DateTime.now().subtract(const Duration(hours: 2)),
      duration: 10,
      completed: true,
    ),
    LearningActivity(
      type: ActivityType.quiz,
      title: 'Évaluation du module',
      moduleTitle: 'Commencement et sécurité',
      date: DateTime.now().subtract(const Duration(hours: 3)),
      score: 3,
      totalQuestions: 4,
      passed: true,
    ),
    LearningActivity(
      type: ActivityType.lesson,
      title: 'Bienvenue sur SocialWise',
      moduleTitle: 'Commencement et sécurité',
      date: DateTime.now().subtract(const Duration(days: 1)),
      duration: 8,
      completed: true,
    ),
    LearningActivity(
      type: ActivityType.quiz,
      title: 'Évaluation du module',
      moduleTitle: 'Le cyberharcèlement',
      date: DateTime.now().subtract(const Duration(days: 2)),
      score: 2,
      totalQuestions: 4,
      passed: false,
    ),
    LearningActivity(
      type: ActivityType.lesson,
      title: 'Reconnaître le cyberharcèlement',
      moduleTitle: 'Le cyberharcèlement',
      date: DateTime.now().subtract(const Duration(days: 2)),
      duration: 10,
      completed: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: context.pagePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          SizedBox(height: context.isMobile ? 24 : 40),
          _buildStatsCards(context),
          SizedBox(height: context.isMobile ? 24 : 40),
          _buildActivityTimeline(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Historique d\'apprentissage',
            style: GoogleFonts.outfit(fontSize: context.titleFontSize, fontWeight: FontWeight.bold, color: _textDark)),
        const SizedBox(height: 8),
        Text('Suivez votre progression et vos accomplissements dans les modules éducatifs.',
            style: GoogleFonts.inter(fontSize: context.subtitleFontSize, color: _textLight, height: 1.6)),
      ],
    );
  }

  Widget _buildStatsCards(BuildContext context) {
    final totalLessons = _activities.where((a) => a.type == ActivityType.lesson && a.completed == true).length;
    final totalQuizzes = _activities.where((a) => a.type == ActivityType.quiz).length;
    final passedQuizzes = _activities.where((a) => a.type == ActivityType.quiz && a.passed == true).length;
    final totalDuration = _activities.where((a) => a.type == ActivityType.lesson).fold<int>(
      0, (sum, a) => sum + (a.duration ?? 0),
    );

    final screenWidth = MediaQuery.of(context).size.width;
    
    // Mobile & Tablet: horizontal scroll
    if (screenWidth < 900) {
      return SizedBox(
        height: 140,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          children: [
            SizedBox(
              width: 280,
              child: _StatCard(
                icon: Icons.school_rounded,
                label: 'Cours complétés',
                value: '$totalLessons',
                color: _primary,
              ),
            ),
            const SizedBox(width: 16),
            SizedBox(
              width: 280,
              child: _StatCard(
                icon: Icons.quiz_rounded,
                label: 'Quiz réussis',
                value: '$passedQuizzes/$totalQuizzes',
                color: const Color(0xFF00C853),
              ),
            ),
            const SizedBox(width: 16),
            SizedBox(
              width: 280,
              child: _StatCard(
                icon: Icons.access_time_rounded,
                label: 'Temps d\'étude',
                value: '${totalDuration}min',
                color: const Color(0xFF2196F3),
              ),
            ),
          ],
        ),
      );
    }

    // Desktop: 3 columns fixed
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.school_rounded,
            label: 'Cours complétés',
            value: '$totalLessons',
            color: _primary,
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: _StatCard(
            icon: Icons.quiz_rounded,
            label: 'Quiz réussis',
            value: '$passedQuizzes/$totalQuizzes',
            color: const Color(0xFF00C853),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: _StatCard(
            icon: Icons.access_time_rounded,
            label: 'Temps d\'étude',
            value: '${totalDuration}min',
            color: const Color(0xFF2196F3),
          ),
        ),
      ],
    );
  }

  Widget _buildActivityTimeline(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Activités récentes',
            style: GoogleFonts.outfit(fontSize: isMobile ? 20 : 24, fontWeight: FontWeight.bold, color: _textDark)),
        const SizedBox(height: 24),
        ...List.generate(_activities.length, (index) {
          final activity = _activities[index];
          return _ActivityTile(activity: activity, showLine: index < _activities.length - 1, isMobile: isMobile);
        }),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
        border: Border.all(color: color.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(isMobile ? 10 : 12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: isMobile ? 20 : 24),
          ),
          const SizedBox(height: 12),
          Text(value, style: GoogleFonts.outfit(fontSize: isMobile ? 22 : 28, fontWeight: FontWeight.bold, color: _textDark)),
          const SizedBox(height: 4),
          Text(label, style: GoogleFonts.inter(fontSize: isMobile ? 12 : 14, color: _textLight)),
        ],
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  final LearningActivity activity;
  final bool showLine;
  final bool isMobile;

  const _ActivityTile({required this.activity, required this.showLine, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline
          Column(
            children: [
              Container(
                width: isMobile ? 36 : 40,
                height: isMobile ? 36 : 40,
                decoration: BoxDecoration(
                  color: activity.type == ActivityType.lesson ? _primary : const Color(0xFF00C853),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  activity.type == ActivityType.lesson ? Icons.play_arrow_rounded : Icons.quiz_rounded,
                  color: Colors.white,
                  size: isMobile ? 16 : 20,
                ),
              ),
              if (showLine)
                Container(
                  width: 2,
                  height: 50,
                  color: Colors.grey.withOpacity(0.2),
                ),
            ],
          ),
          const SizedBox(width: 12),
          // Content
          Expanded(
            child: Container(
              padding: EdgeInsets.all(isMobile ? 14 : 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(isMobile ? 14 : 16),
                border: Border.all(color: Colors.grey.withOpacity(0.1)),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        activity.type == ActivityType.lesson ? 'Cours' : 'Quiz',
                        style: GoogleFonts.inter(
                          fontSize: isMobile ? 11 : 12,
                          fontWeight: FontWeight.w600,
                          color: activity.type == ActivityType.lesson ? _primary : const Color(0xFF00C853),
                        ),
                      ),
                      Text(
                        _formatDate(activity.date),
                        style: GoogleFonts.inter(fontSize: isMobile ? 11 : 12, color: _textLight),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    activity.title,
                    style: GoogleFonts.outfit(fontSize: isMobile ? 14 : 16, fontWeight: FontWeight.w600, color: _textDark),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    activity.moduleTitle,
                    style: GoogleFonts.inter(fontSize: isMobile ? 12 : 14, color: _textLight),
                  ),
                  if (activity.type == ActivityType.quiz) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(
                          activity.passed == true ? Icons.check_circle_rounded : Icons.cancel_rounded,
                          color: activity.passed == true ? const Color(0xFF00C853) : const Color(0xFFFF5252),
                          size: 14,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${activity.score}/${activity.totalQuestions} bonnes réponses',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: activity.passed == true ? const Color(0xFF00C853) : const Color(0xFFFF5252),
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (activity.type == ActivityType.lesson && activity.duration != null) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.access_time_rounded, color: _textLight, size: 14),
                        const SizedBox(width: 6),
                        Text(
                          '${activity.duration} minutes',
                          style: GoogleFonts.inter(fontSize: 12, color: _textLight),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inHours < 24) {
      if (difference.inHours < 1) {
        return 'Il y a ${difference.inMinutes} min';
      }
      return 'Il y a ${difference.inHours} h';
    } else if (difference.inDays == 1) {
      return 'Hier';
    } else if (difference.inDays < 7) {
      return 'Il y a ${difference.inDays} jours';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

enum ActivityType { lesson, quiz }

class LearningActivity {
  final ActivityType type;
  final String title;
  final String moduleTitle;
  final DateTime date;
  final int? duration;
  final bool? completed;
  final int? score;
  final int? totalQuestions;
  final bool? passed;

  LearningActivity({
    required this.type,
    required this.title,
    required this.moduleTitle,
    required this.date,
    this.duration,
    this.completed,
    this.score,
    this.totalQuestions,
    this.passed,
  });
}
