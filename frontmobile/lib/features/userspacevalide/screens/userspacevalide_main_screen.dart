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
const _cardColor = AppColors.cardBackground;

class UserspacevalideMainScreen extends StatefulWidget {
  final Widget child;
  final String currentPath;
  const UserspacevalideMainScreen({
    super.key, 
    required this.child,
    required this.currentPath,
  });

  @override
  State<UserspacevalideMainScreen> createState() => _UserspacevalideMainScreenState();
}

class _UserspacevalideMainScreenState extends State<UserspacevalideMainScreen> {
  static const List<_NavItem> _navItems = [
    _NavItem(icon: Icons.dashboard_rounded, label: 'Tableau de bord', shortLabel: 'Accueil'),
    _NavItem(icon: Icons.smart_toy_rounded, label: 'Analyse IA', shortLabel: 'IA'),
    _NavItem(icon: Icons.create_rounded, label: 'Création', shortLabel: 'Créer'),
    _NavItem(icon: Icons.folder_rounded, label: 'Coffre', shortLabel: 'Coffre'),
    _NavItem(icon: Icons.history_rounded, label: 'Historique', shortLabel: 'Hist.'),
    _NavItem(icon: Icons.notifications_rounded, label: 'Notifications', shortLabel: 'Notif.'),
    _NavItem(icon: Icons.link_rounded, label: 'Comptes connectés', shortLabel: 'Comptes'),
    _NavItem(icon: Icons.person_rounded, label: 'Profil', shortLabel: 'Profil'),
  ];

  int get _currentIndex {
    if (widget.currentPath.startsWith('/userspacevalide/analyse-ia')) return 1;
    if (widget.currentPath.startsWith('/userspacevalide/creation')) return 2;
    if (widget.currentPath.startsWith('/userspacevalide/coffre')) return 3;
    if (widget.currentPath.startsWith('/userspacevalide/historique')) return 4;
    if (widget.currentPath.startsWith('/userspacevalide/notification')) return 5;
    if (widget.currentPath.startsWith('/userspacevalide/connected-accounts')) return 6;
    if (widget.currentPath.startsWith('/userspacevalide/profil')) return 7;
    return 0;
  }

  void _onNavTap(int index) {
    if (index == 0) context.go('/userspacevalide');
    if (index == 1) context.go('/userspacevalide/analyse-ia');
    if (index == 2) context.go('/userspacevalide/creation');
    if (index == 3) context.go('/userspacevalide/coffre');
    if (index == 4) context.go('/userspacevalide/historique');
    if (index == 5) context.go('/userspacevalide/notification');
    if (index == 6) context.go('/userspacevalide/connected-accounts');
    if (index == 7) context.go('/userspacevalide/profil');
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isDesktop = w >= 900;

    return Scaffold(
      backgroundColor: _bgColor,
      body: Row(
        children: [
          if (isDesktop) _buildSidebar(),
          Expanded(
            child: Column(
              children: [
                _buildTopBar(),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: isDesktop ? 8.0 : 0.0,
                      right: isDesktop ? 32.0 : 0.0,
                      bottom: isDesktop ? 24.0 : 0.0,
                    ),
                    child: ClipRRect(
                      borderRadius: isDesktop
                          ? BorderRadius.circular(30)
                          : BorderRadius.zero,
                      child: Container(
                        color: Colors.white.withOpacity(0.5),
                        child: widget.child,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: isDesktop ? null : SafeArea(child: _buildBottomNav()),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(left: 24, top: 24, bottom: 24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_primary, _primaryLight],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: _primary.withOpacity(0.25), blurRadius: 20, offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.verified_rounded, color: _cardColor, size: 24),
              ),
              const SizedBox(width: 12),
              Text('SocialWise', style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
            ],
          ),
          const SizedBox(height: 50),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: _navItems.length,
              itemBuilder: (context, index) {
                final item = _navItems[index];
                final isSelected = _currentIndex == index;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: InkWell(
                    onTap: () => _onNavTap(index),
                    borderRadius: BorderRadius.circular(15),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white.withOpacity(0.15) : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(item.icon, color: isSelected ? Colors.white : Colors.white70, size: 20),
                          const SizedBox(width: 14),
                          Text(
                            item.label,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                              color: isSelected ? Colors.white : Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: InkWell(
              onTap: () {
                context.go('/login');
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.logout_rounded, color: Colors.white70, size: 18),
                    const SizedBox(width: 12),
                    Text('Déconnexion', style: GoogleFonts.inter(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    final isDesktop = context.isDesktop;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 32 : 16, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: isDesktop
                ? Container(
                    height: 45,
                    constraints: const BoxConstraints(maxWidth: 400),
                    decoration: BoxDecoration(
                      color: _cardColor,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.grey.withOpacity(0.2)),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Recherche ...',
                        hintStyle: GoogleFonts.inter(color: _textLight, fontSize: 14),
                        prefixIcon: Icon(Icons.search_rounded, color: _textLight, size: 20),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                    ),
                  )
                : _buildIconButton(Icons.search_rounded),
          ),
          if (isDesktop) const SizedBox(width: 20) else const Spacer(),
          Row(
            children: [
              _buildIconButton(Icons.notifications_none_rounded, onTap: () => context.go('/userspacevalide/notification')),
              if (isDesktop) ...[
                const SizedBox(width: 12),
                _buildIconButton(Icons.settings_outlined),
                const SizedBox(width: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: _cardColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.withOpacity(0.2)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.file_download_outlined, size: 18, color: _textDark),
                      const SizedBox(width: 8),
                      Text('Export Data', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _textDark)),
                    ],
                  ),
                ),
              ],
              const SizedBox(width: 12),
              InkWell(
                onTap: () => context.go('/userspacevalide/profil'),
                borderRadius: BorderRadius.circular(25),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                  decoration: BoxDecoration(color: _primary, borderRadius: BorderRadius.circular(25)),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 16,
                        backgroundImage: NetworkImage('https://api.dicebear.com/7.x/avataaars/png?seed=Validated'),
                      ),
                      if (isDesktop) ...[
                        const SizedBox(width: 10),
                        Text('Utilisateur Validé', style: GoogleFonts.inter(color: _cardColor, fontSize: 13, fontWeight: FontWeight.w600)),
                        const SizedBox(width: 10),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIconButton(IconData icon, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: _cardColor,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.withOpacity(0.2)),
        ),
        child: Icon(icon, color: _textDark, size: 20),
      ),
    );
  }

  Widget _buildBottomNav() {
    final isMobile = context.isMobile;
    // Exclude notification and profil from mobile bottom nav
    final mobileNavItems = _navItems.sublist(0, 5);
    return BottomNavigationBar(
      currentIndex: _currentIndex > 4 ? 0 : _currentIndex,
      onTap: (index) {
        if (index <= 4) _onNavTap(index);
      },
      type: BottomNavigationBarType.fixed,
      selectedItemColor: _primary,
      unselectedItemColor: _textLight,
      selectedFontSize: isMobile ? 10 : 11,
      unselectedFontSize: isMobile ? 10 : 11,
      iconSize: isMobile ? 20 : 22,
      elevation: 8,
      items: mobileNavItems.map((item) => BottomNavigationBarItem(
        icon: Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Icon(item.icon),
        ),
        label: isMobile ? item.shortLabel : item.label,
      )).toList(),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  final String shortLabel;
  const _NavItem({required this.icon, required this.label, required this.shortLabel});
}
