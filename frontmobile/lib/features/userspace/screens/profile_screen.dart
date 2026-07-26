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

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsEnabled = true;
  bool _emailUpdates = true;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: context.pagePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          SizedBox(height: context.isMobile ? 24 : 40),
          _buildProfileCard(context),
          SizedBox(height: context.isMobile ? 24 : 40),
          _buildSettingsSection(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Mon Profil',
            style: GoogleFonts.outfit(fontSize: context.titleFontSize, fontWeight: FontWeight.bold, color: _textDark)),
        const SizedBox(height: 10),
        Text('Gérez vos informations personnelles et vos préférences.',
            style: GoogleFonts.inter(fontSize: context.subtitleFontSize, color: _textLight, height: 1.6)),
      ],
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    final isMobile = context.isMobile;
    return Container(
      padding: context.cardPadding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(context.cardRadius),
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
                    child: const Center(child: Icon(Icons.person_rounded, color: Colors.white, size: 40)),
                  ),
                ),
                const SizedBox(height: 16),
                Text('Futur Expert', textAlign: TextAlign.center, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: _textDark)),
                const SizedBox(height: 6),
                Text('user@gmail.com', textAlign: TextAlign.center, style: GoogleFonts.inter(fontSize: 13, color: _textLight)),
                const SizedBox(height: 10),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _Badge(label: 'Niveau 2', color: _primary),
                    _Badge(label: 'Membre depuis 2024', color: const Color(0xFF2196F3)),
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
              child: Icon(Icons.person_rounded, color: Colors.white, size: 40),
            ),
          ),
          const SizedBox(width: 20),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Futur Expert',
                    style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: _textDark)),
                const SizedBox(height: 6),
                Text('user@gmail.com',
                    style: GoogleFonts.inter(fontSize: 13, color: _textLight)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _Badge(label: 'Niveau 2', color: _primary),
                    _Badge(label: 'Membre depuis 2024', color: const Color(0xFF2196F3)),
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

  Widget _buildSettingsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Paramètres',
            style: GoogleFonts.outfit(fontSize: context.isMobile ? 18 : 24, fontWeight: FontWeight.bold, color: _textDark)),
        const SizedBox(height: 16),
        _buildSettingsCard(),
      ],
    );
  }

  Widget _buildSettingsCard() {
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
          ),
          _Divider(),
          _SettingTile(
            icon: Icons.language_rounded,
            title: 'Langue',
            subtitle: 'Français',
            trailing: const Icon(Icons.chevron_right_rounded, color: _textLight),
            onTap: () {},
          ),
          _Divider(),
          _SettingTile(
            icon: Icons.security_rounded,
            title: 'Sécurité',
            subtitle: 'Mot de passe et authentification',
            trailing: const Icon(Icons.chevron_right_rounded, color: _textLight),
            onTap: () {},
          ),
          _Divider(),
          _SettingTile(
            icon: Icons.help_rounded,
            title: 'Aide et support',
            subtitle: 'FAQ et contact',
            trailing: const Icon(Icons.chevron_right_rounded, color: _textLight),
            onTap: () {},
          ),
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

  const _SettingTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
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
