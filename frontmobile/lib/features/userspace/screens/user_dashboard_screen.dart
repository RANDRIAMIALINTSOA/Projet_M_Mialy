import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';

const _primary = AppColors.sidebarTop;
const _primaryLight = AppColors.sidebarBottom;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;
const _bgColor = AppColors.scaffoldBackground;

class UserDashboardScreen extends StatelessWidget {
  const UserDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: context.pagePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsivePageHeader(
            title: 'Salut, Futur Expert',
            subtitle:
                'Bienvenue dans votre espace d\'apprentissage.\nContinuez vos modules pour atteindre l\'Espace Validé.',
            actions: [
              _buildHeaderCard(context, Icons.add_rounded, 'Nouvelle note', true),
              _buildHeaderCard(context, Icons.psychology_rounded, 'Module actuel:\nCyber-fraude', false),
              _buildHeaderCard(context, Icons.menu_book_rounded, 'Dernière leçon:\nFake News', false),
              _buildHeaderCard(context, Icons.balance_rounded, 'Règles et\nPolitiques', false),
            ],
          ),
          SizedBox(height: context.isMobile ? 24 : 40),
          ResponsiveColumns(
            columns: [
              Column(
                children: [
                  _buildNotificationCard(context),
                  const SizedBox(height: 20),
                  _buildTasksCard(context),
                ],
              ),
              Column(
                children: [
                  _buildAssignmentCard(context),
                  const SizedBox(height: 20),
                  _buildPremiumCard(context),
                ],
              ),
              _buildCalendarCard(context),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderCard(BuildContext context, IconData icon, String text, bool isAction) {
    final isMobile = context.isMobile;
    return Container(
      height: isMobile ? 100 : 120,
      padding: EdgeInsets.all(isMobile ? 12 : 16),
      decoration: BoxDecoration(
        color: isAction ? Colors.grey[200] : Colors.white,
        borderRadius: BorderRadius.circular(context.cardRadius),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Center(
        child: isAction
            ? Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(color: _primary, shape: BoxShape.circle),
                child: Icon(icon, color: Colors.white, size: 18),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: _primary, size: isMobile ? 24 : 32),
                  const SizedBox(height: 8),
                  Text(text, textAlign: TextAlign.center, style: GoogleFonts.inter(fontSize: isMobile ? 11 : 12, color: _textDark, fontWeight: FontWeight.w600)),
                ],
              ),
      ),
    );
  }

  Widget _buildNotificationCard(BuildContext context) {
    return Container(
      padding: context.cardPadding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(context.cardRadius),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Notifications', style: GoogleFonts.outfit(fontSize: context.isMobile ? 16 : 18, fontWeight: FontWeight.bold, color: _textDark)),
              Text('Clear', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _textLight)),
            ],
          ),
          SizedBox(height: context.isMobile ? 16 : 20),
          _buildNotifItem('Nouveau Badge', 'Vous avez obtenu "Apprenti Vigilant"', 'Aujourd\'hui', '10:10 AM', true),
          const SizedBox(height: 12),
          _buildNotifItem('Rappel Module', 'N\'oubliez pas de finir la leçon 3', 'Hier', '08:30 PM', false),
        ],
      ),
    );
  }

  Widget _buildNotifItem(String title, String desc, String date, String time, bool isNew) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isNew ? _bgColor : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.bold, color: _textDark)),
                const SizedBox(height: 4),
                Text(desc, style: GoogleFonts.inter(fontSize: 13, color: _textLight)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 12,
                  runSpacing: 4,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.calendar_today_rounded, size: 12, color: _textLight),
                        const SizedBox(width: 4),
                        Text(date, style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.access_time_rounded, size: 12, color: _textLight),
                        const SizedBox(width: 4),
                        Text(time, style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(Icons.more_vert_rounded, color: _textLight, size: 20),
        ],
      ),
    );
  }

  Widget _buildAssignmentCard(BuildContext context) {
    return Container(
      padding: context.cardPadding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(context.cardRadius),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Assignement', style: GoogleFonts.outfit(fontSize: context.isMobile ? 16 : 18, fontWeight: FontWeight.bold, color: _textDark)),
              Row(
                children: [
                  Icon(Icons.edit_rounded, size: context.isMobile ? 14 : 16, color: _textLight),
                  const SizedBox(width: 4),
                  Text('Edit', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _textLight)),
                ],
              ),
            ],
          ),
          SizedBox(height: context.isMobile ? 16 : 20),
          Text('Sécurité', style: GoogleFonts.inter(fontSize: 12, color: _primary, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text('Compléter le module sur les politiques de confidentialité', style: GoogleFonts.outfit(fontSize: context.isMobile ? 15 : 18, fontWeight: FontWeight.bold, color: _textDark)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: Colors.teal.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
            child: Text('En cours', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.teal)),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.add_rounded, color: Colors.blue, size: 16),
                const SizedBox(width: 6),
                Text('Add new assignement', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.blue)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarCard(BuildContext context) {
    final isMobile = context.isMobile;
    return Container(
      padding: context.cardPadding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(context.cardRadius),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Octobre 2026', style: GoogleFonts.outfit(fontSize: isMobile ? 16 : 18, fontWeight: FontWeight.bold, color: _textDark)),
              Row(
                children: [
                  Icon(Icons.chevron_left_rounded, color: _textLight, size: isMobile ? 18 : 20),
                  Icon(Icons.chevron_right_rounded, color: _textLight, size: isMobile ? 18 : 20),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim']
                .map((d) => Flexible(child: Text(d, textAlign: TextAlign.center, style: GoogleFonts.inter(fontSize: isMobile ? 10 : 12, color: _textLight))))
                .toList(),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('9', style: GoogleFonts.inter(fontSize: isMobile ? 13 : 14, fontWeight: FontWeight.w600, color: _textDark)),
              Text('10', style: GoogleFonts.inter(fontSize: isMobile ? 13 : 14, fontWeight: FontWeight.w600, color: _textDark)),
              Text('11', style: GoogleFonts.inter(fontSize: isMobile ? 13 : 14, fontWeight: FontWeight.w600, color: _textDark)),
              Container(
                padding: EdgeInsets.all(isMobile ? 6 : 8),
                decoration: const BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
                child: Text('12', style: GoogleFonts.inter(fontSize: isMobile ? 13 : 14, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
              Text('13', style: GoogleFonts.inter(fontSize: isMobile ? 13 : 14, fontWeight: FontWeight.w600, color: _textDark)),
              Text('14', style: GoogleFonts.inter(fontSize: isMobile ? 13 : 14, fontWeight: FontWeight.w600, color: _textDark)),
              Text('15', style: GoogleFonts.inter(fontSize: isMobile ? 13 : 14, fontWeight: FontWeight.w600, color: _textDark)),
            ],
          ),
          const SizedBox(height: 20),
          _buildEventItem(context, '04:30 - 05:30 PM', 'Session Révision', Icons.video_camera_front_rounded, Colors.blue),
          const SizedBox(height: 16),
          _buildEventItem(context, '11:30 - 12:30 PM', 'Quiz Final', Icons.quiz_rounded, Colors.teal),
        ],
      ),
    );
  }

  Widget _buildEventItem(BuildContext context, String time, String title, IconData icon, Color color) {
    final isMobile = context.isMobile;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(time, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: _textDark)),
        const SizedBox(height: 8),
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(isMobile ? 6 : 8),
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
              child: Icon(icon, color: color, size: isMobile ? 14 : 16),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.inter(fontSize: isMobile ? 13 : 14, fontWeight: FontWeight.w600, color: _textDark)),
                  Text(time, style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
                ],
              ),
            ),
            Icon(Icons.more_vert_rounded, color: _textLight, size: 18),
          ],
        ),
      ],
    );
  }

  Widget _buildTasksCard(BuildContext context) {
    final isMobile = context.isMobile;
    return Container(
      padding: context.cardPadding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(context.cardRadius),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Today tasks', style: GoogleFonts.outfit(fontSize: isMobile ? 16 : 18, fontWeight: FontWeight.bold, color: _textDark)),
              Row(
                children: [
                  Icon(Icons.edit_rounded, size: isMobile ? 14 : 16, color: _textLight),
                  const SizedBox(width: 12),
                  Icon(Icons.share_rounded, size: isMobile ? 14 : 16, color: _textLight),
                ],
              ),
            ],
          ),
          SizedBox(height: isMobile ? 16 : 20),
          _buildTaskItem(context, 'Module: Phishing', '10:10', 0.9),
          const Divider(height: 24),
          _buildTaskItem(context, 'Module: Mots de passe', '11:20', 0.6),
          const Divider(height: 24),
          _buildTaskItem(context, 'Test d\'évaluation', '14:00', 0.0),
        ],
      ),
    );
  }

  Widget _buildTaskItem(BuildContext context, String title, String time, double progress) {
    final isMobile = context.isMobile;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.inter(fontSize: isMobile ? 13 : 14, fontWeight: FontWeight.w600, color: _textDark)),
                  const SizedBox(height: 4),
                  Text('Auj, $time', style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
                ],
              ),
            ),
            Text('${(progress * 100).toInt()}%', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: _textDark)),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.grey[200],
                  color: Colors.blue,
                  minHeight: 4,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(progress > 0.8 ? 'Presque' : (progress == 0 ? 'À faire' : 'En cours'), style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.blue)),
          ],
        ),
      ],
    );
  }

  Widget _buildPremiumCard(BuildContext context) {
    final isMobile = context.isMobile;
    return Container(
      width: double.infinity,
      padding: context.cardPadding,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF1E1E24), Color(0xFF2563EB)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(context.cardRadius),
      ),
      child: Column(
        children: [
          const Icon(Icons.verified_rounded, color: Colors.white, size: 36),
          const SizedBox(height: 12),
          Text('Espace Validé', style: GoogleFonts.outfit(fontSize: isMobile ? 20 : 24, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 6),
          Text('Débloquez toutes les fonctionnalités', style: GoogleFonts.inter(fontSize: isMobile ? 13 : 14, color: Colors.white70)),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(16)),
            child: Text('Obtenir', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
