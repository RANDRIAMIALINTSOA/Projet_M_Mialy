import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'user_dashboard_screen.dart' as edu;
import 'education/education_screen.dart';
import '../../userspacevalide/screens/user_dashboard_screen.dart' as valid;
import '../../userspacevalide/screens/coffre/user_vault_screen.dart';
import '../../userspacevalide/screens/coffre/vault_pin_screen.dart';
import '../../userspacevalide/screens/historique/user_history_screen.dart';
import 'user_profile_screen.dart';
import '../../ai_assistant/screens/ai_chat_screen.dart';

// ─── Design System (synchronisé avec landing_screen) ──────────────────────────
const _primary = Color(0xFF9B27AF);
const _primaryLight = Color(0xFFD500F9);
const _textDark = Color(0xFF1E1E24);
const _textLight = Color(0xFF6B7280);
const _bgColor = Color(0xFFF8F5FF); // Fond lavande léger

class UserMainScreen extends StatefulWidget {
  final bool initialIsValidated;
  const UserMainScreen({super.key, this.initialIsValidated = false});

  @override
  State<UserMainScreen> createState() => _UserMainScreenState();
}

class _UserMainScreenState extends State<UserMainScreen> {
  int _currentIndex = 0;

  List<Widget> get _screens {
    if (widget.initialIsValidated) {
      return [
        const valid.UserDashboardScreen(),
        const SizedBox(), // Vault tab: access via PIN modal
        const UserHistoryScreen(),
        const UserProfileScreen(),
      ];
    } else {
      return [
        const edu.UserDashboardScreen(),
        const EducationScreen(),
        const UserProfileScreen(),
      ];
    }
  }

  List<_NavItem> get _navItems {
    if (widget.initialIsValidated) {
      return const [
        _NavItem(icon: Icons.dashboard_rounded, label: 'Accueil'),
        _NavItem(icon: Icons.lock_rounded, label: 'Coffre'),
        _NavItem(icon: Icons.history_rounded, label: 'Historique'),
        _NavItem(icon: Icons.person_rounded, label: 'Profil'),
      ];
    } else {
      return const [
        _NavItem(icon: Icons.school_rounded, label: 'Accueil'),
        _NavItem(icon: Icons.menu_book_rounded, label: 'Éducation'),
        _NavItem(icon: Icons.person_rounded, label: 'Profil'),
      ];
    }
  }

  void _onTabTapped(int index) {
    if (widget.initialIsValidated && index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(
          fullscreenDialog: true,
          builder: (_) => VaultPinScreen(
            onSuccess: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const UserVaultScreen()),
              );
            },
          ),
        ),
      );
    } else {
      setState(() => _currentIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isDesktop = w >= 900;
    final isTablet = w >= 600 && w < 900;
    final isMobile = w < 600;

    if (isDesktop) return _buildDesktopLayout();
    if (isTablet) return _buildTabletLayout();
    return _buildMobileLayout();
  }

  // ══════════════════════════════  DESKTOP  ══════════════════════════════════

  Widget _buildDesktopLayout() {
    return Scaffold(
      backgroundColor: _bgColor,
      floatingActionButton: _buildFAB(),
      body: Row(
        children: [
          _buildDesktopSidebar(),
          Container(width: 1, color: Colors.grey.withOpacity(0.12)),
          Expanded(
            child: Container(
              color: _bgColor,
              child: _screens[_currentIndex],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopSidebar() {
    final isValidated = widget.initialIsValidated;
    return Container(
      width: 260,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 24, offset: const Offset(4, 0)),
        ],
      ),
      child: Column(
        children: [
          // ── Logo ─────────────────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.fromLTRB(28, 36, 28, 0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(color: _primary.withOpacity(0.2), blurRadius: 8, offset: const Offset(0, 2)),
                    ],
                  ),
                  child: const Icon(Icons.security_rounded, color: _primary, size: 20),
                ),
                const SizedBox(width: 10),
                Text(
                  'SocialWise',
                  style: GoogleFonts.outfit(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _textDark,
                  ),
                ),
              ],
            ),
          ),

          // ── Espace Badge ─────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 20, 28, 32),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isValidated
                      ? [_primary.withOpacity(0.15), _primaryLight.withOpacity(0.1)]
                      : [Colors.blue.withOpacity(0.1), Colors.indigo.withOpacity(0.08)],
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: (isValidated ? _primary : Colors.indigo).withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isValidated ? Icons.verified_rounded : Icons.school_rounded,
                    color: isValidated ? _primary : Colors.indigo,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      isValidated ? 'Espace Validé' : 'Espace Éducation',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isValidated ? _primary : Colors.indigo,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Nav Items ────────────────────────────────────────────────────
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _navItems.length,
              itemBuilder: (context, index) {
                final item = _navItems[index];
                final isSelected = _currentIndex == index;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    onEnter: (_) => setState(() {}),
                    onExit: (_) => setState(() {}),
                    child: InkWell(
                      onTap: () => _onTabTapped(index),
                      borderRadius: BorderRadius.circular(12),
                      splashColor: _primary.withOpacity(0.08),
                      highlightColor: _primary.withOpacity(0.05),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeOutCubic,
                        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
                        decoration: BoxDecoration(
                          color: isSelected ? _primary.withOpacity(0.12) : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                          border: isSelected ? Border.all(color: _primary.withOpacity(0.2), width: 1.5) : null,
                        ),
                        child: Row(
                          children: [
                            AnimatedScale(
                              duration: const Duration(milliseconds: 200),
                              scale: isSelected ? 1.1 : 1.0,
                              child: Icon(
                                item.icon,
                                color: isSelected ? _primary : _textLight.withOpacity(0.65),
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Text(
                              item.label,
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                                color: isSelected ? _primary : _textLight.withOpacity(0.65),
                              ),
                            ),
                            if (isSelected) ...[
                              const Spacer(),
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  color: _primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // ── AI Assistant Button (Validé only) ─────────────────────────
          if (widget.initialIsValidated)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      fullscreenDialog: true,
                      builder: (_) => const AIChatScreen(),
                    ),
                  ),
                  borderRadius: BorderRadius.circular(14),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutCubic,
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [_primary, _primaryLight],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: _primary.withOpacity(0.4),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                        BoxShadow(
                          color: _primaryLight.withOpacity(0.2),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedRotation(
                          duration: const Duration(milliseconds: 500),
                          turns: 0,
                          child: const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 18),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Assistant IA',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // ══════════════════════════════  TABLET  ═══════════════════════════════════

  Widget _buildTabletLayout() {
    return Scaffold(
      backgroundColor: _bgColor,
      floatingActionButton: _buildFAB(),
      body: Row(
        children: [
          // Sidebar réduite (icônes seulement)
          Container(
            width: 72,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 24, offset: const Offset(4, 0)),
              ],
            ),
            child: Column(
              children: [
                const SizedBox(height: 24),
                // Mini Logo
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(color: _primary.withOpacity(0.2), blurRadius: 8, offset: const Offset(0, 2)),
                    ],
                  ),
                  child: const Icon(Icons.security_rounded, color: _primary, size: 22),
                ),
                const SizedBox(height: 32),
                // Nav icons
                ...List.generate(_navItems.length, (index) {
                  final item = _navItems[index];
                  final isSelected = _currentIndex == index;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Tooltip(
                      message: item.label,
                      child: InkWell(
                        onTap: () => _onTabTapped(index),
                        borderRadius: BorderRadius.circular(12),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOutCubic,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isSelected ? _primary.withOpacity(0.12) : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                            border: isSelected ? Border.all(color: _primary.withOpacity(0.2), width: 1.5) : null,
                          ),
                          child: AnimatedScale(
                            duration: const Duration(milliseconds: 200),
                            scale: isSelected ? 1.1 : 1.0,
                            child: Icon(
                              item.icon,
                              color: isSelected ? _primary : _textLight.withOpacity(0.5),
                              size: 22,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
                const Spacer(),
                // AI button (icône seule)
                if (widget.initialIsValidated)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Tooltip(
                      message: 'Assistant IA',
                      child: InkWell(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            fullscreenDialog: true,
                            builder: (_) => const AIChatScreen(),
                          ),
                        ),
                        borderRadius: BorderRadius.circular(12),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOutCubic,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [_primary, _primaryLight],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: _primary.withOpacity(0.4),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                              BoxShadow(
                                color: _primaryLight.withOpacity(0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 22),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Container(width: 1, color: Colors.grey.withOpacity(0.12)),
          Expanded(
            child: Container(
              color: _bgColor,
              child: _screens[_currentIndex],
            ),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════  MOBILE  ═══════════════════════════════════

  Widget _buildMobileLayout() {
    final isValidated = widget.initialIsValidated;
    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        shadowColor: Colors.black.withOpacity(0.05),
        leadingWidth: 180,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: _primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(color: _primary.withOpacity(0.15), blurRadius: 6, offset: const Offset(0, 2)),
                  ],
                ),
                child: const Icon(Icons.security_rounded, color: _primary, size: 16),
              ),
              const SizedBox(width: 8),
              Text(
                'SocialWise',
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _textDark,
                ),
              ),
            ],
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: isValidated ? _primary.withOpacity(0.1) : Colors.indigo.withOpacity(0.08),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: (isValidated ? _primary : Colors.indigo).withOpacity(0.12),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isValidated ? Icons.verified_rounded : Icons.school_rounded,
                  color: isValidated ? _primary : Colors.indigo,
                  size: 14,
                ),
                const SizedBox(width: 4),
                Text(
                  isValidated ? 'Validé' : 'Éducation',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isValidated ? _primary : Colors.indigo,
                  ),
                ),
              ],
            ),
          ),
          if (isValidated)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: IconButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    fullscreenDialog: true,
                    builder: (_) => const AIChatScreen(),
                  ),
                ),
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [_primary, _primaryLight],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: _primary.withOpacity(0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 16),
                ),
              ),
            ),
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 24,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(_navItems.length, (index) {
                final item = _navItems[index];
                final isSelected = _currentIndex == index;
                return GestureDetector(
                  onTap: () => _onTabTapped(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOutCubic,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? _primary.withOpacity(0.12) : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedScale(
                          duration: const Duration(milliseconds: 200),
                          scale: isSelected ? 1.15 : 1.0,
                          child: Icon(
                            item.icon,
                            color: isSelected ? _primary : _textLight.withOpacity(0.5),
                            size: 22,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.label,
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                            color: isSelected ? _primary : _textLight.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }

  // ══════════════════════════════  FAB  ══════════════════════════════════════

  Widget? _buildFAB() {
    if (!widget.initialIsValidated) return null;
    return FloatingActionButton(
      onPressed: () => Navigator.push(
        context,
        MaterialPageRoute(
          fullscreenDialog: true,
          builder: (_) => const AIChatScreen(),
        ),
      ),
      backgroundColor: _primary,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 26),
    );
  }
}

// ─── Data model pour les items de navigation ──────────────────────────────────
class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}
