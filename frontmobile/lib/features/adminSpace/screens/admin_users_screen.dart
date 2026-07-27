import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';

const _primary = AppColors.sidebarTop;
const _primaryLight = AppColors.sidebarBottom;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;
const _bgColor = AppColors.scaffoldBackground;

class AdminUsersScreen extends StatelessWidget {
  const AdminUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    
    return SingleChildScrollView(
      padding: context.pagePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsivePageHeader(
            title: 'Gestion des Utilisateurs',
            subtitle: 'Administrateur: 1,248 utilisateurs enregistrés\n15 nouveaux inscrits aujourd\'hui',
            actions: [
              _buildActionCard(Icons.person_add_rounded, 'Inviter', true),
              _buildActionCard(Icons.file_upload_rounded, 'Importer CSV', false),
              _buildActionCard(Icons.filter_list_rounded, 'Filtres', false),
            ],
          ),
          SizedBox(height: isMobile ? 24 : 40),
          ResponsiveGrid(
            mobileColumns: 1,
            tabletColumns: 2,
            desktopColumns: 4,
            children: [
              _UserStatCard(title: 'Total Utilisateurs', value: '1,248', change: '+12%', icon: Icons.people_rounded, color: Colors.blue),
              _UserStatCard(title: 'Actifs', value: '892', change: '+8%', icon: Icons.check_circle_rounded, color: Colors.green),
              _UserStatCard(title: 'En Attente', value: '312', change: '-5%', icon: Icons.hourglass_empty_rounded, color: Colors.teal),
              _UserStatCard(title: 'Suspendus', value: '44', change: '+2%', icon: Icons.block_rounded, color: Colors.red),
            ],
          ),
          const SizedBox(height: 24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFiltersCard(context),
              const SizedBox(height: 20),
              _buildSegmentsCard(context),
              const SizedBox(height: 20),
              _buildUsersTableCard(context),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard(IconData icon, String text, bool isPrimary) {
    return Container(
      height: 80,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isPrimary ? _primary : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isPrimary ? Colors.white : _primary, size: 20),
            const SizedBox(width: 8),
            Text(text, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: isPrimary ? Colors.white : _textDark)),
          ],
        ),
      ),
    );
  }

  Widget _UserStatCard({required String title, required String value, required String change, required IconData icon, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: _textDark)),
                Text(title, style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: change.startsWith('+') ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Text(change, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: change.startsWith('+') ? Colors.green : Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _buildFiltersCard(BuildContext context) {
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
          context.isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Filtres Rapides', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(16)),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Rechercher par nom, email...",
                          hintStyle: GoogleFonts.inter(fontSize: 14, color: _textLight),
                          prefixIcon: const Icon(Icons.search_rounded, color: _textLight),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Text('Filtres Rapides', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
                    const Spacer(),
                    SizedBox(
                      width: 300,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(16)),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Rechercher par nom, email...",
                            hintStyle: GoogleFonts.inter(fontSize: 14, color: _textLight),
                            prefixIcon: const Icon(Icons.search_rounded, color: _textLight),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
          const SizedBox(height: 20),
          context.isMobile
              ? Column(
                  children: [
                    _FilterOption(label: 'Statut', options: ['Tous', 'Actifs', 'En attente', 'Suspendus']),
                    const SizedBox(height: 16),
                    _FilterOption(label: 'Rôle', options: ['Tous', 'Utilisateur', 'Admin', 'Modérateur']),
                    const SizedBox(height: 16),
                    _FilterOption(label: 'Date d\'inscription', options: ['Tous', 'Aujourd\'hui', 'Cette semaine', 'Ce mois']),
                    const SizedBox(height: 16),
                    _FilterOption(label: 'Certification', options: ['Tous', 'Certifiés', 'Non certifiés']),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _FilterOption(label: 'Statut', options: ['Tous', 'Actifs', 'En attente', 'Suspendus'])),
                    const SizedBox(width: 16),
                    Expanded(child: _FilterOption(label: 'Rôle', options: ['Tous', 'Utilisateur', 'Admin', 'Modérateur'])),
                    const SizedBox(width: 16),
                    Expanded(child: _FilterOption(label: 'Date d\'inscription', options: ['Tous', 'Aujourd\'hui', 'Cette semaine', 'Ce mois'])),
                    const SizedBox(width: 16),
                    Expanded(child: _FilterOption(label: 'Certification', options: ['Tous', 'Certifiés', 'Non certifiés'])),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _FilterOption({required String label, required List<String> options}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _textDark)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((option) => _FilterChip(label: option, isSelected: option == 'Tous')).toList(),
        ),
      ],
    );
  }

  Widget _FilterChip({required String label, required bool isSelected}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? _primary : Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(label, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: isSelected ? Colors.white : _textDark)),
    );
  }

  Widget _buildSegmentsCard(BuildContext context) {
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
          Text('Segments Utilisateur', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
          const SizedBox(height: 20),
          ResponsiveGrid(
            mobileColumns: 1,
            tabletColumns: 2,
            desktopColumns: 4,
            children: [
              _SegmentItem(label: 'Nouveaux utilisateurs', count: 156, color: Colors.blue),
              _SegmentItem(label: 'Utilisateurs actifs', count: 892, color: Colors.green),
              _SegmentItem(label: 'Inactifs > 30 jours', count: 124, color: Colors.teal),
              _SegmentItem(label: 'À risque de départ', count: 76, color: Colors.red),
            ],
          ),
        ],
      ),
    );
  }

  Widget _SegmentItem({required String label, required int count, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _textDark)),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: color.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
            child: Text(count.toString(), style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: color)),
          ),
        ],
      ),
    );
  }

  Widget _buildUsersTableCard(BuildContext context) {
    final tableContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        context.isMobile
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Utilisateurs (1,248)', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _TableAction(icon: Icons.refresh_rounded, label: 'Actualiser'),
                      _TableAction(icon: Icons.download_rounded, label: 'Exporter'),
                    ],
                  ),
                ],
              )
            : Row(
                children: [
                  Expanded(
                    child: Text('Utilisateurs (1,248)', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
                  ),
                  const SizedBox(width: 12),
                  Row(
                    children: [
                      _TableAction(icon: Icons.refresh_rounded, label: 'Actualiser'),
                      const SizedBox(width: 8),
                      _TableAction(icon: Icons.download_rounded, label: 'Exporter'),
                    ],
                  ),
                ],
              ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              _TableHeader('Utilisateur', flex: 3),
              _TableHeader('Email', flex: 3),
              _TableHeader('Statut', flex: 2),
              _TableHeader('Rôle', flex: 2),
              _TableHeader('Inscription', flex: 2),
              _TableHeader('Actions', flex: 2),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _UserTableRow(name: 'Marc Dupont', email: 'marc.dupont@email.com', status: 'Actif', statusColor: Colors.green, role: 'Utilisateur', joined: '15 Jan 2026'),
        const SizedBox(height: 8),
        _UserTableRow(name: 'Sophie Martin', email: 'sophie.m@email.com', status: 'Actif', statusColor: Colors.green, role: 'Admin', joined: '12 Jan 2026'),
        const SizedBox(height: 8),
        _UserTableRow(name: 'Jean Durand', email: 'jean.d@email.com', status: 'En attente', statusColor: Colors.teal, role: 'Utilisateur', joined: '10 Jan 2026'),
        const SizedBox(height: 8),
        _UserTableRow(name: 'Marie Leroy', email: 'marie.l@email.com', status: 'Actif', statusColor: Colors.green, role: 'Modérateur', joined: '08 Jan 2026'),
        const SizedBox(height: 8),
        _UserTableRow(name: 'Pierre Bernard', email: 'pierre.b@email.com', status: 'Suspendu', statusColor: Colors.red, role: 'Utilisateur', joined: '05 Jan 2026'),
        const SizedBox(height: 8),
        _UserTableRow(name: 'Claire Dubois', email: 'claire.d@email.com', status: 'Actif', statusColor: Colors.green, role: 'Utilisateur', joined: '03 Jan 2026'),
        const SizedBox(height: 8),
        _UserTableRow(name: 'Luc Moreau', email: 'luc.m@email.com', status: 'En attente', statusColor: Colors.teal, role: 'Utilisateur', joined: '01 Jan 2026'),
      ],
    );

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: ResponsiveHorizontalScroll(child: tableContent),
    );
  }

  Widget _TableHeader(String text, {required int flex}) {
    return Expanded(
      flex: flex,
      child: Text(text, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: _textDark)),
    );
  }

  Widget _TableAction({required IconData icon, required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey.withOpacity(0.2)), borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [
          Icon(icon, size: 16, color: _textLight),
          const SizedBox(width: 4),
          Text(label, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: _textLight)),
        ],
      ),
    );
  }

  Widget _UserTableRow({required String name, required String email, required String status, required Color statusColor, required String role, required String joined}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: statusColor.withOpacity(0.1),
                  child: Icon(Icons.person_rounded, color: statusColor, size: 16),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(name, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _textDark), overflow: TextOverflow.ellipsis),
                ),
              ],
            ),
          ),
          Expanded(flex: 3, child: Text(email, style: GoogleFonts.inter(fontSize: 12, color: _textLight), overflow: TextOverflow.ellipsis)),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
              child: Text(status, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: statusColor)),
            ),
          ),
          Expanded(flex: 2, child: Text(role, style: GoogleFonts.inter(fontSize: 12, color: _textDark))),
          Expanded(flex: 2, child: Text(joined, style: GoogleFonts.inter(fontSize: 12, color: _textLight))),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.visibility_rounded, size: 16, color: _textLight),
                const SizedBox(width: 8),
                Icon(Icons.edit_rounded, size: 16, color: _textLight),
                const SizedBox(width: 8),
                Icon(Icons.more_vert_rounded, size: 16, color: _textLight),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

