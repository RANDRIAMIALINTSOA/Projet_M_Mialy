import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:file_picker/file_picker.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive.dart';
import 'user_vault_screen.dart'; // To access VaultProof and VaultProofType

class AddProofScreen extends StatefulWidget {
  const AddProofScreen({super.key});
  @override
  State<AddProofScreen> createState() => _AddProofScreenState();
}

class _AddProofScreenState extends State<AddProofScreen> with TickerProviderStateMixin {
  final List<VaultProof> _files = [];
  late AnimationController _dropAnim;
  bool _dropHover = false;
  
  // UI colors matching userspacevalide
  final _primary = AppColors.sidebarTop;
  final _textDark = AppColors.textDark;
  final _textLight = AppColors.textLight;

  @override
  void initState() {
    super.initState();
    _dropAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
  }

  @override
  void dispose() { _dropAnim.dispose(); super.dispose(); }

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1048576) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / 1048576).toStringAsFixed(1)} MB';
  }

  Future<void> _pickFiles({FileType type = FileType.any, List<String>? ext}) async {
    final result = await FilePicker.pickFiles(allowMultiple: true, type: type, allowedExtensions: ext);
    if (result == null || result.files.isEmpty) return;
    
    for (final f in result.files) {
      // Map FilePicker type to VaultProofType
      VaultProofType proofType = VaultProofType.document;
      final ext = f.extension?.toLowerCase() ?? '';
      if (['jpg', 'jpeg', 'png', 'gif', 'webp'].contains(ext)) proofType = VaultProofType.photo;
      if (['mp4', 'mov', 'avi'].contains(ext)) proofType = VaultProofType.photo; // treated as media
      if (['mp3', 'm4a', 'wav'].contains(ext)) proofType = VaultProofType.audio;
      
      final proof = VaultProof(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: f.name,
        description: 'Preuve ajoutée le ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
        type: proofType,
        addedAt: DateTime.now(),
        fileName: f.name,
        fileSize: _formatBytes(f.size),
      );
      
      setState(() => _files.insert(0, proof));
      _showSnack('${f.name} ajouté avec succès !');
    }
  }

  void _pickByType(String label) {
    switch (label) {
      case 'Image': _pickFiles(type: FileType.image); break;
      case 'Vidéo': _pickFiles(type: FileType.video); break;
      case 'Audio': _pickFiles(type: FileType.audio); break;
      case 'Doc': _pickFiles(type: FileType.custom, ext: ['pdf', 'doc', 'docx', 'txt', 'csv']); break;
    }
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      width: context.isMobile ? null : 400,
      content: Row(children: [
        const Icon(Icons.check_circle_rounded, color: Colors.white, size: 18), const SizedBox(width: 10),
        Flexible(child: Text(msg, style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600))),
      ]),
      backgroundColor: Colors.green[700], behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      duration: const Duration(seconds: 2),
    ));
  }

  void _removeFile(VaultProof f) {
    setState(() => _files.remove(f));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: context.pagePadding, 
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _buildBreadcrumb(),
        const SizedBox(height: 28),
        LayoutBuilder(builder: (ctx, c) {
          final wide = c.maxWidth > 860;
          if (wide) return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: 2, child: _buildLeft()), const SizedBox(width: 28), Expanded(flex: 3, child: _buildRight()),
          ]);
          return Column(children: [_buildLeft(), const SizedBox(height: 24), _buildRight()]);
        }),
      ])
    );
  }

  Widget _buildBreadcrumb() => Row(children: [
    InkWell(
      onTap: () => context.pop(), // Go back to vault screen
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.arrow_back_ios_rounded, size: 14, color: AppColors.textLight), const SizedBox(width: 4),
        Text("Coffre Numérique", style: GoogleFonts.inter(fontSize: 14, color: AppColors.textLight)),
      ])),
    const SizedBox(width: 8), Icon(Icons.chevron_right, size: 16, color: Colors.grey[300]), const SizedBox(width: 8),
    Text('Nouvelle Preuve', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _textDark)),
  ]);

  // ── LEFT ──
  Widget _buildLeft() => Container(
    padding: const EdgeInsets.all(28),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(24),
      image: const DecorationImage(
        image: AssetImage('assets/images/security.png'), 
        fit: BoxFit.cover, 
        colorFilter: ColorFilter.mode(Color(0xDD1A1A2E), BlendMode.darken)
      ),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SizedBox(height: 10),
      const Icon(Icons.shield_rounded, color: Colors.white, size: 42),
      const SizedBox(height: 16),
      Text('Sécuriser une preuve', style: GoogleFonts.outfit(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      Text('Déposez vos preuves numériques ici. Elles seront chiffrées de bout en bout et horodatées.', style: GoogleFonts.inter(color: Colors.white.withOpacity(0.88), fontSize: 14, height: 1.6)),
      const SizedBox(height: 28),
      _infoRow(Icons.lock_rounded, 'Chiffrement AES-256'),
      const SizedBox(height: 12),
      _infoRow(Icons.timer_rounded, 'Horodatage immuable certifié'),
      const SizedBox(height: 12),
      _infoRow(Icons.gavel_rounded, 'Valeur juridique préservée'),
      const SizedBox(height: 32),
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15), 
          borderRadius: BorderRadius.circular(16), 
          border: Border.all(color: Colors.white.withOpacity(0.2))
        ),
        child: Row(children: [
          const Icon(Icons.info_outline_rounded, color: Colors.white, size: 24),
          const SizedBox(width: 14),
          Expanded(child: Text("Les fichiers ajoutés sont immédiatement protégés dans votre espace personnel.", style: GoogleFonts.inter(color: Colors.white.withOpacity(0.9), fontSize: 13, height: 1.4))),
        ])
      ),
    ])
  );

  Widget _infoRow(IconData ic, String l) => Row(children: [
    Icon(ic, color: Colors.white.withOpacity(0.75), size: 17), const SizedBox(width: 10),
    Expanded(child: Text(l, style: GoogleFonts.inter(color: Colors.white.withOpacity(0.88), fontSize: 13))),
  ]);

  // ── RIGHT ──
  Widget _buildRight() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    // Drop zone
    MouseRegion(
      onEnter: (_) => setState(() { _dropHover = true; _dropAnim.forward(); }),
      onExit: (_) => setState(() { _dropHover = false; _dropAnim.reverse(); }),
      child: GestureDetector(
        onTap: () => _pickFiles(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250), width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 40),
          decoration: BoxDecoration(
            color: _dropHover ? _primary.withOpacity(0.04) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _dropHover ? _primary.withOpacity(0.5) : Colors.grey.withOpacity(0.25), width: 2),
          ),
          child: Column(children: [
            AnimatedBuilder(animation: _dropAnim, builder: (_, __) => Transform.scale(
              scale: 1.0 + 0.08 * _dropAnim.value,
              child: Icon(Icons.upload_file_rounded, size: 52, color: _dropHover ? _primary : Colors.grey[400]))),
            const SizedBox(height: 16),
            Text('Cliquez pour sélectionner des fichiers', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _dropHover ? _primary : _textDark)),
            const SizedBox(height: 6),
            Text('Images, vidéos, fichiers audio, documents', style: GoogleFonts.inter(fontSize: 14, color: _textLight)),
          ]),
        ),
      ),
    ),
    const SizedBox(height: 24),
    Text('Ou sélectionner par type :', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _textDark)),
    const SizedBox(height: 12),
    Row(children: [
      _typeBtn('Image', Icons.image_rounded, const Color(0xFF3B82F6)),
      const SizedBox(width: 12),
      _typeBtn('Vidéo', Icons.videocam_rounded, const Color(0xFFE53935)),
      const SizedBox(width: 12),
      _typeBtn('Audio', Icons.mic_rounded, const Color(0xFF00897B)),
      const SizedBox(width: 12),
      _typeBtn('Doc', Icons.description_rounded, const Color(0xFFF59E0B)),
    ]),
    
    if (_files.isNotEmpty) ...[
      const SizedBox(height: 32),
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text('Fichiers sélectionnés', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
        Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: _primary, borderRadius: BorderRadius.circular(20)),
          child: Text('${_files.length}', style: GoogleFonts.inter(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold))),
      ]),
      const SizedBox(height: 16),
      ..._files.map(_buildFileCard),
      
      const SizedBox(height: 24),
      SizedBox(width: double.infinity, child: ElevatedButton.icon(
        onPressed: () {
          // Return the selected files to the previous screen
          context.pop(_files);
        },
        icon: const Icon(Icons.lock_rounded, color: Colors.white),
        label: Text('Sauvegarder dans le coffre', style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
        style: ElevatedButton.styleFrom(backgroundColor: _primary, padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)), elevation: 0),
      )),
    ]
  ]);

  Widget _typeBtn(String label, IconData icon, Color c) => Expanded(child: InkWell(
    onTap: () => _pickByType(label), borderRadius: BorderRadius.circular(14),
    child: Container(padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(color: c.withOpacity(0.08), borderRadius: BorderRadius.circular(14), border: Border.all(color: c.withOpacity(0.2))),
      child: Column(children: [
        Icon(icon, color: c, size: 28), const SizedBox(height: 8),
        Text(label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: c)),
      ])),
  ));

  Widget _buildFileCard(VaultProof f) => Container(
    margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.grey.withOpacity(0.2)),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)]),
    child: Row(children: [
      Container(padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: f.type.color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
        child: Icon(f.type.icon, color: f.type.color, size: 24)),
      const SizedBox(width: 16),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(f.title, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: _textDark), maxLines: 1, overflow: TextOverflow.ellipsis),
        const SizedBox(height: 4),
        Row(children: [
          Icon(Icons.check_circle_rounded, size: 14, color: Colors.green[600]), const SizedBox(width: 4),
          Text('Prêt à sauvegarder', style: GoogleFonts.inter(fontSize: 12, color: Colors.green[600], fontWeight: FontWeight.w500)),
          const SizedBox(width: 12),
          Text(f.fileSize ?? '', style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
        ]),
      ])),
      IconButton(icon: const Icon(Icons.close_rounded, size: 20), color: Colors.red[400], onPressed: () => _removeFile(f)),
    ]),
  );
}
