import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/utils/responsive.dart';
import '../edu_nav.dart';
import '../edu_data.dart';
import '../education_content.dart';

class ModuleDetailView extends StatelessWidget {
  final ModuleData module;
  const ModuleDetailView({super.key, required this.module});

  @override
  Widget build(BuildContext context) {
    final color = Color(module.colorHex);
    final isMobile = context.isMobile;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        isMobile ? 16 : 40, 
        isMobile ? 16 : 36, 
        isMobile ? 16 : 40, 
        isMobile ? 16 : 40,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Breadcrumb
          _Breadcrumb(moduleTitle: module.title),
          const SizedBox(height: 20),

          // Layout 2 colonnes sur grand écran
          LayoutBuilder(builder: (context, constraints) {
            if (constraints.maxWidth > 900) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 2, child: _LeftPanel(module: module, color: color)),
                  const SizedBox(width: 32),
                  Expanded(flex: 3, child: _RightPanel(module: module, color: color)),
                ],
              );
            }
            return Column(children: [
              _LeftPanel(module: module, color: color),
              const SizedBox(height: 20),
              _RightPanel(module: module, color: color),
            ]);
          }),
        ],
      ),
    );
  }
}

class _Breadcrumb extends StatelessWidget {
  final String moduleTitle;
  const _Breadcrumb({required this.moduleTitle});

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
        Text(moduleTitle, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: kDark)),
      ],
    );
  }
}

class _LeftPanel extends StatelessWidget {
  final ModuleData module;
  final Color color;
  const _LeftPanel({required this.module, required this.color});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Hero card
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(isMobile ? 20 : 28),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [color, color.withOpacity(0.7)]),
            borderRadius: BorderRadius.circular(context.cardRadius),
            image: DecorationImage(
              image: AssetImage(module.imagePath),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.5),
                BlendMode.darken,
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: isMobile ? 10 : 12, vertical: isMobile ? 5 : 6),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(16)),
                child: Text(module.category,
                    style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600, fontSize: isMobile ? 11 : 12)),
              ),
              const SizedBox(height: 12),
              Text(module.title,
                  style: GoogleFonts.outfit(color: Colors.white, fontSize: isMobile ? 20 : 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text(module.description,
                  style: GoogleFonts.inter(color: Colors.white.withOpacity(0.9), fontSize: isMobile ? 13 : 14, height: 1.6)),
              const SizedBox(height: 16),
              Row(
                children: [
                  _StatChip(Icons.book_rounded, '${module.lessons.length} cours'),
                  const SizedBox(width: 10),
                  _StatChip(Icons.quiz_rounded, '${module.quizQuestions.length} questions'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Functional test card (if any)
        if (module.functionalTest != null) ...[
          Text('Test de Fonctionnalité',
              style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: kDark)),
          const SizedBox(height: 12),
          InkWell(
            onTap: () => context.go('/userspace/education/module/${module.id}/test'),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: kPrimary.withOpacity(0.2)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [kPrimary, kAccent]),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.science_rounded, color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(module.functionalTest!.label,
                            style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.bold, color: kDark)),
                        const SizedBox(height: 3),
                        Text(module.functionalTest!.description,
                            style: GoogleFonts.inter(fontSize: 13, color: kMuted)),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: kPrimary),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _StatChip(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 6),
          Text(label, style: GoogleFonts.inter(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _RightPanel extends StatelessWidget {
  final ModuleData module;
  final Color color;
  const _RightPanel({required this.module, required this.color});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Cours disponibles',
            style: GoogleFonts.outfit(fontSize: isMobile ? 18 : 20, fontWeight: FontWeight.bold, color: kDark)),
        const SizedBox(height: 12),
        ...List.generate(module.lessons.length, (i) => _LessonTile(
          lesson: module.lessons[i], 
          index: i, 
          color: color,
          onTap: () {
            context.go('/userspace/education/module/${module.id}/lesson/$i');
          },
        )),
        const SizedBox(height: 24),
        // Evaluation button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () => context.go('/userspace/quiz/module/${module.id}'),
            icon: Icon(Icons.quiz_rounded, color: Colors.white, size: isMobile ? 18 : 20),
            label: Text('Passer l\'Évaluation',
                style: GoogleFonts.inter(fontSize: isMobile ? 14 : 16, fontWeight: FontWeight.bold, color: Colors.white)),
            style: ElevatedButton.styleFrom(
              backgroundColor: kPrimary,
              padding: EdgeInsets.symmetric(vertical: isMobile ? 14 : 20),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              elevation: 0,
            ),
          ),
        ),
      ],
    );
  }
}

class _LessonTile extends StatefulWidget {
  final LessonData lesson;
  final int index;
  final Color color;
  final VoidCallback onTap;
  const _LessonTile({required this.lesson, required this.index, required this.color, required this.onTap});

  @override
  State<_LessonTile> createState() => _LessonTileState();
}

class _LessonTileState extends State<_LessonTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: EdgeInsets.all(isMobile ? 14 : 18),
            decoration: BoxDecoration(
              color: _hovered ? widget.color.withOpacity(0.04) : Colors.white,
              borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
              border: Border.all(color: _hovered ? widget.color.withOpacity(0.3) : Colors.grey.withOpacity(0.15)),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8)],
            ),
            child: Row(
              children: [
                Container(
                  width: isMobile ? 32 : 36, height: isMobile ? 32 : 36,
                  decoration: BoxDecoration(color: widget.color.withOpacity(0.1), shape: BoxShape.circle),
                  child: Center(child: Text('${widget.index + 1}',
                      style: GoogleFonts.outfit(color: widget.color, fontWeight: FontWeight.bold, fontSize: isMobile ? 13 : 14))),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.lesson.title,
                          style: GoogleFonts.outfit(fontSize: isMobile ? 14 : 15, fontWeight: FontWeight.w600, color: kDark)),
                      const SizedBox(height: 3),
                      Text(widget.lesson.description,
                          style: GoogleFonts.inter(fontSize: isMobile ? 12 : 13, color: kMuted)),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Row(
                  children: [
                    Icon(Icons.access_time_rounded, size: isMobile ? 12 : 14, color: kMuted),
                    const SizedBox(width: 4),
                    Text('${widget.lesson.durationMin} min',
                        style: GoogleFonts.inter(fontSize: isMobile ? 11 : 12, color: kMuted, fontWeight: FontWeight.w500)),
                    const SizedBox(width: 8),
                    Icon(Icons.play_circle_filled_rounded, color: widget.color, size: isMobile ? 24 : 30),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
