import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          const SizedBox(height: 10),
          _buildHeader(),
          const SizedBox(height: 40),
          
          _ProfileSection(
            title: "Informations Personnelles",
            items: [
              _ProfileTile(icon: Icons.person_rounded, title: "Nom", value: "Utilisateur SocialWise", color: Colors.blue),
              _ProfileTile(icon: Icons.email_rounded, title: "Email", value: "user@socialwise.com", color: Colors.orange),
            ],
          ),
          
          const SizedBox(height: 30),
          _ProfileSection(
            title: "Sécurité & Confidentialité",
            items: [
              _ProfileTile(icon: Icons.lock_rounded, title: "Mot de passe", value: "••••••••", color: Colors.indigo),
              _ProfileTile(icon: Icons.visibility_off_rounded, title: "Visibilité", value: "Public", color: Colors.teal),
            ],
          ),
          
          const SizedBox(height: 30),
          _ProfileSection(
            title: "Session",
            items: [
              _ProfileTile(
                icon: Icons.logout_rounded,
                title: "Se déconnecter",
                color: Colors.redAccent,
                onTap: () => _showLogoutDialog(context),
              ),
            ],
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.accentPurple, width: 2),
              ),
              child: const CircleAvatar(
                radius: 55,
                backgroundColor: AppColors.scaffoldBackground,
                backgroundImage: NetworkImage('https://api.dicebear.com/7.x/avataaars/png?seed=Felix'),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
              child: const Icon(Icons.verified_user_rounded, color: Colors.white, size: 20),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          "Membre SocialWise",
          style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textDark),
        ),
        Text(
          "Inscrit depuis Juin 2026",
          style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textLight),
        ),
      ],
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text("Déconnexion", style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        content: Text("Voulez-vous vraiment quitter votre espace ?", style: GoogleFonts.poppins()),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Annuler", style: GoogleFonts.poppins(color: AppColors.textLight))),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
            child: Text("Quitter", style: GoogleFonts.poppins(color: Colors.white)),
          ),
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
          padding: const EdgeInsets.only(left: 10, bottom: 15),
          child: Text(
            title,
            style: GoogleFonts.outfit(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.textDark),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 15, offset: const Offset(0, 5))],
            border: Border.all(color: Colors.grey.withOpacity(0.05)),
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
  final String? value;
  final Color color;
  final VoidCallback? onTap;

  const _ProfileTile({required this.icon, required this.title, this.value, required this.color, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(title, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textDark)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value != null)
            Text(value!, style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textLight)),
          const SizedBox(width: 8),
          const Icon(Icons.chevron_right_rounded, color: AppColors.textLight, size: 18),
        ],
      ),
    );
  }
}
