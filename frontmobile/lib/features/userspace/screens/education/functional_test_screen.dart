import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import '../../../../core/theme/app_colors.dart';
import '../../models/education_data.dart';

class FunctionalTestScreen extends StatefulWidget {
  final EducationModule module;

  const FunctionalTestScreen({super.key, required this.module});

  @override
  State<FunctionalTestScreen> createState() => _FunctionalTestScreenState();
}

class _FunctionalTestScreenState extends State<FunctionalTestScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: Text(
          widget.module.functionalTestTitle ?? "Test Pratique",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: widget.module.functionalTest == FunctionalTestType.vaultTest
          ? _VaultTestWidget(module: widget.module)
          : _AIScannerTestWidget(module: widget.module),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PROOF TYPE MODEL
// ─────────────────────────────────────────────────────────────────────────────
enum ProofType { image, audio, document, note }

class ProofItem {
  final String title;
  final String description;
  final ProofType type;
  final String date;
  final File? file;
  final String? fileName;

  ProofItem({
    required this.title,
    required this.description,
    required this.type,
    required this.date,
    this.file,
    this.fileName,
  });
}

// ─────────────────────────────────────────────────────────────────────────────
// VAULT TEST WIDGET
// ─────────────────────────────────────────────────────────────────────────────
class _VaultTestWidget extends StatefulWidget {
  final EducationModule module;
  const _VaultTestWidget({required this.module});

  @override
  State<_VaultTestWidget> createState() => _VaultTestWidgetState();
}

class _VaultTestWidgetState extends State<_VaultTestWidget> {
  final List<ProofItem> _proofs = [];
  final _imagePicker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    final XFile? image = await _imagePicker.pickImage(source: source, imageQuality: 80);
    if (image == null) return;
    _showAddProofDialog(File(image.path), ProofType.image, p.basename(image.path));
  }

  Future<void> _pickFile(ProofType type) async {
    FileType fileType;
    List<String>? allowedExtensions;

    if (type == ProofType.audio) {
      fileType = FileType.audio;
    } else {
      fileType = FileType.custom;
      allowedExtensions = ['pdf', 'doc', 'docx', 'txt', 'odt'];
    }

    final result = await FilePicker.platform.pickFiles(
      type: fileType,
      allowedExtensions: type == ProofType.document ? allowedExtensions : null,
    );

    if (result == null || result.files.single.path == null) return;
    final file = File(result.files.single.path!);
    final name = result.files.single.name;
    _showAddProofDialog(file, type, name);
  }

  void _showAddProofDialog(File file, ProofType type, String fileName) {
    final titleController = TextEditingController();
    final descController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 25, right: 25, top: 25,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 25,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text("Documenter cette preuve", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 17, color: AppColors.textDark)),
            const SizedBox(height: 5),
            Text("Fichier : $fileName", style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight)),
            const SizedBox(height: 20),
            _SheetInput(controller: titleController, hint: "Titre de la preuve (ex: Message du 5 juin 2025)", icon: Icons.title_rounded),
            const SizedBox(height: 12),
            _SheetInput(controller: descController, hint: "Contexte ou description détaillée...", icon: Icons.notes_rounded, maxLines: 3),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (titleController.text.trim().isEmpty) return;
                  setState(() {
                    _proofs.insert(0, ProofItem(
                      title: titleController.text.trim(),
                      description: descController.text.trim(),
                      type: type,
                      date: _formatDate(DateTime.now()),
                      file: file,
                      fileName: fileName,
                    ));
                  });
                  Navigator.pop(ctx);
                  _showSavedSnackbar();
                },
                icon: const Icon(Icons.lock_rounded, color: Colors.white, size: 18),
                label: Text("Sauvegarder dans le Coffre", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3D5A80),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSavedSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded, color: Colors.white),
            const SizedBox(width: 10),
            Text("Preuve sécurisée dans votre coffre.", style: GoogleFonts.poppins(color: Colors.white)),
          ],
        ),
        backgroundColor: const Color(0xFF3D5A80),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }

  String _formatDate(DateTime dt) =>
      "${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year} à ${dt.hour}h${dt.minute.toString().padLeft(2, '0')}";

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF3D5A80), Color(0xFF293241)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.shield_rounded, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 12),
                    Text("Coffre de Preuves", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  "Sécurisez vos preuves de harcèlement : captures d'écran, enregistrements audio ou documents. Ces fichiers sont essentiels pour tout signalement ou procédure légale.",
                  style: GoogleFonts.poppins(color: Colors.white.withOpacity(0.85), fontSize: 13, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Warning info box
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.amber.withOpacity(0.4)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline_rounded, color: Colors.amber, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Ne supprimez jamais les messages ou publications avant de les avoir documentés ici. Datez et décrivez chaque preuve avec précision.",
                    style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textDark, height: 1.4),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Add Proof Section
          Text("Ajouter une preuve", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textDark)),
          const SizedBox(height: 5),
          Text("Choisissez le type de preuve à sauvegarder :", style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textLight)),
          const SizedBox(height: 15),

          Row(
            children: [
              Expanded(child: _ProofTypeButton(
                icon: Icons.image_rounded,
                label: "Capture\nd'écran",
                color: const Color(0xFF4CAF50),
                onTap: () => _pickImage(ImageSource.gallery),
              )),
              const SizedBox(width: 12),
              Expanded(child: _ProofTypeButton(
                icon: Icons.camera_alt_rounded,
                label: "Prendre\nune photo",
                color: const Color(0xFF2196F3),
                onTap: () => _pickImage(ImageSource.camera),
              )),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _ProofTypeButton(
                icon: Icons.mic_rounded,
                label: "Fichier\nAudio",
                color: const Color(0xFFFF5722),
                onTap: () => _pickFile(ProofType.audio),
              )),
              const SizedBox(width: 12),
              Expanded(child: _ProofTypeButton(
                icon: Icons.description_rounded,
                label: "Document\n(PDF, DOC)",
                color: const Color(0xFF9C27B0),
                onTap: () => _pickFile(ProofType.document),
              )),
            ],
          ),

          // Proof List
          if (_proofs.isNotEmpty) ...[
            const SizedBox(height: 35),
            Row(
              children: [
                const Icon(Icons.lock_rounded, color: Color(0xFF3D5A80), size: 18),
                const SizedBox(width: 8),
                Text(
                  "Preuves sauvegardées (${_proofs.length})",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textDark),
                ),
              ],
            ),
            const SizedBox(height: 15),
            ..._proofs.map((proof) => _ProofCard(proof: proof, onDelete: () {
              setState(() => _proofs.remove(proof));
            })),
          ],

          if (_proofs.isEmpty) ...[
            const SizedBox(height: 30),
            Center(
              child: Column(
                children: [
                  Icon(Icons.folder_open_rounded, color: Colors.grey[300], size: 60),
                  const SizedBox(height: 10),
                  Text("Aucune preuve enregistrée", style: GoogleFonts.poppins(color: AppColors.textLight)),
                  Text("Utilisez les boutons ci-dessus pour ajouter votre première preuve.", textAlign: TextAlign.center, style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight)),
                ],
              ),
            ),
          ],
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PROOF TYPE BUTTON
// ─────────────────────────────────────────────────────────────────────────────
class _ProofTypeButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ProofTypeButton({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: color.withOpacity(0.08), blurRadius: 15, offset: const Offset(0, 6))],
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 10),
            Text(label, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textDark)),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PROOF CARD
// ─────────────────────────────────────────────────────────────────────────────
class _ProofCard extends StatelessWidget {
  final ProofItem proof;
  final VoidCallback onDelete;

  const _ProofCard({required this.proof, required this.onDelete});

  IconData get _typeIcon {
    switch (proof.type) {
      case ProofType.image: return Icons.image_rounded;
      case ProofType.audio: return Icons.mic_rounded;
      case ProofType.document: return Icons.description_rounded;
      default: return Icons.note_rounded;
    }
  }

  Color get _typeColor {
    switch (proof.type) {
      case ProofType.image: return const Color(0xFF4CAF50);
      case ProofType.audio: return const Color(0xFFFF5722);
      case ProofType.document: return const Color(0xFF9C27B0);
      default: return AppColors.accentPurple;
    }
  }

  String get _typeLabel {
    switch (proof.type) {
      case ProofType.image: return "Image";
      case ProofType.audio: return "Audio";
      case ProofType.document: return "Document";
      default: return "Note";
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isImage = proof.type == ProofType.image && proof.file != null;

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 5))],
        border: Border.all(color: _typeColor.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isImage)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Image.file(
                proof.file!,
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _typeColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(_typeIcon, color: _typeColor, size: 13),
                          const SizedBox(width: 5),
                          Text(_typeLabel, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: _typeColor)),
                        ],
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: onDelete,
                      child: Icon(Icons.delete_outline_rounded, color: Colors.red[300], size: 20),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(proof.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.textDark)),
                if (proof.description.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(proof.description, style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight, height: 1.4)),
                ],
                if (proof.fileName != null && proof.type != ProofType.image) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.attach_file_rounded, size: 13, color: AppColors.textLight),
                      const SizedBox(width: 4),
                      Text(proof.fileName!, style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textLight)),
                    ],
                  ),
                ],
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.access_time_rounded, size: 12, color: AppColors.textLight),
                    const SizedBox(width: 4),
                    Text("Sauvegardé le ${proof.date}", style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textLight)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// BOTTOM SHEET INPUT
// ─────────────────────────────────────────────────────────────────────────────
class _SheetInput extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final int maxLines;

  const _SheetInput({required this.controller, required this.hint, required this.icon, this.maxLines = 1});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.poppins(color: AppColors.textLight, fontSize: 13),
          prefixIcon: Icon(icon, color: AppColors.textLight, size: 19),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(15),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// AI SCANNER TEST WIDGET (unchanged)
// ─────────────────────────────────────────────────────────────────────────────
class _AIScannerTestWidget extends StatefulWidget {
  final EducationModule module;
  const _AIScannerTestWidget({required this.module});

  @override
  State<_AIScannerTestWidget> createState() => _AIScannerTestWidgetState();
}

class _AIScannerTestWidgetState extends State<_AIScannerTestWidget> {
  final _controller = TextEditingController();
  bool _isAnalyzing = false;
  Map<String, dynamic>? _result;

  static const _dangerousKeywords = [
    'haine', 'violence', 'tuer', 'mort', 'faux', 'arnaque', 'fake', 'mensonge',
    'harcèlement', 'insulte', 'idiot', 'stupide', 'nul',
  ];
  static const _warningKeywords = [
    'urgent', 'immédiatement', 'cliquez ici', 'gratuit', 'gagner', 'exclusif',
    'choquant', 'incroyable', 'vous ne croirez pas',
  ];

  Future<void> _analyzeText() async {
    if (_controller.text.trim().isEmpty) return;
    setState(() { _isAnalyzing = true; _result = null; });
    await Future.delayed(const Duration(seconds: 2));

    final text = _controller.text.toLowerCase();
    final hasDangerous = _dangerousKeywords.any((k) => text.contains(k));
    final hasWarning = _warningKeywords.any((k) => text.contains(k));

    setState(() {
      _isAnalyzing = false;
      if (hasDangerous) {
        _result = {
          'label': 'Contenu Dangereux',
          'message': "Notre IA a détecté des éléments de discours haineux, de violence ou de désinformation grave. Ce contenu ne respecte pas les règles de la communauté.",
          'color': Colors.red,
          'icon': Icons.dangerous_rounded,
          'confidence': '94%',
        };
      } else if (hasWarning) {
        _result = {
          'label': 'À Vérifier',
          'message': "Ce texte contient des patterns caractéristiques de contenus sensationnalistes ou de clickbait. Vérifiez les sources avant de partager.",
          'color': Colors.orange,
          'icon': Icons.warning_amber_rounded,
          'confidence': '72%',
        };
      } else {
        _result = {
          'label': 'Contenu Sain',
          'message': "Aucun élément suspect détecté. Ce texte semble respectueux, factuel et adapté à la communauté.",
          'color': Colors.green,
          'icon': Icons.check_circle_rounded,
          'confidence': '98%',
        };
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.accentPurple, AppColors.accentPurple.withOpacity(0.6)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.psychology_rounded, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 12),
                    Text("Analyseur IA de Contenu", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  widget.module.functionalTestDescription ?? "Soumettez un texte à notre modèle d'IA et observez comment il détecte les contenus potentiellement dangereux.",
                  style: GoogleFonts.poppins(color: Colors.white.withOpacity(0.85), fontSize: 13, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          Text("Texte à analyser", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textDark)),
          const SizedBox(height: 5),
          Text("Entrez un message, un commentaire ou une publication :", style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textLight)),
          const SizedBox(height: 15),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)],
            ),
            child: TextField(
              controller: _controller,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Ex: Cette information choquante va vous laisser sans voix...",
                hintStyle: GoogleFonts.poppins(color: AppColors.textLight, fontSize: 13),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(20),
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _isAnalyzing ? null : _analyzeText,
              icon: _isAnalyzing
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : const Icon(Icons.radar_rounded, color: Colors.white),
              label: Text(
                _isAnalyzing ? "Analyse en cours..." : "Lancer l'Analyse IA",
                style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentPurple,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
          ),
          if (_result != null) ...[
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: (_result!['color'] as Color).withOpacity(0.05),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: (_result!['color'] as Color).withOpacity(0.3), width: 2),
              ),
              child: Column(
                children: [
                  Icon(_result!['icon'], color: _result!['color'], size: 55),
                  const SizedBox(height: 10),
                  Text(_result!['label'], style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18, color: _result!['color'])),
                  const SizedBox(height: 5),
                  Text("Confiance de l'IA : ${_result!['confidence']}", style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight)),
                  const SizedBox(height: 15),
                  Text(_result!['message'], textAlign: TextAlign.center, style: GoogleFonts.poppins(color: AppColors.textDark, height: 1.5)),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
