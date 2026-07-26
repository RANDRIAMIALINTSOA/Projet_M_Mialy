import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive.dart';

const _primary = AppColors.sidebarTop;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;
const _cardColor = AppColors.cardBackground;

class ValidNotificationScreen extends StatelessWidget {
  const ValidNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5FF),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: context.pagePadding,
              child: isMobile
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          "Notifications",
                          style: GoogleFonts.outfit(
                            fontSize: context.titleFontSize,
                            fontWeight: FontWeight.bold,
                            color: _textDark,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildMarkAllReadButton(isMobile),
                      ],
                    )
                  : Row(
                      children: [
                        Text(
                          "Notifications",
                          style: GoogleFonts.outfit(
                            fontSize: context.titleFontSize,
                            fontWeight: FontWeight.bold,
                            color: _textDark,
                          ),
                        ),
                        const Spacer(),
                        _buildMarkAllReadButton(isMobile),
                      ],
                    ),
            ),
            Expanded(
              child: ListView(
                padding: context.pagePaddingHorizontal,
                physics: const BouncingScrollPhysics(),
                children: [
                  _buildDateHeader("Aujourd'hui"),
                  const _NotificationItem(
                    title: "Analyse Terminée",
                    message: "Votre publication sur Facebook est conforme aux règles.",
                    time: "Il y a 10 min",
                    icon: Icons.check_circle_rounded,
                    iconColor: Colors.green,
                  ),
                  const _NotificationItem(
                    title: "Alerte de Sécurité",
                    message: "Une tentative de connexion inhabituelle a été détectée.",
                    time: "Il y a 2h",
                    icon: Icons.warning_rounded,
                    iconColor: Colors.teal,
                  ),
                  _buildDateHeader("Hier"),
                  const _NotificationItem(
                    title: "Mise à jour Logicielle",
                    message: "La version 2.4.0 de SocialWise est maintenant disponible.",
                    time: "Hier, 14:30",
                    icon: Icons.system_update_rounded,
                    iconColor: _primary,
                  ),
                  const _NotificationItem(
                    title: "Nouveau Badge",
                    message: "Félicitations ! Vous avez atteint le niveau 'Apprenti Vigilant'.",
                    time: "Hier, 09:15",
                    icon: Icons.stars_rounded,
                    iconColor: Colors.cyan,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMarkAllReadButton(bool isMobile) {
    return Align(
      alignment: isMobile ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 16, vertical: 8),
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.withOpacity(0.2)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.mark_email_read_rounded, color: _primary, size: isMobile ? 18 : 20),
            const SizedBox(width: 8),
            Text(
              isMobile ? "Tout lu" : "Tout marquer lu",
              style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: _textDark, fontSize: isMobile ? 13 : 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateHeader(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 16),
      child: Text(
        text,
        style: GoogleFonts.outfit(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: _textLight,
        ),
      ),
    );
  }
}

class _NotificationItem extends StatelessWidget {
  final String title;
  final String message;
  final String time;
  final IconData icon;
  final Color iconColor;

  const _NotificationItem({
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(context.cardRadius),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(isMobile ? 10 : 12),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: isMobile ? 20 : 24),
          ),
          SizedBox(width: isMobile ? 12 : 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: GoogleFonts.outfit(
                          fontSize: isMobile ? 14 : 16,
                          fontWeight: FontWeight.bold,
                          color: _textDark,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      time,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: _textLight,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  style: GoogleFonts.inter(
                    fontSize: isMobile ? 13 : 14,
                    color: _textLight,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
