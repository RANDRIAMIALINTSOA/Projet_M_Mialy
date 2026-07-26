import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'module_detail_screen.dart';
import '../user_main_screen.dart';
import '../../../../core/theme/app_colors.dart';
import 'edu_data.dart';

const _primary = AppColors.sidebarTop;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;

final ValueNotifier<int> globalUnlockedLevel = ValueNotifier<int>(1);

class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: globalUnlockedLevel,
      builder: (context, unlockedLevel, child) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'Modules d\'Éducation',
                style: GoogleFonts.outfit(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: _textDark,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Explorez et complétez les modules pour gagner de l\'XP et débloquer l\'Espace Validé.',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: _textLight,
                ),
              ),
              const SizedBox(height: 40),

              // Sections
              _buildSectionTitle('Modules en cours'),
              const SizedBox(height: 20),
              _buildActiveModulesGrid(unlockedLevel),

              const SizedBox(height: 50),

              _buildSectionTitle('Tous les modules'),
              const SizedBox(height: 20),
              _buildAllModulesGrid(unlockedLevel),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.outfit(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: _textDark,
      ),
    );
  }

  Widget _buildActiveModulesGrid(int unlockedLevel) {
    // Affiche le module correspondant au niveau actuel
    String activeTitle = 'Commencement et sécurité';
    String activeCat = 'Introduction';
    IconData activeIcon = Icons.shield_rounded;
    Color activeColor = Colors.teal;
    String activeId = 'mod1';
    double activeProgress = 0.4;

    if (unlockedLevel == 2) {
      activeTitle = 'Le cyberharcèlement';
      activeCat = 'Social';
      activeIcon = Icons.warning_rounded;
      activeColor = Colors.redAccent;
      activeId = 'mod2';
      activeProgress = 0.1;
    } else if (unlockedLevel >= 3) {
      activeTitle = 'Données et vie privée';
      activeCat = 'Confidentialité';
      activeIcon = Icons.fingerprint_rounded;
      activeColor = Colors.blue;
      activeId = 'mod3';
      activeProgress = 0.0;
    }

    return Row(
      children: [
        Expanded(
          child: _ModuleCard(
            title: activeTitle,
            category: activeCat,
            description: 'Continuez votre apprentissage pour valider ce module.',
            icon: activeIcon,
            color: activeColor,
            progress: activeProgress,
            isLocked: false,
            moduleId: activeId,
          ),
        ),
        const SizedBox(width: 24),
        Expanded(child: Container()), 
        const SizedBox(width: 24),
        Expanded(child: Container()), 
      ],
    );
  }

  Widget _buildAllModulesGrid(int unlockedLevel) {
    // Les 5 grands modules du parcours éducatif
    final modules = [
      _ModuleData('Commencement et sécurité', 'Introduction', Icons.shield_rounded, Colors.teal, unlockedLevel > 1 ? 1.0 : 0.4, isLocked: false, id: 'mod1'),
      _ModuleData('Le cyberharcèlement', 'Social', Icons.warning_rounded, Colors.redAccent, unlockedLevel > 2 ? 1.0 : 0.0, isLocked: unlockedLevel < 2, id: 'mod2'),
      _ModuleData('Données et vie privée', 'Confidentialité', Icons.fingerprint_rounded, Colors.blue, unlockedLevel > 3 ? 1.0 : 0.0, isLocked: unlockedLevel < 3, id: 'mod3'),
      _ModuleData('Fake news et désinformation', 'Information', Icons.newspaper_rounded, Colors.teal, unlockedLevel > 4 ? 1.0 : 0.0, isLocked: unlockedLevel < 4, id: 'mod4'),
      _ModuleData('Culture numérique positive', 'Bien-être', Icons.favorite_rounded, const Color(0xFFE91E63), unlockedLevel > 5 ? 1.0 : 0.0, isLocked: unlockedLevel < 5, id: 'mod5'),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, 
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
        childAspectRatio: 0.8, // Adjusted for image
      ),
      itemCount: modules.length,
      itemBuilder: (context, index) {
        final mod = modules[index];
        return _ModuleCard(
          title: mod.title,
          category: mod.category,
          description: 'Complétez ce module et passez l\'évaluation pour débloquer la suite de votre parcours.',
          icon: mod.icon,
          color: mod.color,
          progress: mod.progress,
          isLocked: mod.isLocked,
          moduleId: mod.id,
        );
      },
    );
  }
}

class _ModuleData {
  final String id;
  final String title;
  final String category;
  final IconData icon;
  final Color color;
  final double progress;
  final bool isLocked;

  _ModuleData(this.title, this.category, this.icon, this.color, this.progress, {this.isLocked = false, required this.id});
}

class _ModuleCard extends StatelessWidget {
  final String title;
  final String category;
  final String description;
  final IconData icon;
  final Color color;
  final double progress;
  final bool isLocked;
  final String moduleId;

  const _ModuleCard({
    required this.title,
    required this.category,
    required this.description,
    required this.icon,
    required this.color,
    required this.progress,
    required this.isLocked,
    this.moduleId = '',
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: isLocked ? SystemMouseCursors.basic : SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          if (!isLocked) {
            educationSubPage.value = ModuleDetailScreen(
              title: title,
              category: category,
              moduleId: moduleId,
            );
          }
        },
        child: Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          if (EduData.getById(moduleId)?.imagePath != null)
            ClipRRect(
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
              child: Image.asset(
                EduData.getById(moduleId)!.imagePath,
                width: double.infinity,
                height: 140,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 140,
                    width: double.infinity,
                    color: Colors.grey[200],
                    child: const Icon(Icons.broken_image, color: Colors.grey),
                  );
                },
              ),
            ),
          
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header: Icon + Category + Lock
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: isLocked ? Colors.grey[200] : color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(icon, color: isLocked ? Colors.grey[400] : color, size: 20),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: isLocked ? Colors.grey[100] : Colors.grey[100],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              category,
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: isLocked ? Colors.grey[500] : _textDark,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (isLocked)
                        Icon(Icons.lock_rounded, color: Colors.grey[400], size: 20),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // Title & Description
                  Text(
                    title,
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isLocked ? Colors.grey[400] : _textDark,
                      height: 1.2,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: isLocked ? Colors.grey[400] : _textLight,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  
                  // Footer: Progress or Button
                  if (isLocked)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          'Débloquer au Niveau 2',
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[500],
                          ),
                        ),
                      ),
                    )
                  else if (progress > 0)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Progression',
                              style: GoogleFonts.inter(fontSize: 12, color: _textLight),
                            ),
                            Text(
                              '${(progress * 100).toInt()}%',
                              style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: _textDark),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: progress,
                            backgroundColor: Colors.grey[200],
                            color: _primary,
                            minHeight: 6,
                          ),
                        ),
                      ],
                    )
                  else
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          'Commencer',
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: _primary,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    )));
  }
}
