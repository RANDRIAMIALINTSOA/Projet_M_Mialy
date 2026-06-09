import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';

class AdminUsersScreen extends StatelessWidget {
  const AdminUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              color: AppColors.scaffoldBackground.withOpacity(0.5),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey.withOpacity(0.1)),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Rechercher par nom ou email...",
                hintStyle: GoogleFonts.poppins(fontSize: 14, color: AppColors.textLight),
                prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textLight),
                border: InputBorder.none,
              ),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            itemCount: 15,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              final isValidated = index % 3 == 0;
              return _UserListItem(
                name: "Utilisateur $index",
                email: "user$index@socialwise.com",
                isValidated: isValidated,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _UserListItem extends StatelessWidget {
  final String name;
  final String email;
  final bool isValidated;

  const _UserListItem({required this.name, required this.email, required this.isValidated});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: isValidated ? Colors.green.withOpacity(0.1) : AppColors.accentPurple.withOpacity(0.1),
            child: Icon(Icons.person_rounded, color: isValidated ? Colors.green : AppColors.accentPurple),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                Text(email, style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isValidated ? Colors.green.withOpacity(0.1) : Colors.amber.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              isValidated ? "Validé" : "En cours",
              style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold, color: isValidated ? Colors.green : Colors.amber[800]),
            ),
          ),
          const SizedBox(width: 8),
          Icon(Icons.more_vert_rounded, color: AppColors.textLight.withOpacity(0.5), size: 18),
        ],
      ),
    );
  }
}

