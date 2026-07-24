import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'education_screen.dart';
import '../user_main_screen.dart';
import '../../../../core/theme/app_colors.dart';

const _primary = AppColors.sidebarTop;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;

class AiAnalyzerTestScreen extends StatefulWidget {
  const AiAnalyzerTestScreen({super.key});

  @override
  State<AiAnalyzerTestScreen> createState() => _AiAnalyzerTestScreenState();
}

class _AiAnalyzerTestScreenState extends State<AiAnalyzerTestScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _isAnalyzing = false;
  Map<String, dynamic>? _result;
  bool _hasTestedOnce = false;

  // Liste de mots-clés qui déclenchent une alerte (simple heuristique côté client)
  static const List<String> _dangerousKeywords = [
    'haine', 'tuer', 'violence', 'menace', 'arnaque', 'faux', 'fake',
    'mort', 'danger', 'attaque', 'harcèle', 'insulte', 'viol',
    'explosif', 'terroriste', 'escroquerie', 'piratage', 'phishing',
    'complot', 'manipulation', 'choquant', 'scandale',
  ];

  void _runAnalysis() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez entrer un texte à analyser.')),
      );
      return;
    }
    setState(() {
      _isAnalyzing = true;
      _result = null;
    });

    Future.delayed(const Duration(milliseconds: 1800), () {
      if (!mounted) return;
      final lowerText = text.toLowerCase();
      final matched = _dangerousKeywords.where((kw) => lowerText.contains(kw)).toList();
      final isDangerous = matched.isNotEmpty;
      final confidence = isDangerous
          ? (60 + (matched.length * 12)).clamp(60, 99)
          : (88 + (text.length % 10)).clamp(88, 99);

      setState(() {
        _isAnalyzing = false;
        _hasTestedOnce = true;
        _result = {
          'isDangerous': isDangerous,
          'confidence': confidence,
          'keywords': matched,
          'label': isDangerous ? 'Contenu Dangereux' : 'Contenu Sain',
          'description': isDangerous
              ? 'Des éléments suspects ont été détectés dans ce texte. Il contient des termes associés à de la haine, de la menace ou de la désinformation.'
              : 'Aucun élément suspect détecté. Ce texte semble respectueux, factuel et adapté à la communauté.',
        };
      });
    });
  }

  void _finishTest() {
    globalUnlockedLevel.value = 5;
    educationSubPage.value = null;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Module 5 débloqué avec succès !')),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F5FF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: _textDark),
          onPressed: () => educationSubPage.value = null,
        ),
        title: Text(
          'Tester l\'Analyse IA',
          style: GoogleFonts.outfit(color: _textDark, fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Hero Banner
                Container(
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6A0080), _primary, Color(0xFF06B6D4)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Opacity(
                            opacity: 0.15,
                            child: CustomPaint(painter: _GridPainter()),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 32),
                            const SizedBox(height: 8),
                            Text(
                              'Saisissez un texte,\ncomment l\'IA détecte les\ncontenus dangereux.',
                              style: GoogleFonts.outfit(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600, height: 1.4),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                Text('Texte à analyser', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: _textDark)),
                const SizedBox(height: 6),
                Text('Entrez un message, un commentaire ou une publication :', style: GoogleFonts.inter(fontSize: 14, color: _textLight)),
                const SizedBox(height: 16),

                // Input
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.withOpacity(0.2)),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
                  ),
                  child: TextField(
                    controller: _controller,
                    maxLines: 5,
                    style: GoogleFonts.inter(fontSize: 15, color: _textDark),
                    decoration: InputDecoration(
                      hintText: 'Ex: Cette information choquante va vous laisser sans voix...',
                      hintStyle: GoogleFonts.inter(color: Colors.grey[400], fontSize: 14),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.all(20),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Analyze Button
                ElevatedButton.icon(
                  onPressed: _isAnalyzing ? null : _runAnalysis,
                  icon: _isAnalyzing
                      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                      : const Icon(Icons.radar_rounded, color: Colors.white),
                  label: Text(
                    _isAnalyzing ? 'Analyse en cours...' : 'Lancer l\'Analyse IA',
                    style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primary,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 4,
                    shadowColor: _primary.withOpacity(0.4),
                  ),
                ),
                const SizedBox(height: 28),

                // Result
                if (_result != null) _buildResult(_result!),

                if (_hasTestedOnce) ...[
                  const SizedBox(height: 32),
                  OutlinedButton(
                    onPressed: _finishTest,
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: _primary),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: Text(
                      'Terminer et continuer →',
                      style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: _primary),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResult(Map<String, dynamic> result) {
    final bool isDangerous = result['isDangerous'] as bool;
    final Color bg = isDangerous ? Colors.red.withOpacity(0.06) : Colors.green.withOpacity(0.06);
    final Color border = isDangerous ? Colors.red.withOpacity(0.3) : Colors.green.withOpacity(0.3);
    final Color iconColor = isDangerous ? Colors.red : Colors.green;
    final IconData icon = isDangerous ? Icons.dangerous_rounded : Icons.check_circle_rounded;

    return AnimatedOpacity(
      opacity: 1,
      duration: const Duration(milliseconds: 400),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: border),
        ),
        child: Column(
          children: [
            Icon(icon, size: 56, color: iconColor),
            const SizedBox(height: 12),
            Text(
              result['label'] as String,
              style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: iconColor),
            ),
            const SizedBox(height: 6),
            Text(
              'Confiance de l\'IA : ${result['confidence']}%',
              style: GoogleFonts.inter(fontSize: 14, color: _textLight),
            ),
            const SizedBox(height: 16),
            Text(
              result['description'] as String,
              style: GoogleFonts.inter(fontSize: 14, color: _textDark, height: 1.6),
              textAlign: TextAlign.center,
            ),
            if (isDangerous && (result['keywords'] as List).isNotEmpty) ...[
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: (result['keywords'] as List<String>).map((kw) => Chip(
                  label: Text(kw, style: GoogleFonts.inter(fontSize: 12, color: Colors.red[800])),
                  backgroundColor: Colors.red.withOpacity(0.1),
                  side: BorderSide(color: Colors.red.withOpacity(0.2)),
                )).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 0.5;
    for (double x = 0; x < size.width; x += 20) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += 20) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
