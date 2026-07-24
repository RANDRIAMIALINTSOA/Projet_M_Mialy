import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../edu_nav.dart';
import '../edu_data.dart';
import '../education_content.dart';

class ModulesListView extends StatelessWidget {
  const ModulesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: unlockedLevel,
      builder: (context, level, _) {
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(40, 36, 40, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 40),
              _buildGrid(level),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Modules d\'Éducation',
            style: GoogleFonts.outfit(fontSize: 34, fontWeight: FontWeight.bold, color: kDark)),
        const SizedBox(height: 10),
        Text('Complétez chaque module dans l\'ordre pour débloquer le suivant et valider votre parcours SocialWise.',
            style: GoogleFonts.inter(fontSize: 16, color: kMuted, height: 1.6)),
      ],
    );
  }

  Widget _buildGrid(int level) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cols = constraints.maxWidth > 1100 ? 3 : constraints.maxWidth > 700 ? 2 : 1;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: cols,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
            childAspectRatio: 1.05,
          ),
          itemCount: EduData.modules.length,
          itemBuilder: (context, i) {
            final mod = EduData.modules[i];
            final isLocked = (i + 1) > level;
            final isDone = (i + 1) < level;
            return _ModuleCard(module: mod, isLocked: isLocked, isDone: isDone, index: i);
          },
        );
      },
    );
  }
}

class _ModuleCard extends StatefulWidget {
  final ModuleData module;
  final bool isLocked;
  final bool isDone;
  final int index;
  const _ModuleCard({required this.module, required this.isLocked, required this.isDone, required this.index});

  @override
  State<_ModuleCard> createState() => _ModuleCardState();
}

class _ModuleCardState extends State<_ModuleCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final color = Color(widget.module.colorHex);
    return MouseRegion(
      cursor: widget.isLocked ? SystemMouseCursors.basic : SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.isLocked ? null : () => context.go('/userspace/education/module/${widget.module.id}'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          transform: Matrix4.identity()..translate(0.0, _hovered && !widget.isLocked ? -4.0 : 0.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: widget.isLocked ? Colors.grey.withOpacity(0.15) : color.withOpacity(0.2), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: (_hovered && !widget.isLocked) ? color.withOpacity(0.2) : Colors.black.withOpacity(0.04),
                blurRadius: _hovered ? 20 : 8,
                offset: const Offset(0, 4),
              ),
            ],
            image: DecorationImage(
              image: const AssetImage('assets/images/edu_bg.png'),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.white.withOpacity(widget.isLocked ? 0.95 : 0.85),
                BlendMode.lighten,
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: widget.isLocked ? Colors.grey[100] : color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(_iconFor(widget.module.iconName),
                          color: widget.isLocked ? Colors.grey[400] : color, size: 26),
                    ),
                    if (widget.isLocked)
                      Icon(Icons.lock_rounded, color: Colors.grey[300], size: 22)
                    else if (widget.isDone)
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                        child: const Icon(Icons.check_rounded, color: Colors.green, size: 16),
                      ),
                  ],
                ),
                const Spacer(),
                Text(widget.module.category,
                    style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600,
                        color: widget.isLocked ? Colors.grey[400] : color)),
                const SizedBox(height: 6),
                Text(widget.module.title,
                    style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold,
                        color: widget.isLocked ? Colors.grey[400] : kDark)),
                const SizedBox(height: 8),
                Text(widget.module.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(fontSize: 13, color: kMuted, height: 1.5)),
                const SizedBox(height: 16),
                if (widget.isLocked)
                  Text('Terminez le module précédent pour débloquer',
                      style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[400], fontStyle: FontStyle.italic))
                else
                  Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          value: widget.isDone ? 1.0 : 0.0,
                          backgroundColor: Colors.grey[100],
                          color: color,
                          minHeight: 5,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(widget.isDone ? '100%' : '0%',
                          style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: kMuted)),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _iconFor(String name) {
    switch (name) {
      case 'shield': return Icons.shield_rounded;
      case 'warning': return Icons.warning_amber_rounded;
      case 'fingerprint': return Icons.fingerprint_rounded;
      case 'newspaper': return Icons.newspaper_rounded;
      case 'favorite': return Icons.favorite_rounded;
      default: return Icons.school_rounded;
    }
  }
}
