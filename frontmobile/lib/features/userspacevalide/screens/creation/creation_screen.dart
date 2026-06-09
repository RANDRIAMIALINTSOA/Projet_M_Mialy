import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/theme/app_colors.dart';

// ─────────────────────────────────────────────────────────────────────────────
// ENUMS & HELPERS
// ─────────────────────────────────────────────────────────────────────────────
enum CreationStep { editing, analyzing, result }

enum AnalysisVerdict { safe, warning, danger }

extension AnalysisVerdictExt on AnalysisVerdict {
  Color get color {
    switch (this) {
      case AnalysisVerdict.safe: return const Color(0xFF2E7D32);
      case AnalysisVerdict.warning: return const Color(0xFFE65100);
      case AnalysisVerdict.danger: return const Color(0xFFC62828);
    }
  }

  IconData get icon {
    switch (this) {
      case AnalysisVerdict.safe: return Icons.check_circle_rounded;
      case AnalysisVerdict.warning: return Icons.warning_amber_rounded;
      case AnalysisVerdict.danger: return Icons.dangerous_rounded;
    }
  }

  String get label {
    switch (this) {
      case AnalysisVerdict.safe: return "Contenu Conforme";
      case AnalysisVerdict.warning: return "Contenu Sensible";
      case AnalysisVerdict.danger: return "Contenu Signalé";
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// MAIN SCREEN
// ─────────────────────────────────────────────────────────────────────────────
class CreationScreen extends StatefulWidget {
  const CreationScreen({super.key});

  @override
  State<CreationScreen> createState() => _CreationScreenState();
}

class _CreationScreenState extends State<CreationScreen>
    with SingleTickerProviderStateMixin {
  CreationStep _step = CreationStep.editing;
  AnalysisVerdict? _verdict;
  final TextEditingController _textCtrl = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  final List<File> _attachedImages = [];
  final _imagePicker = ImagePicker();
  double _scanProgress = 0.0;
  int _charCount = 0;
  static const int _charLimit = 500;
  String _audience = "Public";

  // Analysis detail steps
  final List<Map<String, dynamic>> _analysisSteps = [
    {'label': "Détection de toxicité", 'done': false},
    {'label': "Analyse de haine et discrimination", 'done': false},
    {'label': "Vérification des fake news", 'done': false},
    {'label': "Contrôle de confidentialité", 'done': false},
    {'label': "Rapport final", 'done': false},
  ];
  int _currentStep = 0;

  // Simulated AI analysis based on keywords
  static const _dangerousKw = ['haine', 'tuer', 'mort', 'violence', 'stupid', 'idiot', 'arnaque', 'fake news'];
  static const _warningKw = ['urgent', 'choc', 'incroyable', 'gratuit', 'cliquez', 'secret'];

  @override
  void initState() {
    super.initState();
    _textCtrl.addListener(() => setState(() => _charCount = _textCtrl.text.length));
  }

  @override
  void dispose() {
    _textCtrl.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    final XFile? image = await _imagePicker.pickImage(source: source, imageQuality: 80);
    if (image != null) setState(() => _attachedImages.add(File(image.path)));
  }

  Future<void> _startAnalysis() async {
    if (_textCtrl.text.trim().isEmpty && _attachedImages.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Veuillez écrire du texte ou joindre une image.", style: GoogleFonts.poppins()),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
      );
      return;
    }

    setState(() {
      _step = CreationStep.analyzing;
      _scanProgress = 0.0;
      _currentStep = 0;
      for (final s in _analysisSteps) s['done'] = false;
    });

    for (int i = 0; i < _analysisSteps.length; i++) {
      await Future.delayed(const Duration(milliseconds: 600));
      if (!mounted) return;
      setState(() {
        _analysisSteps[i]['done'] = true;
        _currentStep = i + 1;
        _scanProgress = (i + 1) / _analysisSteps.length;
      });
    }

    await Future.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;

    final text = _textCtrl.text.toLowerCase();
    final hasDanger = _dangerousKw.any((k) => text.contains(k));
    final hasWarning = _warningKw.any((k) => text.contains(k));

    setState(() {
      _verdict = hasDanger
          ? AnalysisVerdict.danger
          : hasWarning
              ? AnalysisVerdict.warning
              : AnalysisVerdict.safe;
      _step = CreationStep.result;
    });
  }

  void _publish() {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(children: [
          const Icon(Icons.check_circle_rounded, color: Colors.white),
          const SizedBox(width: 10),
          Text("Publication mise en ligne avec succès !", style: GoogleFonts.poppins(color: Colors.white)),
        ]),
        backgroundColor: const Color(0xFF2E7D32),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: _buildAppBar(),
      body: _step == CreationStep.analyzing
          ? _buildAnalyzingView()
          : _step == CreationStep.result
              ? _buildResultView()
              : _buildEditorView(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0.5,
      shadowColor: Colors.black.withOpacity(0.05),
      leading: IconButton(
        icon: const Icon(Icons.close_rounded, color: AppColors.textDark),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        _step == CreationStep.editing ? "Nouvelle Publication" :
        _step == CreationStep.analyzing ? "Analyse IA" : "Rapport d'analyse",
        style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 17, color: AppColors.textDark),
      ),
      centerTitle: true,
      actions: [
        if (_step == CreationStep.editing)
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: TextButton(
              onPressed: _startAnalysis,
              style: TextButton.styleFrom(
                backgroundColor: AppColors.accentPurple,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              ),
              child: Text("Analyser", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
            ),
          ),
      ],
    );
  }

  // ─── EDITOR VIEW ──────────────────────────────────────────────────────────
  Widget _buildEditorView() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Author row
                Row(children: [
                  const CircleAvatar(
                    radius: 22,
                    backgroundColor: AppColors.accentPurple,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text("Utilisateur Validé", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.textDark)),
                    GestureDetector(
                      onTap: _showAudienceSheet,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.accentPurple.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          Icon(
                            _audience == "Public" ? Icons.public_rounded : _audience == "Amis" ? Icons.people_rounded : Icons.lock_rounded,
                            size: 13, color: AppColors.accentPurple,
                          ),
                          const SizedBox(width: 4),
                          Text(_audience, style: GoogleFonts.poppins(fontSize: 11, color: AppColors.accentPurple, fontWeight: FontWeight.w600)),
                          const SizedBox(width: 3),
                          const Icon(Icons.expand_more_rounded, size: 13, color: AppColors.accentPurple),
                        ]),
                      ),
                    ),
                  ])),
                ]),
                const SizedBox(height: 20),

                // Text input
                TextField(
                  controller: _textCtrl,
                  focusNode: _focusNode,
                  maxLines: null,
                  maxLength: _charLimit,
                  style: GoogleFonts.poppins(fontSize: 16, color: AppColors.textDark, height: 1.6),
                  decoration: InputDecoration(
                    hintText: "Que souhaitez-vous partager aujourd'hui ?",
                    hintStyle: GoogleFonts.poppins(color: AppColors.textLight.withOpacity(0.6), fontSize: 16),
                    border: InputBorder.none,
                    counterText: "",
                  ),
                ),

                // Char counter
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "$_charCount/$_charLimit",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: _charCount > _charLimit * 0.9 ? Colors.orange : AppColors.textLight,
                    ),
                  ),
                ),

                // Attached images
                if (_attachedImages.isNotEmpty) ...[
                  const SizedBox(height: 15),
                  _buildImageGrid(),
                ],
              ],
            ),
          ),
        ),

        // Bottom toolbar
        _buildToolbar(),
      ],
    );
  }

  Widget _buildImageGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _attachedImages.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 8,
      ),
      itemBuilder: (ctx, i) => Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(_attachedImages[i], fit: BoxFit.cover),
          ),
          Positioned(top: 4, right: 4, child: GestureDetector(
            onTap: () => setState(() => _attachedImages.removeAt(i)),
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
              child: const Icon(Icons.close, color: Colors.white, size: 14),
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildToolbar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, -5))],
      ),
      child: SafeArea(
        child: Row(children: [
          _ToolbarButton(icon: Icons.image_outlined, label: "Galerie", color: const Color(0xFF1565C0), onTap: () => _pickImage(ImageSource.gallery)),
          _ToolbarButton(icon: Icons.camera_alt_outlined, label: "Caméra", color: const Color(0xFF2E7D32), onTap: () => _pickImage(ImageSource.camera)),
          _ToolbarButton(icon: Icons.emoji_emotions_outlined, label: "Emoji", color: const Color(0xFFE65100), onTap: () {}),
          _ToolbarButton(icon: Icons.location_on_outlined, label: "Lieu", color: const Color(0xFF6A1B9A), onTap: () {}),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.accentPurple.withOpacity(0.3), width: 2),
            ),
            child: CircularProgressIndicator(
              value: _charCount / _charLimit,
              strokeWidth: 3,
              backgroundColor: Colors.grey[200],
              color: _charCount > _charLimit * 0.9 ? Colors.orange : AppColors.accentPurple,
            ),
          ),
        ]),
      ),
    );
  }

  void _showAudienceSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Audience de la publication", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 20),
            _AudienceTile(icon: Icons.public_rounded, label: "Public", sublabel: "Visible par tout le monde", color: const Color(0xFF1565C0), selected: _audience == "Public", onTap: () { setState(() => _audience = "Public"); Navigator.pop(ctx); }),
            _AudienceTile(icon: Icons.people_rounded, label: "Amis", sublabel: "Visible uniquement par vos contacts", color: const Color(0xFF2E7D32), selected: _audience == "Amis", onTap: () { setState(() => _audience = "Amis"); Navigator.pop(ctx); }),
            _AudienceTile(icon: Icons.lock_rounded, label: "Privé", sublabel: "Visible uniquement par vous", color: const Color(0xFF6A1B9A), selected: _audience == "Privé", onTap: () { setState(() => _audience = "Privé"); Navigator.pop(ctx); }),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  // ─── ANALYZING VIEW ───────────────────────────────────────────────────────
  Widget _buildAnalyzingView() {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100, height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(colors: [AppColors.accentPurple, AppColors.accentPurple.withOpacity(0.4)]),
            ),
            child: const Center(child: Icon(Icons.psychology_rounded, color: Colors.white, size: 48)),
          ),
          const SizedBox(height: 30),
          Text("Analyse IA en cours", style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textDark)),
          const SizedBox(height: 8),
          Text("Notre modèle analyse votre publication pour garantir la sécurité de la communauté.", textAlign: TextAlign.center, style: GoogleFonts.poppins(color: AppColors.textLight, fontSize: 13, height: 1.5)),
          const SizedBox(height: 40),

          // Progress bar
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("Progression", style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 13, color: AppColors.textDark)),
                Text("${(_scanProgress * 100).toInt()}%", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.accentPurple)),
              ]),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: _scanProgress,
                  backgroundColor: Colors.grey[200],
                  valueColor: const AlwaysStoppedAnimation(AppColors.accentPurple),
                  minHeight: 8,
                ),
              ),
            ],
          ),
          const SizedBox(height: 35),

          // Step list
          ...List.generate(_analysisSteps.length, (i) {
            final step = _analysisSteps[i];
            final isCurrent = i == _currentStep && !step['done'];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 28, height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: step['done'] ? const Color(0xFF2E7D32) : isCurrent ? AppColors.accentPurple : Colors.grey[200],
                  ),
                  child: Center(child: step['done']
                    ? const Icon(Icons.check, color: Colors.white, size: 16)
                    : isCurrent
                        ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                        : Text("${i + 1}", style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey)),
                  ),
                ),
                const SizedBox(width: 14),
                Text(step['label'], style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: step['done'] ? AppColors.textDark : AppColors.textLight,
                  fontWeight: step['done'] ? FontWeight.w600 : FontWeight.normal,
                )),
              ]),
            );
          }),
        ],
      ),
    );
  }

  // ─── RESULT VIEW ──────────────────────────────────────────────────────────
  Widget _buildResultView() {
    final verdict = _verdict!;
    final color = verdict.color;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      child: Column(
        children: [
          // Verdict header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: color.withOpacity(0.07),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: color.withOpacity(0.2)),
            ),
            child: Column(children: [
              Icon(verdict.icon, color: color, size: 65),
              const SizedBox(height: 15),
              Text(verdict.label, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
              const SizedBox(height: 8),
              Text(
                verdict == AnalysisVerdict.safe
                    ? "Votre publication est conforme aux règles de la communauté. Elle peut être publiée."
                    : verdict == AnalysisVerdict.warning
                        ? "Votre publication contient des éléments sensibles. Vérifiez le contenu avant de publier."
                        : "Notre IA a détecté du contenu potentiellement dangereux. La publication est bloquée.",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(color: AppColors.textDark, fontSize: 14, height: 1.5),
              ),
            ]),
          ),
          const SizedBox(height: 25),

          // Analysis detail scores
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Détail de l'analyse", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textDark)),
                const SizedBox(height: 15),
                _ScoreRow(label: "Toxicité", score: verdict == AnalysisVerdict.danger ? 0.85 : verdict == AnalysisVerdict.warning ? 0.45 : 0.05, color: color),
                _ScoreRow(label: "Haine", score: verdict == AnalysisVerdict.danger ? 0.9 : 0.1, color: color),
                _ScoreRow(label: "Désinformation", score: verdict == AnalysisVerdict.warning ? 0.6 : 0.08, color: color),
                _ScoreRow(label: "Sensationnalisme", score: verdict == AnalysisVerdict.warning ? 0.55 : 0.12, color: color),
              ],
            ),
          ),
          const SizedBox(height: 25),

          // Action buttons
          if (verdict == AnalysisVerdict.safe) ...[
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _publish,
                icon: const Icon(Icons.send_rounded, color: Colors.white),
                label: Text("Publier maintenant", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
            ),
          ] else if (verdict == AnalysisVerdict.warning) ...[
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _publish,
                icon: const Icon(Icons.send_rounded, color: Colors.white),
                label: Text("Publier quand même", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE65100),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
            ),
          ] else ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.07),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.red.withOpacity(0.3)),
              ),
              child: Row(children: [
                const Icon(Icons.block_rounded, color: Colors.red),
                const SizedBox(width: 10),
                Expanded(child: Text("Publication bloquée. Modifiez le contenu pour pouvoir publier.", style: GoogleFonts.poppins(color: Colors.red, fontSize: 13))),
              ]),
            ),
          ],
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => setState(() {
                _step = CreationStep.editing;
                _verdict = null;
              }),
              icon: const Icon(Icons.edit_rounded, color: AppColors.accentPurple),
              label: Text("Modifier la publication", style: GoogleFonts.poppins(color: AppColors.accentPurple, fontWeight: FontWeight.w600)),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: BorderSide(color: AppColors.accentPurple.withOpacity(0.4)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// HELPER WIDGETS
// ─────────────────────────────────────────────────────────────────────────────
class _ToolbarButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ToolbarButton({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 2),
          Text(label, style: GoogleFonts.poppins(fontSize: 10, color: AppColors.textLight)),
        ]),
      ),
    );
  }
}

class _AudienceTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String sublabel;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _AudienceTile({required this.icon, required this.label, required this.sublabel, required this.color, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? color.withOpacity(0.07) : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: selected ? color : Colors.grey.withOpacity(0.2)),
        ),
        child: Row(children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.textDark)),
            Text(sublabel, style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight)),
          ])),
          if (selected) Icon(Icons.check_circle_rounded, color: color),
        ]),
      ),
    );
  }
}

class _ScoreRow extends StatelessWidget {
  final String label;
  final double score;
  final Color color;

  const _ScoreRow({required this.label, required this.score, required this.color});

  @override
  Widget build(BuildContext context) {
    final displayColor = score > 0.6 ? color : score > 0.3 ? Colors.orange : const Color(0xFF2E7D32);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textDark)),
          Text("${(score * 100).toInt()}%", style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: displayColor)),
        ]),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: score,
            backgroundColor: Colors.grey[100],
            valueColor: AlwaysStoppedAnimation(displayColor),
            minHeight: 6,
          ),
        ),
      ]),
    );
  }
}
