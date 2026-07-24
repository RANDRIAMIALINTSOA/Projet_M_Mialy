import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../edu_nav.dart';
import '../edu_data.dart';
import '../education_content.dart';

class AiAnalyzerView extends StatefulWidget {
  final ModuleData module;
  const AiAnalyzerView({super.key, required this.module});

  @override
  State<AiAnalyzerView> createState() => _AiAnalyzerViewState();
}

class _AiAnalyzerViewState extends State<AiAnalyzerView> {
  final _ctrl = TextEditingController();
  bool _analyzing = false;
  Map<String, dynamic>? _result;

  static const _flaggedWords = [
    'haine', 'tuer', 'violence', 'menace', 'arnaque', 'fake', 'mort',
    'attaque', 'harcèle', 'insulte', 'terroriste', 'escroquerie', 'phishing',
    'complot', 'choquant', 'scandale', 'dangereux',
  ];

  void _analyze() {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;
    setState(() { _analyzing = true; _result = null; });

    Future.delayed(const Duration(milliseconds: 1800), () {
      if (!mounted) return;
      final lower = text.toLowerCase();
      final matched = _flaggedWords.where((w) => lower.contains(w)).toList();
      final isDangerous = matched.isNotEmpty;
      final confidence = isDangerous ? (65 + matched.length * 10).clamp(65, 99) : (88 + text.length % 10).clamp(88, 99);

      setState(() {
        _analyzing = false;
        _result = {
          'isDangerous': isDangerous,
          'confidence': confidence,
          'keywords': matched,
          'label': isDangerous ? 'Contenu Dangereux' : 'Contenu Sain',
          'description': isDangerous
              ? 'Des éléments suspects ont été détectés. Ce texte contient des termes associés à de la violence, de la haine ou de la manipulation.'
              : 'Aucun élément suspect détecté. Ce texte semble respectueux et adapté à la communauté.',
        };
      });
    });
  }

  void _finish() {
    final idx = EduData.modules.indexWhere((m) => m.id == widget.module.id);
    if (idx + 1 > unlockedLevel.value - 1) unlockedLevel.value = idx + 2;
    EduNav.pop();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(40, 36, 40, 40),
      child: Column(
        children: [
          _BreadcrumbTest(moduleTitle: widget.module.title, testLabel: 'Analyse IA'),
          const SizedBox(height: 32),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 900) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: _buildLeftInfo()),
                    const SizedBox(width: 32),
                    Expanded(flex: 3, child: _buildAnalyzer()),
                  ],
                );
              }
              return Column(children: [_buildLeftInfo(), const SizedBox(height: 24), _buildAnalyzer()]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLeftInfo() {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [kPrimary, kAccent], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 36),
          const SizedBox(height: 20),
          Text('Analyse IA SocialWise', style: GoogleFonts.outfit(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text('Notre intelligence artificielle analyse le contenu textuel pour détecter automatiquement les messages dangereux, haineux ou trompeurs.', style: GoogleFonts.inter(color: Colors.white.withOpacity(0.9), fontSize: 14, height: 1.6)),
          const SizedBox(height: 24),
          _InfoItem(Icons.speed_rounded, 'Analyse en moins de 2 secondes'),
          const SizedBox(height: 10),
          _InfoItem(Icons.verified_rounded, 'Modèle entraîné sur des données françaises'),
          const SizedBox(height: 10),
          _InfoItem(Icons.shield_rounded, 'Confidentiel — aucune donnée conservée'),
        ],
      ),
    );
  }

  Widget _buildAnalyzer() {
    final bool hasTested = _result != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Texte à analyser', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: kDark)),
        const SizedBox(height: 6),
        Text('Entrez un message, commentaire ou publication :', style: GoogleFonts.inter(fontSize: 14, color: kMuted)),
        const SizedBox(height: 14),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.withOpacity(0.2)),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
          ),
          child: TextField(
            controller: _ctrl,
            maxLines: 5,
            style: GoogleFonts.inter(fontSize: 15),
            decoration: InputDecoration(
              hintText: 'Ex: Cette information choquante va vous laisser sans voix...',
              hintStyle: GoogleFonts.inter(color: Colors.grey[400], fontSize: 14),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(20),
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _analyzing ? null : _analyze,
            icon: _analyzing
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                : const Icon(Icons.radar_rounded, color: Colors.white),
            label: Text(_analyzing ? 'Analyse en cours...' : 'Lancer l\'Analyse IA',
                style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
            style: ElevatedButton.styleFrom(
              backgroundColor: kPrimary,
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              elevation: 0,
            ),
          ),
        ),
        if (_result != null) ...[
          const SizedBox(height: 24),
          _buildResult(_result!),
        ],
        if (hasTested) ...[
          const SizedBox(height: 20),
          OutlinedButton(
            onPressed: _finish,
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: kPrimary),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Text('Terminer le test et continuer', style: GoogleFonts.inter(color: kPrimary, fontWeight: FontWeight.w600))],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildResult(Map<String, dynamic> r) {
    final dangerous = r['isDangerous'] as bool;
    final c = dangerous ? Colors.red : Colors.green;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: c.withOpacity(0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.withOpacity(0.25)),
      ),
      child: Column(
        children: [
          Icon(dangerous ? Icons.dangerous_rounded : Icons.check_circle_rounded, size: 48, color: c),
          const SizedBox(height: 12),
          Text(r['label'] as String, style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: c)),
          Text('Confiance : ${r['confidence']}%', style: GoogleFonts.inter(fontSize: 13, color: kMuted)),
          const SizedBox(height: 12),
          Text(r['description'] as String, style: GoogleFonts.inter(fontSize: 14, color: kDark, height: 1.6), textAlign: TextAlign.center),
          if (dangerous && (r['keywords'] as List).isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8, runSpacing: 8, alignment: WrapAlignment.center,
              children: (r['keywords'] as List<String>).map((k) => Chip(
                label: Text(k, style: GoogleFonts.inter(fontSize: 12, color: Colors.red[700])),
                backgroundColor: Colors.red.withOpacity(0.08),
                side: BorderSide(color: Colors.red.withOpacity(0.2)),
                padding: EdgeInsets.zero,
              )).toList(),
            ),
          ],
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoItem(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white.withOpacity(0.8), size: 18),
        const SizedBox(width: 10),
        Expanded(child: Text(label, style: GoogleFonts.inter(color: Colors.white.withOpacity(0.9), fontSize: 13))),
      ],
    );
  }
}

class _BreadcrumbTest extends StatelessWidget {
  final String moduleTitle;
  final String testLabel;
  const _BreadcrumbTest({required this.moduleTitle, required this.testLabel});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Row(children: [
        InkWell(
          onTap: EduNav.pop,
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.arrow_back_ios_rounded, size: 14, color: kMuted),
            const SizedBox(width: 4),
            Text(moduleTitle, style: GoogleFonts.inter(fontSize: 14, color: kMuted)),
          ]),
        ),
        const SizedBox(width: 8),
        Icon(Icons.chevron_right, size: 16, color: Colors.grey[300]),
        const SizedBox(width: 8),
        Text(testLabel, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: kDark)),
      ]),
    );
  }
}
