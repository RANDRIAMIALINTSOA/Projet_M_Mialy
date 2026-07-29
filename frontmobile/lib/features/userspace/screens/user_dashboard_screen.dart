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
    final isMobile = context.isMobile;

    return SingleChildScrollView(
      padding: context.pagePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          SizedBox(height: context.sectionSpacing),
          _buildQuickActions(context),
          SizedBox(height: context.sectionSpacing),
          if (isMobile)
            _buildMobileLayout(context)
          else if (context.isTablet)
            _buildTabletLayout(context)
          else
            _buildDesktopLayout(context),
        ],
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        _buildNotificationCard(context),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildTasksCard(context)),
            const SizedBox(width: 12),
            Expanded(child: _buildAssignmentCard(context)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildCalendarCard(context)),
            const SizedBox(width: 12),
            Expanded(child: _buildPremiumCard(context)),
          ],
        ),
      ],
    );
  }

  Widget _buildTabletLayout(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildNotificationCard(context)),
            const SizedBox(width: 16),
            Expanded(child: _buildAssignmentCard(context)),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildTasksCard(context)),
            const SizedBox(width: 16),
            Expanded(child: _buildCalendarCard(context)),
          ],
        ),
        const SizedBox(height: 16),
        _buildPremiumCard(context),
      ],
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return ResponsiveColumns(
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
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Salut, Futur Expert',
            style: GoogleFonts.outfit(
                fontSize: context.titleFontSize,
                fontWeight: FontWeight.bold,
                color: _textDark)),
        const SizedBox(height: 8),
        Text(
            'Bienvenue dans votre espace d\'apprentissage.\nContinuez vos modules pour atteindre l\'Espace Validé.',
            style: GoogleFonts.inter(
                fontSize: context.subtitleFontSize,
                color: _textLight,
                height: 1.6)),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      _buildQuickAction(
        context,
        icon: Icons.add_rounded,
        title: 'Nouvelle note',
        subtitle: 'Ajouter un rappel',
        isPrimary: true,
      ),
      _buildQuickAction(
        context,
        icon: Icons.psychology_rounded,
        title: 'Cyber-fraude',
        subtitle: 'Module actuel',
      ),
      _buildQuickAction(
        context,
        icon: Icons.menu_book_rounded,
        title: 'Fake News',
        subtitle: 'Dernière leçon',
      ),
      _buildQuickAction(
        context,
        icon: Icons.balance_rounded,
        title: 'Politiques',
        subtitle: 'Règles & charte',
      ),
    ];

    if (context.isDesktop) {
      return Row(
        children: actions
            .map((action) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: action,
                  ),
                ))
            .toList(),
      );
    }

    return ResponsiveSlideRow(
      cardWidthMobile: 160,
      cardWidthTablet: 200,
      spacing: 12,
      children: actions,
    );
  }

  Widget _buildQuickAction(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    bool isPrimary = false,
  }) {
    final isMobile = context.isMobile;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(context.cardRadius),
        child: Ink(
          padding: EdgeInsets.all(isMobile ? 12 : 16),
          decoration: BoxDecoration(
            gradient: isPrimary
                ? const LinearGradient(
                    colors: [_primary, _primaryLight],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
            color: isPrimary ? null : Colors.white,
            borderRadius: BorderRadius.circular(context.cardRadius),
            border: isPrimary ? null : Border.all(color: Colors.grey.withOpacity(0.12)),
            boxShadow: [
              BoxShadow(
                color: (isPrimary ? _primary : Colors.black).withOpacity(isPrimary ? 0.18 : 0.04),
                blurRadius: isPrimary ? 12 : 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(isMobile ? 8 : 10),
                decoration: BoxDecoration(
                  color: isPrimary ? Colors.white.withOpacity(0.2) : _primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: isPrimary ? Colors.white : _primary,
                  size: isMobile ? 18 : 22,
                ),
              ),
              SizedBox(width: isMobile ? 10 : 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontSize: isMobile ? 13 : 14,
                        fontWeight: FontWeight.bold,
                        color: isPrimary ? Colors.white : _textDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        fontSize: isMobile ? 10 : 11,
                        color: isPrimary ? Colors.white70 : _textLight,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationCard(BuildContext context) {
    return _DashboardCard(
      padding: context.cardPadding,
      radius: context.cardRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardHeader(context, 'Notifications', action: 'Clear'),
          SizedBox(height: context.isMobile ? 12 : 16),
          _buildNotifItem('Nouveau Badge', 'Apprenti Vigilant obtenu', 'Aujourd\'hui', '10:10', true),
          const SizedBox(height: 10),
          _buildNotifItem('Rappel Module', 'Finir la leçon 3', 'Hier', '20:30', false),
        ],
      ),
    );
  }

  Widget _buildNotifItem(String title, String desc, String date, String time, bool isNew) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isNew ? _bgColor : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.08)),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: isNew ? _primary : Colors.transparent,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold, color: _textDark)),
                Text(desc, maxLines: 1, overflow: TextOverflow.ellipsis, style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
                const SizedBox(height: 4),
                Text('$date · $time', style: GoogleFonts.inter(fontSize: 10, color: _textLight)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAssignmentCard(BuildContext context) {
    return _DashboardCard(
      padding: context.cardPadding,
      radius: context.cardRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardHeader(context, 'Assignement', action: 'Edit'),
          SizedBox(height: context.isMobile ? 12 : 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: Colors.teal.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Text('Sécurité', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.teal)),
          ),
          const SizedBox(height: 8),
          Text(
            'Politiques de confidentialité',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.outfit(fontSize: context.isMobile ? 14 : 16, fontWeight: FontWeight.bold, color: _textDark),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(value: 0.65, backgroundColor: Colors.grey[200], color: _primary, minHeight: 4),
          ),
          const SizedBox(height: 6),
          Text('65% complété', style: GoogleFonts.inter(fontSize: 10, color: _textLight)),
        ],
      ),
    );
  }

  Widget _buildCalendarCard(BuildContext context) {
    final isMobile = context.isMobile;
    return _DashboardCard(
      padding: context.cardPadding,
      radius: context.cardRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardHeader(context, 'Octobre 2026'),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ['L', 'M', 'M', 'J', 'V', 'S', 'D']
                .map((d) => Text(d, style: GoogleFonts.inter(fontSize: 10, color: _textLight)))
                .toList(),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final day in ['9', '10', '11'])
                Text(day, style: GoogleFonts.inter(fontSize: isMobile ? 12 : 13, fontWeight: FontWeight.w600, color: _textDark)),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
                child: Text('12', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
              for (final day in ['13', '14', '15'])
                Text(day, style: GoogleFonts.inter(fontSize: isMobile ? 12 : 13, fontWeight: FontWeight.w600, color: _textDark)),
            ],
          ),
          const SizedBox(height: 12),
          _miniEvent(Icons.video_camera_front_rounded, 'Session Révision', Colors.blue),
          const SizedBox(height: 8),
          _miniEvent(Icons.quiz_rounded, 'Quiz Final', Colors.teal),
        ],
      ),
    );
  }

  Widget _miniEvent(IconData icon, String title, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, color: color, size: 14),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: _textDark)),
        ),
      ],
    );
  }

  Widget _buildTasksCard(BuildContext context) {
    return _DashboardCard(
      padding: context.cardPadding,
      radius: context.cardRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardHeader(context, 'Today tasks'),
          SizedBox(height: context.isMobile ? 12 : 16),
          _buildTaskItem(context, 'Phishing', '10:10', 0.9),
          const SizedBox(height: 10),
          _buildTaskItem(context, 'Mots de passe', '11:20', 0.6),
          const SizedBox(height: 10),
          _buildTaskItem(context, 'Évaluation', '14:00', 0.0),
        ],
      ),
    );
  }

  Widget _buildTaskItem(BuildContext context, String title, String time, double progress) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(title, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: _textDark))),
            Text('${(progress * 100).toInt()}%', style: GoogleFonts.inter(fontSize: 10, color: _textLight)),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: LinearProgressIndicator(value: progress, backgroundColor: Colors.grey[200], color: Colors.blue, minHeight: 3),
        ),
        Text('Auj, $time', style: GoogleFonts.inter(fontSize: 10, color: _textLight)),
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
        boxShadow: [
          BoxShadow(color: _primary.withOpacity(0.25), blurRadius: 16, offset: const Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.verified_rounded, color: Colors.white, size: 28),
          const SizedBox(height: 10),
          Text('Espace Validé', style: GoogleFonts.outfit(fontSize: isMobile ? 16 : 20, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 4),
          Text('Débloquez toutes les fonctionnalités', style: GoogleFonts.inter(fontSize: isMobile ? 11 : 13, color: Colors.white70)),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
            child: Text('Obtenir', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _cardHeader(BuildContext context, String title, {String? action}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: GoogleFonts.outfit(fontSize: context.isMobile ? 14 : 16, fontWeight: FontWeight.bold, color: _textDark)),
        if (action != null)
          Text(action, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: _textLight)),
      ],
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final double radius;

  const _DashboardCard({
    required this.child,
    required this.padding,
    required this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: child,
    );
  }
}
