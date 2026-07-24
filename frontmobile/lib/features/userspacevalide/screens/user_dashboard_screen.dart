import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import 'creation/creation_screen.dart';
import 'historique/user_history_screen.dart';
import 'coffre/user_vault_screen.dart';
import 'coffre/vault_pin_screen.dart';

const _primary = AppColors.sidebarTop;
const _primaryLight = AppColors.sidebarBottom;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;

const _cardColor = AppColors.cardBackground;

class UserDashboardScreen extends StatelessWidget {
  const UserDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header section
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Salut, Utilisateur Validé',
                      style: GoogleFonts.outfit(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Bienvenue dans votre espace sécurisé.\nCréez, analysez et protégez votre contenu en toute confiance.',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        color: _textLight,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              // Header cards
              Expanded(
                flex: 3,
                child: Row(
                  children: [
                    Expanded(child: _buildHeaderCard(Icons.add_moderator_rounded, 'Nouvelle Analyse', true)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildHeaderCard(Icons.security_rounded, 'Coffre-Fort', false)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildHeaderCard(Icons.history_rounded, 'Historique', false)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildHeaderCard(Icons.notifications_rounded, 'Notifications', false)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          
          // Main content grid
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column (Quick Actions & Stats)
              Expanded(
                flex: 4,
                child: Column(
                  children: [
                    _buildQuickActionsCard(),
                    const SizedBox(height: 20),
                    _buildStatsCard(),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              
              // Middle Column (Recent Activity)
              Expanded(
                flex: 4,
                child: _buildRecentActivityCard(),
              ),
              const SizedBox(width: 20),
              
              // Right Column (AI Assistant)
              Expanded(
                flex: 3,
                child: _buildAIAssistantCard(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderCard(IconData icon, String label, bool isPrimary) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isPrimary ? _primary : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: isPrimary ? Colors.white : _primary, size: 24),
          const SizedBox(height: 8),
          Text(label, style: GoogleFonts.inter(fontSize: 12, color: isPrimary ? Colors.white : _textDark, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildQuickActionsCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Actions Rapides', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
          const SizedBox(height: 20),
          _QuickActionRow(
            icon: Icons.add_moderator_rounded,
            label: 'Nouvelle Analyse',
            color: _primary,
            onTap: () {},
          ),
          const SizedBox(height: 12),
          _QuickActionRow(
            icon: Icons.security_rounded,
            label: 'Coffre-Fort',
            color: Colors.blue,
            onTap: () {},
          ),
          const SizedBox(height: 12),
          _QuickActionRow(
            icon: Icons.history_rounded,
            label: 'Historique',
            color: Colors.teal,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Statistiques', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _StatItem(label: 'Analyses', value: '128', color: _primary)),
              const SizedBox(width: 12),
              Expanded(child: _StatItem(label: 'Preuves', value: '14', color: Colors.blue)),
              const SizedBox(width: 12),
              Expanded(child: _StatItem(label: 'Score', value: '98%', color: Colors.green)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivityCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Activité Récente', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
          const SizedBox(height: 20),
          _ActivityRow(
            icon: Icons.check_circle_rounded,
            title: 'Publication analysée',
            subtitle: 'Conforme • Facebook',
            time: 'Il y a 2h',
            color: Colors.green,
          ),
          const SizedBox(height: 16),
          _ActivityRow(
            icon: Icons.add_moderator_rounded,
            title: 'Preuve ajoutée',
            subtitle: 'Capture d\'écran • Coffre',
            time: 'Hier',
            color: _primary,
          ),
          const SizedBox(height: 16),
          _ActivityRow(
            icon: Icons.warning_amber_rounded,
            title: 'Alerte de sécurité',
            subtitle: 'Contenu bloqué • Instagram',
            time: '2 jours',
            color: Colors.teal,
          ),
        ],
      ),
    );
  }

  Widget _buildAIAssistantCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _primary.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.smart_toy_rounded, color: _primary, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text('Assistant IA', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'L\'Assistant IA analyse vos contenus pour détecter d\'éventuels risques et vous propose des suggestions de protection en temps réel. Découvrez cette fonctionnalité pour une sécurité optimale.',
            style: GoogleFonts.inter(fontSize: 13, color: _textLight, height: 1.5),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.withOpacity(0.1)),
            ),
            child: Row(
              children: [
                Icon(Icons.shield_rounded, color: Colors.green, size: 18),
                const SizedBox(width: 8),
                Expanded(child: Text('Analyse sécurisée', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: _textDark))),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                context.go('/userspacevalide/analyse-ia');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _primary,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: Text('Essayer l\'Analyse IA', style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionRow({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, color: _cardColor, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(label, style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: _textDark))),
            Icon(Icons.chevron_right_rounded, color: color, size: 20),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatItem({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 4),
          Text(label, style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
        ],
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String time;
  final Color color;

  const _ActivityRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: _textDark, fontSize: 14)),
              Text(subtitle, style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
            ],
          ),
        ),
        Text(time, style: GoogleFonts.inter(fontSize: 12, color: _textLight.withOpacity(0.7))),
      ],
    );
  }
}

