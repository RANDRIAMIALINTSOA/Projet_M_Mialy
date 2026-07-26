import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:file_picker/file_picker.dart';
import '../../../../../core/utils/responsive.dart';
import '../edu_data.dart';
import '../education_content.dart';

class _ProofFile {
  final String name;
  final String size;
  final String ext;
  final DateTime addedAt;
  bool uploading;
  bool certified;
  _ProofFile({required this.name, required this.size, required this.ext, required this.addedAt, this.uploading = false, this.certified = false});
}

class ProofVaultView extends StatefulWidget {
  final ModuleData module;
  const ProofVaultView({super.key, required this.module});
  @override
  State<ProofVaultView> createState() => _ProofVaultViewState();
}

class _ProofVaultViewState extends State<ProofVaultView> with TickerProviderStateMixin {
  final List<_ProofFile> _files = [];
  late AnimationController _dropAnim;
  bool _dropHover = false;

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

  String _ext(String name) {
    final i = name.lastIndexOf('.');
    return i != -1 ? name.substring(i + 1).toLowerCase() : '';
  }

  Future<void> _pickFiles({FileType type = FileType.any, List<String>? ext}) async {
    final result = await FilePicker.pickFiles(allowMultiple: true, type: type, allowedExtensions: ext);
    if (result == null || result.files.isEmpty) return;
    for (final f in result.files) {
      final proof = _ProofFile(name: f.name, size: _formatBytes(f.size ?? 0), ext: _ext(f.name), addedAt: DateTime.now(), uploading: true);
      setState(() => _files.insert(0, proof));
      await Future.delayed(const Duration(milliseconds: 1400));
      if (!mounted) return;
      setState(() { proof.uploading = false; proof.certified = true; });
      _showSnack('${f.name} certifié et sécurisé !');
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
      content: Row(children: [
        const Icon(Icons.verified_rounded, color: Colors.white, size: 18), const SizedBox(width: 10),
        Flexible(child: Text(msg, style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600))),
      ]),
      backgroundColor: Colors.green[700], behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      duration: const Duration(seconds: 2),
    ));
  }

  void _removeFile(_ProofFile f) {
    showDialog(context: context, builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('Supprimer cette preuve ?', style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
      content: Text('\"${f.name}\" sera supprimée définitivement.', style: GoogleFonts.inter(color: kMuted)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Annuler', style: GoogleFonts.inter(color: kMuted))),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          onPressed: () { Navigator.pop(context); setState(() => _files.remove(f)); },
          child: Text('Supprimer', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600)),
        ),
      ],
    ));
  }

  void _viewFile(_ProofFile f) {
    showDialog(context: context, builder: (_) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(padding: const EdgeInsets.all(28), child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(height: 140, width: double.infinity,
          decoration: BoxDecoration(gradient: LinearGradient(colors: [_extColor(f.ext).withOpacity(0.15), _extColor(f.ext).withOpacity(0.05)]), borderRadius: BorderRadius.circular(16)),
          child: Center(child: Icon(_extIcon(f.ext), size: 64, color: _extColor(f.ext))),
        ),
        const SizedBox(height: 20),
        Text(f.name, style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold, color: kDark), textAlign: TextAlign.center),
        const SizedBox(height: 6),
        Text(f.size, style: GoogleFonts.inter(fontSize: 13, color: kMuted)),
        const SizedBox(height: 10),
        if (f.certified) Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(color: Colors.green.withOpacity(0.08), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.green.withOpacity(0.3))),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.verified_rounded, color: Colors.green, size: 15),
            const SizedBox(width: 6),
            Text('Certifié le ${f.addedAt.day}/${f.addedAt.month}/${f.addedAt.year} à ${f.addedAt.hour}h${f.addedAt.minute.toString().padLeft(2, '0')}', style: GoogleFonts.inter(fontSize: 12, color: Colors.green[700])),
          ])),
        const SizedBox(height: 20),
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Fermer', style: GoogleFonts.inter(color: kPrimary, fontWeight: FontWeight.w600))),
      ])),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        isMobile ? 16 : 36, 
        isMobile ? 16 : 32, 
        isMobile ? 16 : 60, 
        isMobile ? 16 : 60,
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _buildBreadcrumb(),
        const SizedBox(height: 20),
      LayoutBuilder(builder: (ctx, c) {
        final wide = c.maxWidth > 860;
        if (wide) return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(flex: 2, child: _buildLeft()), const SizedBox(width: 20), Expanded(flex: 3, child: _buildRight()),
        ]);
        return Column(children: [_buildLeft(), const SizedBox(height: 20), _buildRight()]);
      }),
    ]));
  }

  Widget _buildBreadcrumb() => Row(children: [
    InkWell(onTap: () => context.go('/userspace/education/module/${widget.module.id}'),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.arrow_back_ios_rounded, size: 14, color: kMuted), const SizedBox(width: 4),
        Text(widget.module.title, style: GoogleFonts.inter(fontSize: 14, color: kMuted)),
      ])),
    const SizedBox(width: 8), Icon(Icons.chevron_right, size: 16, color: Colors.grey[300]), const SizedBox(width: 8),
    Text('Coffre de Preuve', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: kDark)),
  ]);

  // ── LEFT ──
  Widget _buildLeft() => Container(
    padding: EdgeInsets.all(context.isMobile ? 20 : 28),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(context.cardRadius),
      image: const DecorationImage(image: AssetImage('assets/images/security.png'), fit: BoxFit.cover, colorFilter: ColorFilter.mode(Color(0xBB1A1A2E), BlendMode.darken)),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SizedBox(height: 10),
      const Icon(Icons.inventory_2_rounded, color: Colors.white, size: 36),
      const SizedBox(height: 14),
      Text('Coffre de Preuve', style: GoogleFonts.outfit(color: Colors.white, fontSize: context.isMobile ? 20 : 24, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Text('Déposez vos preuves numériques. Chaque fichier est horodaté et certifié.', style: GoogleFonts.inter(color: Colors.white.withOpacity(0.88), fontSize: context.isMobile ? 13 : 14, height: 1.6)),
      const SizedBox(height: 24),
      _infoRow(Icons.lock_rounded, 'Chiffrement AES-256'),
      const SizedBox(height: 10),
      _infoRow(Icons.timer_rounded, 'Horodatage immuable'),
      const SizedBox(height: 10),
      _infoRow(Icons.gavel_rounded, 'Valeur juridique préservée'),
      const SizedBox(height: 10),
      _infoRow(Icons.cloud_done_rounded, 'Stockage redondant'),
      const SizedBox(height: 20),
      Container(padding: EdgeInsets.all(context.isMobile ? 12 : 14),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(context.cardRadius), border: Border.all(color: Colors.white.withOpacity(0.2))),
        child: Row(children: [
          Text('${_files.where((f) => f.certified).length}', style: GoogleFonts.outfit(color: Colors.white, fontSize: context.isMobile ? 24 : 32, fontWeight: FontWeight.bold)),
          const SizedBox(width: 10),
          Text('preuve(s)\ncertifiée(s)', style: GoogleFonts.inter(color: Colors.white.withOpacity(0.9), fontSize: 12, height: 1.4)),
        ])),
    ]));

  Widget _infoRow(IconData ic, String l) => Row(children: [
    Icon(ic, color: Colors.white.withOpacity(0.75), size: 17), const SizedBox(width: 10),
    Expanded(child: Text(l, style: GoogleFonts.inter(color: Colors.white.withOpacity(0.88), fontSize: 13))),
  ]);

  // ── RIGHT ──
  Widget _buildRight() {
    final isMobile = context.isMobile;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      // Drop zone
      MouseRegion(
        onEnter: (_) => setState(() { _dropHover = true; _dropAnim.forward(); }),
        onExit: (_) => setState(() { _dropHover = false; _dropAnim.reverse(); }),
        child: GestureDetector(
          onTap: () => _pickFiles(),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250), width: double.infinity, padding: EdgeInsets.symmetric(vertical: isMobile ? 28 : 36),
            decoration: BoxDecoration(
              color: _dropHover ? kPrimary.withOpacity(0.04) : Colors.grey[50],
              borderRadius: BorderRadius.circular(context.cardRadius),
              border: Border.all(color: _dropHover ? kPrimary.withOpacity(0.5) : Colors.grey.withOpacity(0.25), width: 2),
            ),
            child: Column(children: [
              AnimatedBuilder(animation: _dropAnim, builder: (_, __) => Transform.scale(
                scale: 1.0 + 0.08 * _dropAnim.value,
                child: Icon(Icons.upload_file_rounded, size: isMobile ? 40 : 48, color: _dropHover ? kPrimary : Colors.grey[400]))),
              const SizedBox(height: 12),
              Text('Cliquez pour sélectionner des fichiers', style: GoogleFonts.outfit(fontSize: isMobile ? 16 : 17, fontWeight: FontWeight.bold, color: _dropHover ? kPrimary : kDark)),
              const SizedBox(height: 4),
              Text('Images, vidéos, fichiers audio, documents', style: GoogleFonts.inter(fontSize: isMobile ? 12 : 13, color: kMuted)),
            ]),
          ),
        ),
      ),
      const SizedBox(height: 16),
      Text('Ajouter par type :', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: kMuted)),
      const SizedBox(height: 10),
      Row(children: [
        _typeBtn('Image', Icons.image_rounded, const Color(0xFF3B82F6)),
        const SizedBox(width: 8),
        _typeBtn('Vidéo', Icons.videocam_rounded, const Color(0xFFE53935)),
        const SizedBox(width: 8),
        _typeBtn('Audio', Icons.mic_rounded, const Color(0xFF00897B)),
        const SizedBox(width: 8),
        _typeBtn('Doc', Icons.description_rounded, const Color(0xFFF59E0B)),
      ]),
      const SizedBox(height: 20),
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text('Pièces jointes', style: GoogleFonts.outfit(fontSize: isMobile ? 16 : 18, fontWeight: FontWeight.bold, color: kDark)),
        if (_files.isNotEmpty) Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: kPrimary, borderRadius: BorderRadius.circular(20)),
          child: Text('${_files.length}', style: GoogleFonts.inter(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold))),
      ]),
      const SizedBox(height: 12),
    if (_files.isEmpty) Container(width: double.infinity, padding: EdgeInsets.symmetric(vertical: isMobile ? 40 : 60),
      decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(16)),
      child: Column(children: [
        Icon(Icons.folder_open_rounded, size: isMobile ? 40 : 52, color: Colors.grey[300]),
        const SizedBox(height: 12),
        Text('Aucune preuve ajoutée', style: GoogleFonts.outfit(fontSize: isMobile ? 14 : 16, color: Colors.grey[400], fontWeight: FontWeight.bold)),
      ])),
    ..._files.map(_buildFileCard),
    if (_files.any((f) => f.certified)) ...[
      const SizedBox(height: 24),
      SizedBox(width: double.infinity, child: ElevatedButton.icon(
        onPressed: () => _showSubmit(),
        icon: const Icon(Icons.send_rounded, color: Colors.white),
        label: Text('Soumettre les preuves', style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white)),
        style: ElevatedButton.styleFrom(backgroundColor: kPrimary, padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)), elevation: 0),
      )),
    ],
  ]);
  }

  Widget _typeBtn(String label, IconData icon, Color c) => Expanded(child: InkWell(
    onTap: () => _pickByType(label), borderRadius: BorderRadius.circular(14),
    child: Container(padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(color: c.withOpacity(0.08), borderRadius: BorderRadius.circular(14), border: Border.all(color: c.withOpacity(0.25))),
      child: Column(children: [
        Icon(icon, color: c, size: 24), const SizedBox(height: 6),
        Text(label, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: c)),
      ])),
  ));

  Widget _buildFileCard(_ProofFile f) => Container(
    margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
      border: Border.all(color: f.certified ? Colors.green.withOpacity(0.25) : Colors.grey.withOpacity(0.15)),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)]),
    child: Row(children: [
      Container(padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: _extColor(f.ext).withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
        child: Icon(_extIcon(f.ext), color: _extColor(f.ext), size: 24)),
      const SizedBox(width: 14),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(f.name, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: kDark), maxLines: 1, overflow: TextOverflow.ellipsis),
        const SizedBox(height: 4),
        if (f.uploading) Row(children: [
          SizedBox(width: 100, height: 4, child: ClipRRect(borderRadius: BorderRadius.circular(2), child: const LinearProgressIndicator(color: kPrimary))),
          const SizedBox(width: 8), Text('Sécurisation...', style: GoogleFonts.inter(fontSize: 11, color: kMuted)),
        ]) else Row(children: [
          Icon(Icons.verified_rounded, size: 13, color: Colors.green), const SizedBox(width: 4),
          Text('Certifiée', style: GoogleFonts.inter(fontSize: 12, color: Colors.green)),
          const SizedBox(width: 10),
          Text(f.size, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[400])),
        ]),
      ])),
      if (!f.uploading) Row(children: [
        IconButton(icon: const Icon(Icons.visibility_rounded, size: 18), color: kMuted, onPressed: () => _viewFile(f)),
        IconButton(icon: const Icon(Icons.delete_outline_rounded, size: 18), color: Colors.red[300], onPressed: () => _removeFile(f)),
      ]) else const Padding(padding: EdgeInsets.symmetric(horizontal: 12),
        child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: kPrimary))),
    ]),
  );

  void _showSubmit() {
    final count = _files.where((f) => f.certified).length;
    showDialog(context: context, barrierDismissible: false, builder: (_) => _SubmitDialog(module: widget.module, count: count));
  }

  Color _extColor(String ext) {
    if (['jpg', 'jpeg', 'png', 'gif', 'webp', 'bmp'].contains(ext)) return const Color(0xFF3B82F6);
    if (['mp4', 'mov', 'avi', 'mkv', 'webm'].contains(ext)) return const Color(0xFFE53935);
    if (['mp3', 'm4a', 'wav', 'aac', 'ogg'].contains(ext)) return const Color(0xFF00897B);
    return const Color(0xFFF59E0B);
  }

  IconData _extIcon(String ext) {
    if (['jpg', 'jpeg', 'png', 'gif', 'webp', 'bmp'].contains(ext)) return Icons.image_rounded;
    if (['mp4', 'mov', 'avi', 'mkv', 'webm'].contains(ext)) return Icons.videocam_rounded;
    if (['mp3', 'm4a', 'wav', 'aac', 'ogg'].contains(ext)) return Icons.audiotrack_rounded;
    return Icons.description_rounded;
  }
}

// ─── Submit Dialog ───────────────────────────────────────────────────────────
class _SubmitDialog extends StatefulWidget {
  final ModuleData module;
  final int count;
  const _SubmitDialog({required this.module, required this.count});
  @override
  State<_SubmitDialog> createState() => _SubmitDialogState();
}

class _SubmitDialogState extends State<_SubmitDialog> with SingleTickerProviderStateMixin {
  int _step = 0;
  late AnimationController _anim;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _scale = CurvedAnimation(parent: _anim, curve: Curves.elasticOut);
    Future.delayed(const Duration(milliseconds: 2200), () { if (mounted) { setState(() => _step = 1); _anim.forward(); } });
  }

  @override
  void dispose() { _anim.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final date = '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}';
    final time = '${now.hour.toString().padLeft(2, '0')}h${now.minute.toString().padLeft(2, '0')}';
    final hash = 'SW-${now.millisecondsSinceEpoch.toRadixString(16).toUpperCase().substring(0, 10)}';

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Padding(padding: const EdgeInsets.all(32),
          child: _step == 0 ? Column(mainAxisSize: MainAxisSize.min, children: [
            const SizedBox(height: 12),
            Stack(alignment: Alignment.center, children: [
              SizedBox(width: 64, height: 64, child: CircularProgressIndicator(strokeWidth: 3, color: kPrimary.withOpacity(0.7))),
              const Icon(Icons.shield_rounded, color: kPrimary, size: 28),
            ]),
            const SizedBox(height: 28),
            Text('Sécurisation en cours...', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: kDark)),
            const SizedBox(height: 8),
            Text('Chiffrement et certification de ${widget.count} fichier(s).', style: GoogleFonts.inter(fontSize: 14, color: kMuted), textAlign: TextAlign.center),
            const SizedBox(height: 12),
          ]) : Column(mainAxisSize: MainAxisSize.min, children: [
            // Success icon
            ScaleTransition(scale: _scale, child: Container(width: 88, height: 88,
              decoration: BoxDecoration(shape: BoxShape.circle,
                gradient: LinearGradient(colors: [Colors.green.withOpacity(0.15), Colors.green.withOpacity(0.05)]),
                border: Border.all(color: Colors.green.withOpacity(0.3), width: 2)),
              child: const Icon(Icons.verified_user_rounded, color: Colors.green, size: 44))),
            const SizedBox(height: 20),
            Text('Preuves soumises !', style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green[700]!)),
            const SizedBox(height: 6),
            Text('${widget.count} fichier(s) certifié(s) avec succès.', style: GoogleFonts.inter(fontSize: 14, color: kMuted)),
            const SizedBox(height: 24),
            // Receipt
            Container(width: double.infinity, padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.withOpacity(0.15))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Reçu de dépôt', style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.bold, color: kDark)),
                const SizedBox(height: 12),
                _receiptRow(Icons.calendar_today_rounded, 'Date', '$date à $time'),
                _receiptRow(Icons.fingerprint_rounded, 'Empreinte', hash),
                _receiptRow(Icons.numbers_rounded, 'Fichiers', '${widget.count} pièce(s)'),
                _receiptRow(Icons.lock_rounded, 'Statut', 'Certifié & Inaltérable'),
              ])),
            const SizedBox(height: 24),
            SizedBox(width: double.infinity, child: ElevatedButton(
              onPressed: () { Navigator.pop(context); context.go('/userspace/education/module/${widget.module.id}'); },
              style: ElevatedButton.styleFrom(backgroundColor: kPrimary, padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)), elevation: 0),
              child: Text('Continuer le module →', style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white)),
            )),
          ]),
        ),
      ),
    );
  }

  Widget _receiptRow(IconData ic, String label, String value) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(children: [
      Icon(ic, size: 15, color: kMuted), const SizedBox(width: 8),
      Text('$label :', style: GoogleFonts.inter(fontSize: 13, color: kMuted)), const Spacer(),
      Text(value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: kDark)),
    ]),
  );
}
