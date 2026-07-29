import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';

const _primary = AppColors.sidebarTop;
const _primaryLight = AppColors.sidebarBottom;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;
const _bgColor = AppColors.scaffoldBackground;

class AdminProfileScreen extends StatelessWidget {
  const AdminProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = context.isDesktop;
    
    return SingleChildScrollView(
      padding: context.pagePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          SizedBox(height: context.sectionSpacing),
          _buildQuickActions(context),
          SizedBox(height: context.sectionSpacing),
          
          // Main content grid - 1 colonne empilée sur mobile/tablette, 2 colonnes sur desktop
          if (!isDesktop) ...[  
            _buildProfileCard(context, !isDesktop),
            const SizedBox(height: 16),
            _buildSecurityCard(),
            const SizedBox(height: 16),
            _buildSystemConfigCard(),
            const SizedBox(height: 16),
            _buildAuditLogCard(),
          ] else ...[  
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 4,
                  child: Column(
                    children: [
                      _buildProfileCard(context, false),
                      const SizedBox(height: 20),
                      _buildSecurityCard(),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  flex: 4,
                  child: Column(
                    children: [
                      _buildSystemConfigCard(),
                      const SizedBox(height: 20),
                      _buildAuditLogCard(),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final isMobile = context.isMobile;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Paramètres Administrateur',
          style: GoogleFonts.outfit(fontSize: isMobile ? 24 : 28, fontWeight: FontWeight.bold, color: _textDark),
        ),
        const SizedBox(height: 8),
        Text(
          'Gérez votre compte et les paramètres système.\nDernière connexion: Il y a 2 heures depuis Paris',
          style: GoogleFonts.inter(fontSize: 13, color: _textLight, height: 1.5),
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final double cardWidth = context.isMobile ? 160.0 : 180.0;
    return ResponsiveSlideRow(
      cardWidthMobile: cardWidth,
      cardWidthTablet: cardWidth,
      spacing: 12,
      children: [
        _buildActionCard(Icons.save_rounded, 'Sauvegarder', true),
        _buildActionCard(Icons.refresh_rounded, 'Réinitialiser', false),
        _buildActionCard(Icons.help_outline_rounded, 'Documentation', false),
        InkWell(
          onTap: () => context.go('/login'),
          child: _buildActionCard(Icons.logout_rounded, 'Déconnexion', false, isDanger: true),
        ),
      ],
    );
  }

  Widget _buildActionCard(IconData icon, String text, bool isPrimary, {bool isDanger = false}) {
    final bgColor = isPrimary
        ? _primary
        : (isDanger ? Colors.red.withOpacity(0.08) : Colors.white);
    final fgColor = isPrimary
        ? Colors.white
        : (isDanger ? Colors.red : _textDark);
    final borderColor = isDanger
        ? Colors.red.withOpacity(0.3)
        : Colors.grey.withOpacity(0.15);

    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isPrimary ? Colors.white : (isDanger ? Colors.red : _primary), size: 20),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                text,
                style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: fgColor),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context, bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isMobile ? 16 : 24),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Profil Administrateur', style: GoogleFonts.outfit(fontSize: isMobile ? 16 : 18, fontWeight: FontWeight.bold, color: _textDark)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Text('Vérifié', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.green)),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 16 : 20),
          if (isMobile) ...[
            Center(
              child: Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: _primary, width: 3)),
                    child: CircleAvatar(
                      radius: 35,
                      backgroundColor: _primary,
                      child: const Icon(Icons.admin_panel_settings_rounded, size: 35, color: Colors.white),
                    ),
                  ),
                  Positioned(
                    bottom: 0, right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                      child: const Icon(Icons.verified_rounded, color: Colors.white, size: 18),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text("Administrateur Principal",
                    style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold, color: _textDark),
                    textAlign: TextAlign.center),
                const SizedBox(height: 6),
                Text("admin@socialwise.com",
                    style: GoogleFonts.inter(fontSize: 12, color: _textLight),
                    textAlign: TextAlign.center),
                const SizedBox(height: 6),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8, runSpacing: 8,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: _primary.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                      child: Text("Super Admin", style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: _primary)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                      child: Text("ID: ADM-001", style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.blue)),
                    ),
                  ],
                ),
              ],
            ),
          ] else ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Stack(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: _primary, width: 3)),
                      child: CircleAvatar(
                        radius: 45,
                        backgroundColor: _primary,
                        child: const Icon(Icons.admin_panel_settings_rounded, size: 45, color: Colors.white),
                      ),
                    ),
                    Positioned(
                      bottom: 0, right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                        child: const Icon(Icons.verified_rounded, color: Colors.white, size: 18),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Administrateur Principal",
                          style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
                      const SizedBox(height: 6),
                      Text("admin@socialwise.com",
                          style: GoogleFonts.inter(fontSize: 13, color: _textLight)),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8, runSpacing: 8,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(color: _primary.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                            child: Text("Super Admin", style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: _primary)),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                            child: Text("ID: ADM-001", style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.blue)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
          SizedBox(height: isMobile ? 16 : 24),
          _ProfileField(label: 'Nom complet', value: 'Administrateur SocialWise', icon: Icons.person_rounded),
          const SizedBox(height: 12),
          _ProfileField(label: 'Email', value: 'admin@socialwise.com', icon: Icons.email_rounded),
          const SizedBox(height: 12),
          _ProfileField(label: 'Téléphone', value: '+33 1 23 45 67 89', icon: Icons.phone_rounded),
          const SizedBox(height: 12),
          _ProfileField(label: 'Département', value: 'IT & Sécurité', icon: Icons.business_rounded),
          const SizedBox(height: 16),
          InkWell(
            onTap: () => context.go('/login'),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red.withOpacity(0.2)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.logout_rounded, size: 18, color: Colors.red),
                  const SizedBox(width: 8),
                  Text(
                    'Se déconnecter',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _ProfileField({required String label, required String value, required IconData icon}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: _textLight),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
                Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _textDark)),
              ],
            ),
          ),
          Icon(Icons.edit_rounded, size: 16, color: _primary),
        ],
      ),
    );
  }

  Widget _buildSecurityCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Sécurité du Compte', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
          const SizedBox(height: 20),
          _SecurityItem(label: 'Mot de passe', status: 'Modifié il y a 30 jours', isSecure: true, icon: Icons.lock_rounded),
          const SizedBox(height: 12),
          _SecurityItem(label: 'Authentification 2FA', status: 'Activé', isSecure: true, icon: Icons.security_rounded),
          const SizedBox(height: 12),
          _SecurityItem(label: 'Sessions actives', status: '3 appareils', isSecure: false, icon: Icons.devices_rounded),
          const SizedBox(height: 12),
          _SecurityItem(label: 'Journal d\'activité', status: 'Activé', isSecure: true, icon: Icons.history_rounded),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: Colors.teal, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Recommandation de sécurité', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.bold, color: _textDark)),
                      Text('Activez l\'authentification biométrique pour une sécurité renforcée', style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _SecurityItem({required String label, required String status, required bool isSecure, required IconData icon}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: isSecure ? Colors.green : _textLight),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _textDark)),
                Text(status, style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
              ],
            ),
          ),
          if (isSecure) Icon(Icons.check_circle_rounded, size: 16, color: Colors.green),
        ],
      ),
    );
  }

  Widget _buildSystemConfigCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Configuration Système', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Text('Mode Production', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.blue)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _ConfigToggle(label: 'Maintenance mode', subtitle: 'Désactive l\'accès utilisateur', isOn: false),
          const SizedBox(height: 12),
          _ConfigToggle(label: 'Debug logging', subtitle: 'Active les logs détaillés', isOn: false),
          const SizedBox(height: 12),
          _ConfigToggle(label: 'Email notifications', subtitle: 'Alertes système par email', isOn: true),
          const SizedBox(height: 12),
          _ConfigToggle(label: 'Auto-backup', subtitle: 'Sauvegardes automatiques quotidiennes', isOn: true),
          const SizedBox(height: 12),
          _ConfigToggle(label: 'Rate limiting', subtitle: 'Limite les requêtes API', isOn: true),
        ],
      ),
    );
  }

  Widget _ConfigToggle({required String label, required String subtitle, required bool isOn}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _textDark)),
                Text(subtitle, style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
              ],
            ),
          ),
          Switch(
            value: isOn,
            onChanged: (value) {},
            activeColor: _primary,
          ),
        ],
      ),
    );
  }

  Widget _buildAuditLogCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Journal d\'Audit', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
              Text('Voir tout', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _primary)),
            ],
          ),
          const SizedBox(height: 20),
          _AuditLogItem(action: 'Modification utilisateur', target: 'marc.dupont@email.com', time: 'Il y a 5 min', type: 'update'),
          const SizedBox(height: 12),
          _AuditLogItem(action: 'Publication module', target: 'Cyber-Sécurité v2.4', time: 'Il y a 1h', type: 'create'),
          const SizedBox(height: 12),
          _AuditLogItem(action: 'Suppression compte', target: 'user@spam.com', time: 'Il y a 3h', type: 'delete'),
          const SizedBox(height: 12),
          _AuditLogItem(action: 'Changement configuration', target: 'Rate limiting', time: 'Hier', type: 'config'),
          const SizedBox(height: 12),
          _AuditLogItem(action: 'Connexion admin', target: 'Paris, France', time: 'Hier', type: 'login'),
        ],
      ),
    );
  }

  Widget _AuditLogItem({required String action, required String target, required String time, required String type}) {
    Color color;
    IconData icon;
    
    switch (type) {
      case 'update':
        color = Colors.blue;
        icon = Icons.edit_rounded;
        break;
      case 'create':
        color = Colors.green;
        icon = Icons.add_rounded;
        break;
      case 'delete':
        color = Colors.red;
        icon = Icons.delete_rounded;
        break;
      case 'config':
        color = Colors.teal;
        icon = Icons.settings_rounded;
        break;
      case 'login':
        color = Colors.indigo;
        icon = Icons.login_rounded;
        break;
      default:
        color = Colors.grey;
        icon = Icons.info_rounded;
    }
    
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: color.withOpacity(0.2), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 14),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(action, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: _textDark)),
                Text(target, style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
              ],
            ),
          ),
          Text(time, style: GoogleFonts.inter(fontSize: 10, color: _textLight)),
        ],
      ),
    );
  }
}

class _ProfileSection extends StatelessWidget {
  final String title;
  final List<_ProfileTile> items;

  const _ProfileSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 16),
          child: Text(
            title,
            style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.withOpacity(0.1)),
          ),
          child: Column(children: items),
        ),
      ],
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback? onTap;

  const _ProfileTile({required this.icon, required this.title, required this.color, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: color, size: 22),
      ),
      title: Text(title, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _textDark)),
      trailing: Icon(Icons.chevron_right_rounded, color: _textLight.withOpacity(0.4), size: 20),
      onTap: onTap,
    );
  }
}
