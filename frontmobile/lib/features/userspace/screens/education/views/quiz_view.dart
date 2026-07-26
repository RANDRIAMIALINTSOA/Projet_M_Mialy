import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/utils/responsive.dart';
import '../edu_nav.dart';
import '../edu_data.dart';
import '../education_content.dart';

class QuizView extends StatefulWidget {
  final ModuleData module;
  const QuizView({super.key, required this.module});

  @override
  State<QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<QuizView> {
  int _current = 0;
  int _score = 0;
  int? _selected;
  bool _showResult = false;

  void _answer(int index) {
    if (_selected != null) return;
    setState(() => _selected = index);
    Future.delayed(const Duration(milliseconds: 700), () {
      if (!mounted) return;
      if (index == widget.module.quizQuestions[_current].correctAnswer) _score++;
      if (_current < widget.module.quizQuestions.length - 1) {
        setState(() { _current++; _selected = null; });
      } else {
        setState(() => _showResult = true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        isMobile ? 16 : 40, 
        isMobile ? 12 : 36, 
        isMobile ? 16 : 40, 
        isMobile ? 16 : 40,
      ),
      child: Column(
        children: [
          _Breadcrumb(moduleTitle: widget.module.title),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 900) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: _buildLeftInfo()),
                    const SizedBox(width: 32),
                    Expanded(flex: 3, child: _showResult ? _buildResult() : _buildQuestion()),
                  ],
                );
              }
              return Column(
                children: [
                  _buildLeftInfo(),
                  const SizedBox(height: 20),
                  _showResult ? _buildResult() : _buildQuestion(),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLeftInfo() {
    final color = Color(widget.module.colorHex);
    final isMobile = context.isMobile;
    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 28),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color, color.withOpacity(0.7)]),
        borderRadius: BorderRadius.circular(context.cardRadius),
        image: DecorationImage(
          image: AssetImage(widget.module.imagePath),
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
            child: Text('Évaluation', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600, fontSize: isMobile ? 11 : 12)),
          ),
          const SizedBox(height: 12),
          Text(widget.module.title, style: GoogleFonts.outfit(color: Colors.white, fontSize: isMobile ? 20 : 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Progression', style: GoogleFonts.inter(color: Colors.white.withOpacity(0.8), fontSize: isMobile ? 12 : 14)),
              Text('${_current + 1} / ${widget.module.quizQuestions.length}', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold, fontSize: isMobile ? 12 : 14)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: (_current + 1) / widget.module.quizQuestions.length,
              backgroundColor: Colors.white.withOpacity(0.2),
              color: Colors.white,
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 16, vertical: isMobile ? 10 : 12),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(14)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Score actuel', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600, fontSize: isMobile ? 12 : 14)),
                Text('$_score / ${widget.module.quizQuestions.length}', style: GoogleFonts.outfit(color: Colors.white, fontSize: isMobile ? 18 : 20, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestion() {
    final q = widget.module.quizQuestions[_current];
    final color = Color(widget.module.colorHex);
    final isMobile = context.isMobile;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 20 : 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(context.cardRadius),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 16)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(q.question,
              style: GoogleFonts.outfit(fontSize: isMobile ? 18 : 22, fontWeight: FontWeight.bold, color: kDark, height: 1.4)),
          const SizedBox(height: 24),
          ...List.generate(q.options.length, (i) => _OptionTile(
            label: String.fromCharCode(65 + i),
            text: q.options[i],
            isSelected: _selected == i,
            isCorrect: i == q.correctAnswer,
            revealed: _selected != null,
            onTap: () => _answer(i),
            color: color,
          )),
        ],
      ),
    );
  }

  Widget _buildResult() {
    final total = widget.module.quizQuestions.length;
    final passed = _score >= (total / 2).ceil();
    final color = Color(widget.module.colorHex);
    final isMobile = context.isMobile;

    return Container(
      padding: EdgeInsets.all(isMobile ? 24 : 48),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(context.cardRadius),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: (passed ? Colors.green : Colors.red).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(passed ? Icons.emoji_events_rounded : Icons.sentiment_dissatisfied_rounded,
                size: isMobile ? 56 : 72, color: passed ? Colors.green : Colors.red),
          ),
          const SizedBox(height: 24),
          Text(passed ? 'Félicitations !' : 'Presque...',
              style: GoogleFonts.outfit(fontSize: isMobile ? 24 : 32, fontWeight: FontWeight.bold, color: kDark)),
          const SizedBox(height: 10),
          Text('$_score / $total bonnes réponses',
              style: GoogleFonts.inter(fontSize: isMobile ? 16 : 18, color: kMuted)),
          const SizedBox(height: 8),
          Text(
            passed ? 'Vous avez validé ce module. Le suivant est maintenant débloqué !' : 'Il vous faut au moins ${(total / 2).ceil()} bonnes réponses. Réessayez !',
            style: GoogleFonts.inter(fontSize: isMobile ? 13 : 15, color: passed ? Colors.green[700] : Colors.red[700], height: 1.5),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!passed)
                OutlinedButton(
                  onPressed: () => setState(() { _current = 0; _score = 0; _selected = null; _showResult = false; }),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: kPrimary),
                    padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 28, vertical: isMobile ? 12 : 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text('Réessayer', style: GoogleFonts.inter(color: kPrimary, fontWeight: FontWeight.w600, fontSize: isMobile ? 13 : 14)),
                ),
              if (!passed) const SizedBox(width: 12),
              ElevatedButton(
                onPressed: () {
                  if (passed) {
                    final idx = EduData.modules.indexWhere((m) => m.id == widget.module.id);
                    if (idx + 1 > unlockedLevel.value - 1) {
                      unlockedLevel.value = idx + 2;
                    }
                  }
                  context.go('/userspace/education');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: passed ? kPrimary : Colors.grey[200],
                  foregroundColor: passed ? Colors.white : kDark,
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 32, vertical: isMobile ? 12 : 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: Text(passed ? 'Continuer →' : 'Retour au module',
                    style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: isMobile ? 13 : 15)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OptionTile extends StatefulWidget {
  final String label;
  final String text;
  final bool isSelected;
  final bool isCorrect;
  final bool revealed;
  final VoidCallback onTap;
  final Color color;
  const _OptionTile({required this.label, required this.text, required this.isSelected,
      required this.isCorrect, required this.revealed, required this.onTap, required this.color});

  @override
  State<_OptionTile> createState() => _OptionTileState();
}

class _OptionTileState extends State<_OptionTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    Color borderColor = Colors.grey.withOpacity(0.2);
    Color bgColor = Colors.white;
    Color labelColor = kMuted;

    if (widget.revealed && widget.isCorrect) { borderColor = Colors.green; bgColor = Colors.green.withOpacity(0.06); labelColor = Colors.green; }
    else if (widget.isSelected && !widget.isCorrect) { borderColor = Colors.red; bgColor = Colors.red.withOpacity(0.06); labelColor = Colors.red; }
    else if (widget.isSelected) { borderColor = widget.color; bgColor = widget.color.withOpacity(0.06); labelColor = widget.color; }
    else if (_hovered && !widget.revealed) { borderColor = widget.color.withOpacity(0.4); bgColor = widget.color.withOpacity(0.02); labelColor = widget.color; }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: MouseRegion(
        cursor: widget.revealed ? SystemMouseCursors.basic : SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.revealed ? null : widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 20, vertical: isMobile ? 14 : 16),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(isMobile ? 12 : 14),
              border: Border.all(color: borderColor, width: 1.5),
              boxShadow: _hovered && !widget.revealed && !widget.isSelected
                  ? [BoxShadow(color: widget.color.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))]
                  : [],
            ),
            child: Row(
              children: [
                Container(
                  width: isMobile ? 28 : 32, height: isMobile ? 28 : 32,
                  decoration: BoxDecoration(color: labelColor.withOpacity(0.1), shape: BoxShape.circle),
                  child: Center(child: Text(widget.label, style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: labelColor, fontSize: isMobile ? 12 : 13))),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(widget.text, style: GoogleFonts.inter(fontSize: isMobile ? 14 : 15, color: kDark))),
                if (widget.revealed && widget.isCorrect) const Icon(Icons.check_circle_rounded, color: Colors.green, size: 18)
                else if (widget.isSelected && !widget.isCorrect) const Icon(Icons.cancel_rounded, color: Colors.red, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Breadcrumb extends StatelessWidget {
  final String moduleTitle;
  const _Breadcrumb({required this.moduleTitle});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
        children: [
          InkWell(
            onTap: EduNav.pop,
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.arrow_back_ios_rounded, size: 14, color: kMuted),
              const SizedBox(width: 4),
              Text('Éducation', style: GoogleFonts.inter(fontSize: 14, color: kMuted)),
            ]),
          ),
          const SizedBox(width: 8),
          Icon(Icons.chevron_right, size: 16, color: Colors.grey[300]),
          const SizedBox(width: 8),
          Text(moduleTitle, style: GoogleFonts.inter(fontSize: 14, color: kMuted)),
          const SizedBox(width: 8),
          Icon(Icons.chevron_right, size: 16, color: Colors.grey[300]),
          const SizedBox(width: 8),
          Text('Évaluation', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: kDark)),
        ],
      ),
    );
  }
}
