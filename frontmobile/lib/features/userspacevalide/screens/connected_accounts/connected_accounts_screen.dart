import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive.dart';

const _primary = AppColors.sidebarTop;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;
const _cardColor = AppColors.cardBackground;

class ConnectedAccountsScreen extends StatelessWidget {
  const ConnectedAccountsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: context.pagePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsivePageHeader(
            title: 'Comptes connectés',
            subtitle:
                'Connectez vos réseaux sociaux afin de publier directement depuis vos comptes après validation par l\'IA.',
            actions: [
              _buildActionButton(
                context,
                icon: Icons.refresh_rounded,
                title: 'Synchroniser',
                subtitle: 'Tout mettre à jour',
                isPrimary: true,
                onTap: () { /* TODO: Implement synchronization logic */ },
              ),
            ],
          ),
          SizedBox(height: context.sectionSpacing),
          _buildStatsRow(context),
          SizedBox(height: context.sectionSpacing),
          _buildPlatformCards(context),
          SizedBox(height: context.sectionSpacing),
          _buildStatusAndSyncRow(context),
          SizedBox(height: context.sectionSpacing),
          _buildConnectionHistory(context),
          SizedBox(height: context.sectionSpacing),
          _buildInfoCard(context),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    bool isPrimary = false,
    VoidCallback? onTap,
  }) {
    final isMobile = context.isMobile;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(context.cardRadius),
        child: Ink(
          padding: EdgeInsets.all(isMobile ? 12 : 16),
          decoration: BoxDecoration(
            gradient: isPrimary
                ? const LinearGradient(
                    colors: [_primary, AppColors.sidebarBottom],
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
            mainAxisSize: MainAxisSize.min,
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.outfit(
                      fontSize: isMobile ? 13 : 14,
                      fontWeight: FontWeight.bold,
                      color: isPrimary ? Colors.white : _textDark,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: isMobile ? 10 : 11,
                      color: isPrimary ? Colors.white70 : _textLight,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatsRow(BuildContext context) {
    return ResponsiveColumns(
      columns: [
        _StatCard(
          title: 'Plateformes disponibles',
          value: '3',
          subtitle: 'Facebook, Instagram, TikTok',
          icon: Icons.devices_rounded,
          color: _primary,
        ),
        _StatCard(
          title: 'Comptes connectés',
          value: '1',
          subtitle: 'Facebook actif',
          icon: Icons.link_rounded,
          color: Colors.green,
        ),
        _StatCard(
          title: 'Comptes déconnectés',
          value: '2',
          subtitle: 'Instagram, TikTok',
          icon: Icons.link_off_rounded,
          color: Colors.red,
        ),
      ],
    );
  }

  Widget _buildPlatformCards(BuildContext context) {
    return ResponsiveColumns(
      columns: [
        _PlatformCard(
          platform: 'Facebook',
          icon: Icons.facebook_rounded,
          color: const Color(0xFF1877F2),
          status: PlatformStatus.connected,
          accountName: 'SocialWise Officiel',
          connectedPage: 'Page SocialWise',
          permissions: 'Publicer, Lire les Insights',
          connectedDate: '15 Janvier 2026',
          onConnectDisconnect: () { /* TODO: Implement Facebook connect/disconnect logic */ },
        ),
        _PlatformCard(
          platform: 'Instagram',
          icon: Icons.camera_alt_rounded,
          color: const Color(0xFFE4405F),
          status: PlatformStatus.disconnected,
          accountName: 'Aucun compte connecté',
          connectedPage: null,
          permissions: null,
          connectedDate: null,
          onConnectDisconnect: () { /* TODO: Implement Instagram connect/disconnect logic */ },
        ),
        _PlatformCard(
          platform: 'TikTok',
          icon: Icons.music_note_rounded,
          color: const Color(0xFF000000),
          status: PlatformStatus.disconnected,
          accountName: 'Aucun compte connecté',
          connectedPage: null,
          permissions: null,
          connectedDate: null,
          onConnectDisconnect: () { /* TODO: Implement TikTok connect/disconnect logic */ },
        ),
      ],
    );
  }

  Widget _buildStatusAndSyncRow(BuildContext context) {
    return ResponsiveColumns(
      columns: [
        _PlatformStatusCard(),
        _SyncCard(onSyncNow: () { /* TODO: Implement sync now logic */ }),
      ],
    );
  }

  Widget _buildConnectionHistory(BuildContext context) {
    return _CardContainer(
      padding: context.cardPadding,
      radius: context.cardRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Historique de connexion',
              style: GoogleFonts.outfit(
                  fontSize: context.isMobile ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  color: _textDark)),
          const SizedBox(height: 20),
          _HistoryItem(
            icon: Icons.link_rounded,
            title: 'Facebook connecté',
            subtitle: 'Compte SocialWise Officiel',
            time: 'Il y a 2 jours',
            color: Colors.green,
          ),
          const SizedBox(height: 12),
          _HistoryItem(
            icon: Icons.link_off_rounded,
            title: 'Instagram déconnecté',
            subtitle: 'Token expiré',
            time: 'Il y a 5 jours',
            color: Colors.red,
          ),
          const SizedBox(height: 12),
          _HistoryItem(
            icon: Icons.link_rounded,
            title: 'TikTok reConnecté',
            subtitle: 'Nouveau token accordé',
            time: 'Il y a 1 semaine',
            color: Colors.blue,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context) {
    return _CardContainer(
      padding: context.cardPadding,
      radius: context.cardRadius,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.info_outline_rounded, color: _primary, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Pourquoi connecter vos comptes ?',
                    style: GoogleFonts.outfit(
                        fontSize: context.isMobile ? 14 : 15,
                        fontWeight: FontWeight.bold,
                        color: _textDark)),
                const SizedBox(height: 6),
                Text(
                  'Connecter vos réseaux sociaux permet à l\'IA de publier directement vos contenus validés. '
                  'Aucune publication ne sera envoyée sans votre confirmation préalable. '
                  'Vos identifiants sont stockés de manière sécurisée et ne sont jamais partagés avec des tiers.',
                  style: GoogleFonts.inter(
                      fontSize: context.isMobile ? 12 : 13,
                      color: _textLight,
                      height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum PlatformStatus { connected, disconnected, expired, needsReconnection }

class _PlatformCard extends StatelessWidget {
  final String platform;
  final IconData icon;
  final Color color;
  final PlatformStatus status;
  final String? accountName;
  final String? connectedPage;
  final String? permissions;
  final String? connectedDate;
  final VoidCallback? onConnectDisconnect;

  const _PlatformCard({
    required this.platform,
    required this.icon,
    required this.color,
    required this.status,
    required this.accountName,
    required this.connectedPage,
    required this.permissions,
    required this.connectedDate,
    this.onConnectDisconnect,
  });

  String get _statusLabel {
    switch (status) {
      case PlatformStatus.connected:
        return 'Connecté';
      case PlatformStatus.disconnected:
        return 'Non connecté';
      case PlatformStatus.expired:
        return 'Expiré';
      case PlatformStatus.needsReconnection:
        return 'Reconnexion nécessaire';
    }
  }

  Color get _statusColor {
    switch (status) {
      case PlatformStatus.connected:
        return Colors.green;
      case PlatformStatus.disconnected:
        return Colors.red;
      case PlatformStatus.expired:
        return Colors.amber;
      case PlatformStatus.needsReconnection:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return _CardContainer(
      padding: context.cardPadding,
      radius: context.cardRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: isMobile ? 24 : 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(platform,
                        style: GoogleFonts.outfit(
                            fontSize: isMobile ? 15 : 17,
                            fontWeight: FontWeight.bold,
                            color: _textDark)),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _statusLabel,
                        style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: _statusColor),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _infoRow('Compte', accountName ?? 'Aucun compte'),
          if (connectedPage != null) ...[
            const SizedBox(height: 8),
            _infoRow('Page / Profil', connectedPage!),
          ],
          if (permissions != null) ...[
            const SizedBox(height: 8),
            _infoRow('Permissions', permissions!),
          ],
          if (connectedDate != null) ...[
            const SizedBox(height: 8),
            _infoRow('Connecté le', connectedDate!),
          ],
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: onConnectDisconnect,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    status == PlatformStatus.connected ? Colors.red : _primary,
                padding: const EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: Text(
                status == PlatformStatus.connected ? 'Déconnecter' : 'Connecter',
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return _CardContainer(
      padding: context.cardPadding,
      radius: context.cardRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: isMobile ? 20 : 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(title,
                    style: GoogleFonts.outfit(
                        fontSize: isMobile ? 13 : 14,
                        fontWeight: FontWeight.w600,
                        color: _textDark)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(value,
              style: GoogleFonts.outfit(
                  fontSize: isMobile ? 24 : 28,
                  fontWeight: FontWeight.bold,
                  color: _textDark)),
          const SizedBox(height: 4),
          Text(subtitle,
              style: GoogleFonts.inter(
                  fontSize: isMobile ? 11 : 12,
                  color: _textLight)),
        ],
      ),
    );
  }
}

class _PlatformStatusCard extends StatelessWidget {
  const _PlatformStatusCard();

  @override
  Widget build(BuildContext context) {
    return _CardContainer(
      padding: context.cardPadding,
      radius: context.cardRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Statut des plateformes',
              style: GoogleFonts.outfit(
                  fontSize: context.isMobile ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  color: _textDark)),
          const SizedBox(height: 20),
          _StatusRow(
            icon: Icons.facebook_rounded,
            label: 'Facebook',
            color: const Color(0xFF1877F2),
            isConnected: true,
          ),
          const SizedBox(height: 14),
          _StatusRow(
            icon: Icons.camera_alt_rounded,
            label: 'Instagram',
            color: const Color(0xFFE4405F),
            isConnected: false,
          ),
          const SizedBox(height: 14),
          _StatusRow(
            icon: Icons.music_note_rounded,
            label: 'TikTok',
            color: const Color(0xFF000000),
            isConnected: false,
          ),
        ],
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isConnected;

  const _StatusRow({
    required this.icon,
    required this.label,
    required this.color,
    required this.isConnected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(label,
              style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: _textDark)),
        ),
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: isConnected ? Colors.green : Colors.red,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          isConnected ? 'Connecté' : 'Déconnecté',
          style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: isConnected ? Colors.green : Colors.red),
        ),
      ],
    );
  }
}

class _SyncCard extends StatelessWidget {
  final VoidCallback? onSyncNow;

  const _SyncCard({this.onSyncNow});

  @override
  Widget build(BuildContext context) {
    return _CardContainer(
      padding: context.cardPadding,
      radius: context.cardRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Dernière synchronisation',
              style: GoogleFonts.outfit(
                  fontSize: context.isMobile ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  color: _textDark)),
          const SizedBox(height: 20),
          Row(
            children: [
              Icon(Icons.access_time_rounded, color: _primary, size: 20),
              const SizedBox(width: 10),
              Text('Il y a 2 jours',
                  style: GoogleFonts.inter(
                      fontSize: 13, color: _textDark)),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: onSyncNow,
              style: ElevatedButton.styleFrom(
                backgroundColor: _primary,
                padding: const EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: Text('Synchroniser maintenant',
                  style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String time;
  final Color color;

  const _HistoryItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 16),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _textDark)),
              Text(subtitle,
                  style: GoogleFonts.inter(
                      fontSize: 11, color: _textLight)),
            ],
          ),
        ),
        Text(time,
            style: GoogleFonts.inter(
                fontSize: 10, color: _textLight)),
      ],
    );
  }
}

class _CardContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final double radius;

  const _CardContainer({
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
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _infoRow extends StatelessWidget {
  final String label;
  final String value;

  const _infoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(label,
            style: GoogleFonts.inter(
                fontSize: 11, color: _textLight)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(value,
              style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: _textDark)),
        ),
      ],
    );
  }
}

// Placeholder for ResponsivePageHeader - assuming it exists in the core/utils/responsive.dart
// If not, this would need to be implemented or replaced.
class ResponsivePageHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Widget> actions;

  const ResponsivePageHeader({
    Key? key,
    required this.title,
    required this.subtitle,
    this.actions = const [],
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.outfit(
            fontSize: context.titleFontSize,
            fontWeight: FontWeight.bold,
            color: _textDark,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: GoogleFonts.inter(
            fontSize: context.subtitleFontSize,
            color: _textLight,
            height: 1.6,
          ),
        ),
        if (actions.isNotEmpty) ...[
          SizedBox(height: context.sectionSpacing),
          Wrap(
            spacing: 16.0,
            runSpacing: 16.0,
            children: actions,
          ),
        ],
      ],
    );
  }
}
