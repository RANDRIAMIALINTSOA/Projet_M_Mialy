import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import 'admin_dashboard_screen.dart';
import 'admin_users_screen.dart';
import 'admin_content_screen.dart';
import 'admin_profile_screen.dart';

const _primary = AppColors.sidebarTop;
const _primaryLight = AppColors.sidebarBottom;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;
const _bgColor = AppColors.scaffoldBackground;

class AdminMainScreen extends StatefulWidget {
  final Widget child;
  final String currentPath;
  const AdminMainScreen({super.key, required this.child, required this.currentPath});

  @override
  State<AdminMainScreen> createState() => _AdminMainScreenState();
}

class _AdminMainScreenState extends State<AdminMainScreen> {
  int get _selectedIndex {
    if (widget.currentPath.startsWith('/adminspace/users')) return 1;
    if (widget.currentPath.startsWith('/adminspace/content')) return 2;
    if (widget.currentPath.startsWith('/adminspace/profile')) return 3;
    return 0; // /adminspace
  }

  void _onNavTap(int index) {
    if (index == 0) context.go('/adminspace');
    if (index == 1) context.go('/adminspace/users');
    if (index == 2) context.go('/adminspace/content');
    if (index == 3) context.go('/adminspace/profile');
  }

  static final List<_NavItem> _navItems = [
    _NavItem(icon: Icons.analytics_rounded, label: 'Tableau de bord'),
    _NavItem(icon: Icons.people_rounded, label: 'Utilisateurs'),
    _NavItem(icon: Icons.menu_book_rounded, label: 'Contenu'),
    _NavItem(icon: Icons.person_rounded, label: 'Profil'),
  ];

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
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.admin_panel_settings_rounded, color: Colors.white, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text('SW Admin', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white), overflow: TextOverflow.ellipsis),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: _navItems.length,
              itemBuilder: (context, index) {
                final item = _navItems[index];
                final isSelected = _selectedIndex == index;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: InkWell(
                    onTap: () => _onNavTap(index),
                    borderRadius: BorderRadius.circular(12),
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
          const SizedBox(height: 16),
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
    final isDesktop = MediaQuery.of(context).size.width >= 900;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 32 : 16, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (isDesktop)
            Expanded(
              child: Container(
                height: 45,
                constraints: const BoxConstraints(maxWidth: 400),
                decoration: BoxDecoration(
                  color: Colors.white,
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
              ),
            )
          else
            _buildIconButton(Icons.search_rounded),
          if (isDesktop) const SizedBox(width: 20) else const Spacer(),
          Row(
            children: [
              _buildIconButton(Icons.notifications_none_rounded, onTap: () => context.go('/adminspace')),
              const SizedBox(width: 12),
              if (isDesktop) _buildIconButton(Icons.settings_outlined),
              if (isDesktop) const SizedBox(width: 16),
              InkWell(
                onTap: () => context.go('/adminspace/profile'),
                borderRadius: BorderRadius.circular(25),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                  decoration: BoxDecoration(color: _primary, borderRadius: BorderRadius.circular(25)),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.admin_panel_settings_rounded, size: 16, color: _primary),
                      ),
                      if (isDesktop) ...[
                        const SizedBox(width: 10),
                        Text('Admin', style: GoogleFonts.inter(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                        const SizedBox(width: 10),
                      ]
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
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.withOpacity(0.2)),
        ),
        child: Icon(icon, color: _textDark, size: 20),
      ),
    );
  }

  Widget _buildBottomNav() {
    final isMobile = MediaQuery.of(context).size.width < 600;
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: _onNavTap,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: _primary,
      unselectedItemColor: _textLight,
      selectedFontSize: isMobile ? 10 : 11,
      unselectedFontSize: isMobile ? 10 : 11,
      iconSize: isMobile ? 20 : 22,
      elevation: 8,
      items: _navItems.map((item) => BottomNavigationBarItem(
        icon: Icon(item.icon),
        label: item.label,
      )).toList(),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  _NavItem({required this.icon, required this.label});
}
