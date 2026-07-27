import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/utils/responsive.dart';
import 'package:go_router/go_router.dart';

const _primary = AppColors.sidebarTop;
const _primaryLight = AppColors.sidebarBottom;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;
const _bgColor = AppColors.scaffoldBackground;

class ValidatedProfileScreen extends StatefulWidget {
  const ValidatedProfileScreen({super.key});

  @override
  State<ValidatedProfileScreen> createState() => _ValidatedProfileScreenState();
}

class _ValidatedProfileScreenState extends State<ValidatedProfileScreen> {
  bool _notificationsEnabled = true;
  bool _emailUpdates = true;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    final isTablet = screenWidth < 900;
    
    return SingleChildScrollView(
      padding: EdgeInsets.only(left: isMobile ? 20 : 32, right: isMobile ? 20 : 32, top: isMobile ? 20 : 32, bottom: isMobile ? 20 : 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context, isMobile),
          SizedBox(height: isMobile ? 24 : 40),
          _buildProfileCard(context, isMobile, isTablet),
          SizedBox(height: isMobile ? 24 : 40),
          _buildSettingsSection(context, isMobile),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Mon Profil',
            style: GoogleFonts.outfit(fontSize: isMobile ? 24 : 32, fontWeight: FontWeight.bold, color: _textDark)),
        const SizedBox(height: 10),
        Text('Gérez vos informations personnelles et vos préférences.',
            style: GoogleFonts.inter(fontSize: isMobile ? 14 : 16, color: _textLight, height: 1.6)),
      ],
    );
  }

  Widget _buildProfileCard(BuildContext context, bool isMobile, bool isTablet) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
        border: Border.all(color: _primary.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(color: _primary.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 8)),
        ],
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [_primary, _primaryLight]),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Center(child: Icon(Icons.verified_rounded, color: Colors.white, size: 40)),
                  ),
                ),
                const SizedBox(height: 16),
                Text('Utilisateur Validé', textAlign: TextAlign.center, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: _textDark)),
                const SizedBox(height: 6),
                Text('uservalide@gmail.com', textAlign: TextAlign.center, style: GoogleFonts.inter(fontSize: 13, color: _textLight)),
                const SizedBox(height: 10),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _Badge(label: 'Compte Validé', color: const Color(0xFF4CAF50)),
                    _Badge(label: 'Expert', color: _primary),
                  ],
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.edit_rounded, size: 16),
                  label: Text('Modifier', style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 13)),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    side: BorderSide(color: _primary.withOpacity(0.3)),
                  ),
                ),
              ],
            )
          : Row(
        children: [
          // Avatar
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [_primary, _primaryLight]),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Icon(Icons.verified_rounded, color: Colors.white, size: 40),
            ),
          ),
          const SizedBox(width: 20),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Utilisateur Validé',
                    style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: _textDark)),
                const SizedBox(height: 6),
                Text('uservalide@gmail.com',
                    style: GoogleFonts.inter(fontSize: 13, color: _textLight)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _Badge(label: 'Compte Validé', color: const Color(0xFF4CAF50)),
                    _Badge(label: 'Expert', color: _primary),
                  ],
                ),
              ],
            ),
          ),
          // Edit button
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.edit_rounded, size: 16),
            label: Text('Modifier', style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 13)),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              side: BorderSide(color: _primary.withOpacity(0.3)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Paramètres',
            style: GoogleFonts.outfit(fontSize: isMobile ? 18 : 24, fontWeight: FontWeight.bold, color: _textDark)),
        const SizedBox(height: 16),
        _buildSettingsCard(isMobile),
      ],
    );
  }

  Widget _buildSettingsCard(bool isMobile) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          _SettingTile(
            icon: Icons.notifications_rounded,
            title: 'Notifications',
            subtitle: 'Recevoir des alertes pour vos progrès',
            trailing: Switch(
              value: _notificationsEnabled,
              onChanged: (value) => setState(() => _notificationsEnabled = value),
              activeColor: _primary,
            ),
            isMobile: isMobile,
          ),
          _Divider(),
          _SettingTile(
            icon: Icons.email_rounded,
            title: 'Mises à jour par email',
            subtitle: 'Nouveaux modules et fonctionnalités',
            trailing: Switch(
              value: _emailUpdates,
              onChanged: (value) => setState(() => _emailUpdates = value),
              activeColor: _primary,
            ),
            isMobile: isMobile,
          ),
          _Divider(),
          _SettingTile(
            icon: Icons.dark_mode_rounded,
            title: 'Mode sombre',
            subtitle: 'Activer le thème sombre',
            trailing: Switch(
              value: _darkMode,
              onChanged: (value) => setState(() => _darkMode = value),
              activeColor: _primary,
            ),
            isMobile: isMobile,
          ),
          _Divider(),
          _SettingTile(
            icon: Icons.language_rounded,
            title: 'Langue',
            subtitle: 'Français',
            trailing: const Icon(Icons.chevron_right_rounded, color: _textLight),
            onTap: () {},
            isMobile: isMobile,
          ),
          _Divider(),
          _SettingTile(
            icon: Icons.security_rounded,
            title: 'Sécurité',
            subtitle: 'Mot de passe et authentification',
            trailing: const Icon(Icons.chevron_right_rounded, color: _textLight),
            onTap: () {},
            isMobile: isMobile,
          ),
          _Divider(),
          _SettingTile(
            icon: Icons.help_rounded,
            title: 'Aide et support',
            subtitle: 'FAQ et contact',
            trailing: const Icon(Icons.chevron_right_rounded, color: _textLight),
            onTap: () {},
            isMobile: isMobile,
          ),
          _Divider(),
          _LogoutTile(isMobile: isMobile),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;

  const _Badge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: color),
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool isMobile;

  const _SettingTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24, vertical: isMobile ? 14 : 20),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(isMobile ? 10 : 12),
              decoration: BoxDecoration(
                color: _primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: _primary, size: isMobile ? 20 : 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.outfit(fontSize: isMobile ? 14 : 15, fontWeight: FontWeight.w600, color: _textDark)),
                  const SizedBox(height: 3),
                  Text(subtitle, style: GoogleFonts.inter(fontSize: isMobile ? 12 : 13, color: _textLight)),
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Divider(color: Colors.grey.withOpacity(0.1), height: 1),
    );
  }
}

class _LogoutTile extends StatelessWidget {
  final bool isMobile;

  const _LogoutTile({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.go('/login');
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24, vertical: isMobile ? 14 : 20),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(isMobile ? 10 : 12),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.logout_rounded, color: Colors.red, size: isMobile ? 20 : 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Déconnexion', style: GoogleFonts.outfit(fontSize: isMobile ? 14 : 15, fontWeight: FontWeight.w600, color: Colors.red)),
                  const SizedBox(height: 3),
                  Text('Se déconnecter de votre compte', style: GoogleFonts.inter(fontSize: isMobile ? 12 : 13, color: _textLight)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: _textLight),
          ],
        ),
      ),
    );
  }
}
