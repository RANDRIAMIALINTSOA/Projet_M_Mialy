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
    return Scaffold(
      appBar: AppBar(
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
      body: _screens[_currentIndex],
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
      bottomNavigationBar: Container(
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
          onTap: (index) {
            // Coffre tab (index 1) in validated space requires PIN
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
          },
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
}
