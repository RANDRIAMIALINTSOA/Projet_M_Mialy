import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import 'user_dashboard_screen.dart' as edu;
import 'education/education_screen.dart';
import '../../userspacevalide/screens/user_dashboard_screen.dart' as valid;
import '../../userspacevalide/screens/coffre/user_vault_screen.dart';
import '../../userspacevalide/screens/coffre/vault_pin_screen.dart';
import '../../userspacevalide/screens/historique/user_history_screen.dart';
import 'user_profile_screen.dart';
import '../../ai_assistant/screens/ai_chat_screen.dart';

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

  List<BottomNavigationBarItem> get _items {
    if (widget.initialIsValidated) {
      return const [
        BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: 'Accueil'),
        BottomNavigationBarItem(icon: Icon(Icons.lock_rounded), label: 'Coffre'),
        BottomNavigationBarItem(icon: Icon(Icons.history_rounded), label: 'Historique'),
        BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profil'),
      ];
    } else {
      return const [
        BottomNavigationBarItem(icon: Icon(Icons.school_rounded), label: 'Accueil'),
        BottomNavigationBarItem(icon: Icon(Icons.menu_book_rounded), label: 'Éducation'),
        BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profil'),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isValidated = widget.initialIsValidated;
    final w = MediaQuery.of(context).size.width;
    final isDesktop = w > 900;

    return Scaffold(
      appBar: isDesktop ? null : AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          isValidated ? "SocialWise (Espace Validé)" : "SocialWise (Espace Éducation)",
          style: GoogleFonts.poppins(
            color: AppColors.textDark,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: isDesktop ? _buildDesktopLayout() : _screens[_currentIndex],
      floatingActionButton: widget.initialIsValidated
          ? FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    fullscreenDialog: true,
                    builder: (_) => const AIChatScreen(),
                  ),
                );
              },
              backgroundColor: AppColors.accentPurple,
              elevation: 10,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: const Icon(Icons.security_rounded, color: Colors.white, size: 28),
            )
          : null,
      floatingActionButtonLocation: widget.initialIsValidated ? FloatingActionButtonLocation.endFloat : null,
      bottomNavigationBar: isDesktop ? null : Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onTabTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: AppColors.accentPurple,
          unselectedItemColor: AppColors.textLight.withOpacity(0.5),
          selectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 12),
          unselectedLabelStyle: GoogleFonts.poppins(fontSize: 12),
          items: _items,
        ),
      ),
    );
  }

  void _onTabTapped(int index) {
    if (widget.initialIsValidated && index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(
          fullscreenDialog: true,
          builder: (_) => VaultPinScreen(
            onSuccess: () {
              Navigator.pop(context); // Close PIN screen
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

  Widget _buildDesktopLayout() {
    return Row(
      children: [
        // Sidebar Navigation
        Container(
          width: 250,
          color: Colors.white,
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Logo
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.accentPurple.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.security_rounded,
                        color: AppColors.accentPurple, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Text('SocialWise',
                      style: GoogleFonts.outfit(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark)),
                ],
              ),
              const SizedBox(height: 50),
              
              // Navigation Items
              Expanded(
                child: ListView.builder(
                  itemCount: _items.length,
                  itemBuilder: (context, index) {
                    final item = _items[index];
                    final isSelected = _currentIndex == index;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                      child: InkWell(
                        onTap: () => _onTabTapped(index),
                        borderRadius: BorderRadius.circular(15),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.accentPurple.withOpacity(0.1) : Colors.transparent,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                (item.icon as Icon).icon,
                                color: isSelected ? AppColors.accentPurple : AppColors.textLight.withOpacity(0.7),
                                size: 22,
                              ),
                              const SizedBox(width: 15),
                              Text(
                                item.label!,
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                                  color: isSelected ? AppColors.accentPurple : AppColors.textLight.withOpacity(0.7),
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
            ],
          ),
        ),
        
        // Vertical Divider
        Container(width: 1, color: Colors.grey.withOpacity(0.1)),
        
        // Main Content Area
        Expanded(
          child: Container(
            color: AppColors.scaffoldBackground.withOpacity(0.2),
            child: _screens[_currentIndex],
          ),
        ),
      ],
    );
  }
}
