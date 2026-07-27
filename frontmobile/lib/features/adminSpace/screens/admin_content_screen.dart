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

class AdminContentScreen extends StatelessWidget {
  const AdminContentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    
    return SingleChildScrollView(
      padding: context.pagePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header section
          ResponsiveRowColumn(
            columnCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Gestion du Contenu Éducatif',
                      style: GoogleFonts.outfit(
                        fontSize: isMobile ? 24 : 32,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '6 modules actifs • 42 leçons • 18 quiz\nTaux de complétion moyen: 78%',
                      style: GoogleFonts.inter(
                        fontSize: isMobile ? 13 : 16,
                        color: _textLight,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: isMobile ? 0 : 20),
              // Header actions
              Expanded(
                flex: 3,
                child: isMobile
                    ? Column(
                        children: [
                          InkWell(
                            onTap: () => context.push('/adminspace/content/create-module'),
                            child: _buildActionCard(Icons.add_rounded, 'Créer Module', true)
                          ),
                          const SizedBox(height: 12),
                          InkWell(
                            onTap: () => context.push('/adminspace/content/media'),
                            child: _buildActionCard(Icons.video_library_rounded, 'Média', false)
                          ),
                          const SizedBox(height: 12),
                          InkWell(
                            onTap: () => context.push('/adminspace/content/quiz'),
                            child: _buildActionCard(Icons.quiz_rounded, 'Quiz', false)
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () => context.push('/adminspace/content/create-module'),
                              child: _buildActionCard(Icons.add_rounded, 'Créer Module', true)
                            )
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: InkWell(
                              onTap: () => context.push('/adminspace/content/media'),
                              child: _buildActionCard(Icons.video_library_rounded, 'Média', false)
                            )
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: InkWell(
                              onTap: () => context.push('/adminspace/content/quiz'),
                              child: _buildActionCard(Icons.quiz_rounded, 'Quiz', false)
                            )
                          ),
                        ],
                      ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 24 : 40),
          
          // Content Stats Row
          ResponsiveGrid(
            mobileColumns: 2,
            tabletColumns: 4,
            desktopColumns: 4,
            spacing: 16,
            children: [
              _ContentStatCard(title: 'Modules', value: '6', subtitle: '5 publiés', icon: Icons.library_books_rounded, color: _primary),
              _ContentStatCard(title: 'Leçons', value: '42', subtitle: '38 actives', icon: Icons.menu_book_rounded, color: Colors.blue),
              _ContentStatCard(title: 'Quiz', value: '18', subtitle: '15 actifs', icon: Icons.quiz_rounded, color: Colors.green),
              _ContentStatCard(title: 'Médias', value: '127', subtitle: '4.2 GB', icon: Icons.perm_media_rounded, color: Colors.teal),
            ],
          ),
          const SizedBox(height: 24),
          
          // Main content grid
          ResponsiveRowColumn(
            columnCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column (Categories & Drafts)
              Expanded(
                flex: 3,
                child: Column(
                  children: [
                    _buildCategoriesCard(),
                    SizedBox(height: isMobile ? 16 : 20),
                    _buildDraftsCard(),
                  ],
                ),
              ),
              SizedBox(width: isMobile ? 0 : 20),
              
              // Right Column (Modules Grid)
              Expanded(
                flex: 7,
                child: _buildModulesGridCard(isMobile),
              ),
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

  Widget _ContentStatCard({required String title, required String value, required String subtitle, required IconData icon, required Color color}) {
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
                Text(subtitle, style: GoogleFonts.inter(fontSize: 10, color: color)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesCard() {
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
              Text('Catégories', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
              Text('+ Nouveau', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _primary)),
            ],
          ),
          const SizedBox(height: 20),
          _CategoryItem(label: 'Cyber-Sécurité', count: 2, progress: 0.85, color: Colors.blue),
          const SizedBox(height: 12),
          _CategoryItem(label: 'Fake News', count: 2, progress: 0.72, color: Colors.teal),
          const SizedBox(height: 12),
          _CategoryItem(label: 'Politiques', count: 1, progress: 0.68, color: Colors.green),
          const SizedBox(height: 12),
          _CategoryItem(label: 'Protection', count: 1, progress: 0.91, color: Colors.indigo),
        ],
      ),
    );
  }

  Widget _CategoryItem({required String label, required int count, required double progress, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _textDark)),
              Text('$count modules', style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDraftsCard() {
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
              Text('Brouillons', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.teal.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Text('1 en cours', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.teal)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _DraftItem(title: 'Gestion des Mots de Passe', lastEdited: 'Il y a 2h', progress: 0.45),
        ],
      ),
    );
  }

  Widget _DraftItem({required String title, required String lastEdited, required double progress}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.teal.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.teal.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(title, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _textDark), overflow: TextOverflow.ellipsis)),
              const SizedBox(width: 8),
              Text(lastEdited, style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey[200],
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.teal),
                    minHeight: 4,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text('${(progress * 100).toInt()}%', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.teal)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildModulesGridCard(bool isMobile) {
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
          ResponsiveRowColumn(
            columnCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text('Modules Publiés', style: GoogleFonts.outfit(fontSize: isMobile ? 16 : 18, fontWeight: FontWeight.bold, color: _textDark)),
              ),
              SizedBox(width: isMobile ? 0 : 12),
              Row(
                children: [
                  _GridAction(icon: Icons.grid_view_rounded, label: 'Grille'),
                  const SizedBox(width: 8),
                  _GridAction(icon: Icons.list_rounded, label: 'Liste'),
                ],
              ),
            ],
          ),
          SizedBox(height: isMobile ? 16 : 20),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: isMobile ? 1 : 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: isMobile ? 2.5 : 1.45,
            children: [
              _ModuleCard(
                title: 'Cyber-Sécurité',
                lessons: 5,
                quiz: 1,
                completion: 92,
                students: 856,
                color: Colors.blue,
                icon: Icons.security_rounded,
              ),
              _ModuleCard(
                title: 'Fake News',
                lessons: 4,
                quiz: 2,
                completion: 87,
                students: 723,
                color: Colors.teal,
                icon: Icons.report_rounded,
              ),
              _ModuleCard(
                title: 'Politiques de Confidentialité',
                lessons: 3,
                quiz: 1,
                completion: 78,
                students: 645,
                color: Colors.green,
                icon: Icons.policy_rounded,
              ),
              _ModuleCard(
                title: 'Protection des Données',
                lessons: 4,
                quiz: 1,
                completion: 95,
                students: 712,
                color: Colors.indigo,
                icon: Icons.shield_rounded,
              ),
              _ModuleCard(
                title: 'Sécurité en Ligne',
                lessons: 3,
                quiz: 2,
                completion: 82,
                students: 598,
                color: Colors.teal,
                icon: Icons.language_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _GridAction({required IconData icon, required String label}) {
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

  Widget _ModuleCard({
    required String title,
    required int lessons,
    required int quiz,
    required int completion,
    required int students,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: color.withOpacity(0.2), borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, color: color, size: 18),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(color: Colors.green.withOpacity(0.2), borderRadius: BorderRadius.circular(6)),
                child: Text('Actif', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.green)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(title, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.bold, color: _textDark)),
          const SizedBox(height: 8),
          Row(
            children: [
              _ModuleStat(icon: Icons.menu_book_rounded, value: '$lessons leçons', color: color),
              const SizedBox(width: 12),
              _ModuleStat(icon: Icons.quiz_rounded, value: '$quiz quiz', color: color),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: completion / 100,
                    backgroundColor: Colors.grey[200],
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                    minHeight: 4,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text('$completion%', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: color)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.people_rounded, size: 14, color: _textLight),
              const SizedBox(width: 4),
              Text('$students étudiants', style: GoogleFonts.inter(fontSize: 11, color: _textLight)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _ModuleStat({required IconData icon, required String value, required Color color}) {
    return Row(
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        Text(value, style: GoogleFonts.inter(fontSize: 11, color: _textDark)),
      ],
    );
  }
}
