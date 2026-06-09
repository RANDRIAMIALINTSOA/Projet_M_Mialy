import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import 'creation/creation_screen.dart';
import 'historique/user_history_screen.dart';
import 'coffre/user_vault_screen.dart';
import 'coffre/vault_pin_screen.dart';

class UserDashboardScreen extends StatelessWidget {
  const UserDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Subtle professional background
          Positioned(
            top: -150,
            right: -150,
            child: _SmallBlob(color: AppColors.accentPurple.withOpacity(0.05)),
          ),
          
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Professional Header ---
                  _buildHeader(context),

                  const SizedBox(height: 25),

                  // --- Quick Stats Overview ---
                  _buildStatsRow(),

                  const SizedBox(height: 35),

                  // --- Main Action Section ---
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Actions Rapides",
                          style: GoogleFonts.outfit(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _ActionCard(
                          title: "Nouvelle Analyse",
                          subtitle: "Protégez votre contenu avant publication",
                          icon: Icons.add_moderator_rounded,
                          color: AppColors.accentPurple,
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (_) => const CreationScreen()));
                          },
                        ),
                        const SizedBox(height: 15),
                        _ActionCard(
                          title: "Coffre-Fort",
                          subtitle: "Gérez vos preuves cryptées",
                          icon: Icons.security_rounded,
                          color: Colors.indigo,
                          onTap: () {
                            _navigateToVault(context);
                          },
                        ),
                        const SizedBox(height: 15),
                        _ActionCard(
                          title: "Rapports d'Analyse",
                          subtitle: "Consultez l'historique complet",
                          icon: Icons.insights_rounded,
                          color: AppColors.blobBlue,
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (_) => const UserHistoryScreen()));
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // --- Recent Activity Section ---
                  _buildRecentActivity(),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(25, 20, 25, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.verified_user_rounded, color: Colors.green, size: 18),
                  const SizedBox(width: 6),
                  Text(
                    "ESPACE SÉCURISÉ",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                "Tableau de Bord",
                style: GoogleFonts.outfit(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
          IconButton(
            onPressed: () {},
            icon: Stack(
              children: [
                const Icon(Icons.notifications_none_rounded, color: AppColors.textDark, size: 28),
                Positioned(
                  right: 4,
                  top: 4,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(color: Colors.redAccent, shape: BoxShape.circle),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 25),
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          _StatCard(label: "Analyses", value: "128", icon: Icons.analytics_outlined),
          const SizedBox(width: 15),
          _StatCard(label: "Preuves", value: "14", icon: Icons.folder_special_outlined),
          const SizedBox(width: 15),
          _StatCard(label: "Score", value: "98/100", icon: Icons.speed_rounded),
        ],
      ),
    );
  }

  Widget _buildRecentActivity() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Activité Récente",
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 20),
          _ActivityItem(
            title: "Publication analysée",
            subtitle: "Conforme • Facebook",
            time: "Il y a 2h",
            icon: Icons.check_circle_outline_rounded,
            iconColor: Colors.green,
          ),
          _ActivityItem(
            title: "Preuve ajoutée",
            subtitle: "Capture d'écran • Coffre",
            time: "Hier",
            icon: Icons.add_moderator_rounded,
            iconColor: AppColors.accentPurple,
          ),
          _ActivityItem(
            title: "Alerte de sécurité",
            subtitle: "Contenu bloqué • Instagram",
            time: "2 jours",
            icon: Icons.warning_amber_rounded,
            iconColor: Colors.orange,
          ),
        ],
      ),
    );
  }

  void _navigateToVault(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => VaultPinScreen(
          onSuccess: () {
            Navigator.pop(context);
            Navigator.push(context, MaterialPageRoute(builder: (_) => const UserVaultScreen()));
          },
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatCard({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.accentPurple, size: 24),
          const SizedBox(height: 15),
          Text(value, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark)),
          Text(label, style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight)),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: color.withOpacity(0.1)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(15)),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                  Text(subtitle, style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight)),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: color, size: 20),
          ],
        ),
      ),
    );
  }
}

class _ActivityItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;
  final IconData icon;
  final Color iconColor;

  const _ActivityItem({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: iconColor.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)),
                Text(subtitle, style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight)),
              ],
            ),
          ),
          Text(time, style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight.withOpacity(0.7))),
        ],
      ),
    );
  }
}

class _SmallBlob extends StatelessWidget {
  final Color color;
  const _SmallBlob({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      height: 300,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

