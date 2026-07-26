import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/utils/responsive.dart';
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
    final isMobile = context.isMobile;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        isMobile ? 16 : 40, 
        isMobile ? 12 : 36, 
        isMobile ? 16 : 40, 
        isMobile ? 16 : 40,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Breadcrumb(moduleTitle: module.title, lessonTitle: lesson.title, moduleId: module.id),
          const SizedBox(height: 20),
          
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(isMobile ? 20 : 40),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(context.cardRadius),
                      border: Border.all(color: color.withOpacity(0.2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: isMobile ? 10 : 12, vertical: isMobile ? 5 : 6),
                              decoration: BoxDecoration(
                                color: color.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text('Cours ${lessonIndex + 1}', style: GoogleFonts.inter(color: color, fontWeight: FontWeight.bold, fontSize: isMobile ? 11 : 13)),
                            ),
                            const SizedBox(width: 10),
                            Icon(Icons.access_time_rounded, size: isMobile ? 14 : 16, color: color),
                            const SizedBox(width: 4),
                            Text('${lesson.durationMin} min', style: GoogleFonts.inter(color: color, fontWeight: FontWeight.w600, fontSize: isMobile ? 12 : 13)),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(lesson.title, style: GoogleFonts.outfit(fontSize: isMobile ? 22 : 32, fontWeight: FontWeight.bold, color: kDark)),
                        const SizedBox(height: 10),
                        Text(lesson.description, style: GoogleFonts.inter(fontSize: isMobile ? 14 : 16, color: kMuted, height: 1.5)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Content (Placeholder)
                  Text('Contenu du cours', style: GoogleFonts.outfit(fontSize: isMobile ? 18 : 24, fontWeight: FontWeight.bold, color: kDark)),
                  const SizedBox(height: 16),
                  
                  Container(
                    padding: EdgeInsets.all(isMobile ? 20 : 32),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(context.cardRadius),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 16)],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Voici le contenu détaillé pour "${lesson.title}". Dans une version complète, vous trouverez ici des vidéos, des textes explicatifs, et des infographies interactives pour bien comprendre le sujet.',
                          style: GoogleFonts.inter(fontSize: isMobile ? 14 : 16, color: kDark, height: 1.8),
                        ),
                        const SizedBox(height: 20),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?q=80&w=800&auto=format&fit=crop',
                            width: double.infinity,
                            height: isMobile ? 160 : 200,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Voici une vidéo explicative sur le sujet :',
                          style: GoogleFonts.inter(fontSize: isMobile ? 14 : 16, color: kDark, height: 1.8),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          height: isMobile ? 160 : 220,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(12),
                            image: const DecorationImage(
                              image: NetworkImage('https://images.unsplash.com/photo-1611162616305-c69b3fa7fbe0?q=80&w=800&auto=format&fit=crop'),
                              fit: BoxFit.cover,
                              opacity: 0.6,
                            ),
                          ),
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), shape: BoxShape.circle),
                              child: Icon(Icons.play_arrow_rounded, size: isMobile ? 36 : 48, color: color),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'N\'oubliez pas de prendre des notes. Ce contenu vous sera très utile pour réussir l\'évaluation à la fin du module.',
                          style: GoogleFonts.inter(fontSize: isMobile ? 14 : 16, color: kDark, height: 1.8),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Footer Actions
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OutlinedButton(
                        onPressed: () => context.go('/userspace/education/module/${module.id}'),
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24, vertical: isMobile ? 12 : 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        child: Text('Retour', style: GoogleFonts.inter(color: kDark, fontWeight: FontWeight.w600, fontSize: isMobile ? 13 : 14)),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          context.go('/userspace/education/module/${module.id}');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: color,
                          padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 32, vertical: isMobile ? 12 : 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          elevation: 0,
                        ),
                        child: Text('Terminer le cours', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold, fontSize: isMobile ? 13 : 14)),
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
