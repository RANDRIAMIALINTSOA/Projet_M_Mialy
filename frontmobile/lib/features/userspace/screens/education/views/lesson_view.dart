import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../edu_nav.dart';
import '../edu_data.dart';
import '../education_content.dart';

class LessonView extends StatelessWidget {
  final ModuleData module;
  final int lessonIndex;
  
  const LessonView({
    super.key,
    required this.module,
    required this.lessonIndex,
  });

  @override
  Widget build(BuildContext context) {
    final lesson = module.lessons[lessonIndex];
    final color = Color(module.colorHex);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(40, 36, 40, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Breadcrumb(moduleTitle: module.title, lessonTitle: lesson.title, moduleId: module.id),
          const SizedBox(height: 32),
          
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(40),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: color.withOpacity(0.2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: color.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text('Cours ${lessonIndex + 1}', style: GoogleFonts.inter(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
                            ),
                            const SizedBox(width: 12),
                            Icon(Icons.access_time_rounded, size: 16, color: color),
                            const SizedBox(width: 4),
                            Text('${lesson.durationMin} min', style: GoogleFonts.inter(color: color, fontWeight: FontWeight.w600, fontSize: 13)),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Text(lesson.title, style: GoogleFonts.outfit(fontSize: 32, fontWeight: FontWeight.bold, color: kDark)),
                        const SizedBox(height: 12),
                        Text(lesson.description, style: GoogleFonts.inter(fontSize: 16, color: kMuted, height: 1.5)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  
                  // Content (Placeholder)
                  Text('Contenu du cours', style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: kDark)),
                  const SizedBox(height: 24),
                  
                  Container(
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 16)],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Voici le contenu détaillé pour "${lesson.title}". Dans une version complète, vous trouverez ici des vidéos, des textes explicatifs, et des infographies interactives pour bien comprendre le sujet.',
                          style: GoogleFonts.inter(fontSize: 16, color: kDark, height: 1.8),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          height: 200,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey[300]!),
                          ),
                          child: Center(
                            child: Icon(Icons.play_circle_outline_rounded, size: 64, color: Colors.grey[400]),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'N\'oubliez pas de prendre des notes. Ce contenu vous sera très utile pour réussir l\'évaluation à la fin du module.',
                          style: GoogleFonts.inter(fontSize: 16, color: kDark, height: 1.8),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  
                  // Footer Actions
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OutlinedButton(
                        onPressed: () => context.go('/userspace/education/module/${module.id}'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: Text('Retour', style: GoogleFonts.inter(color: kDark, fontWeight: FontWeight.w600)),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          // TODO: Marquer comme lu
                          context.go('/userspace/education/module/${module.id}');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: color,
                          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 0,
                        ),
                        child: Text('Terminer le cours', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Breadcrumb extends StatelessWidget {
  final String moduleTitle;
  final String lessonTitle;
  final String moduleId;
  const _Breadcrumb({required this.moduleTitle, required this.lessonTitle, required this.moduleId});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () => context.go('/userspace/education'),
          borderRadius: BorderRadius.circular(8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.arrow_back_ios_rounded, size: 14, color: kMuted),
              const SizedBox(width: 4),
              Text('Éducation', style: GoogleFonts.inter(fontSize: 14, color: kMuted)),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Icon(Icons.chevron_right, size: 16, color: Colors.grey[300]),
        const SizedBox(width: 8),
        InkWell(
          onTap: () => context.go('/userspace/education/module/$moduleId'),
          child: Text(moduleTitle, style: GoogleFonts.inter(fontSize: 14, color: kMuted)),
        ),
        const SizedBox(width: 8),
        Icon(Icons.chevron_right, size: 16, color: Colors.grey[300]),
        const SizedBox(width: 8),
        Flexible(child: Text(lessonTitle, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: kDark), overflow: TextOverflow.ellipsis)),
      ],
    );
  }
}
