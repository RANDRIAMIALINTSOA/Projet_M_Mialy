import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as p;
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive.dart';

const _primary = AppColors.sidebarTop;
const _primaryLight = AppColors.sidebarBottom;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;
const _bgColor = AppColors.scaffoldBackground;
const _cardColor = AppColors.cardBackground;
const _success = Color(0xFF10B981);
const _error = Color(0xFFEF4444);

// ─────────────────────────────────────────────────────────────────────────────
// MODEL
// ─────────────────────────────────────────────────────────────────────────────
enum VaultProofType { screenshot, photo, audio, document }

class VaultProof {
  final String id;
  final String title;
  final String description;
  final VaultProofType type;
  final DateTime addedAt;
  final File? file;
  final String? fileName;
  final String? fileSize;
  bool isFlagged;

  VaultProof({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.addedAt,
    this.file,
    this.fileName,
    this.fileSize,
    this.isFlagged = false,
  });
}

extension VaultProofExt on VaultProofType {
  String get label {
    switch (this) {
      case VaultProofType.screenshot: return "Capture d'écran";
      case VaultProofType.photo: return "Photo";
      case VaultProofType.audio: return "Audio";
      case VaultProofType.document: return "Document";
    }
  }

  IconData get icon {
    switch (this) {
      case VaultProofType.screenshot: return Icons.screenshot_monitor_rounded;
      case VaultProofType.photo: return Icons.camera_alt_rounded;
      case VaultProofType.audio: return Icons.mic_rounded;
      case VaultProofType.document: return Icons.description_rounded;
    }
  }

  Color get color {
    switch (this) {
      case VaultProofType.screenshot: return const Color(0xFF1565C0);
      case VaultProofType.photo: return const Color(0xFF2E7D32);
      case VaultProofType.audio: return const Color(0xFF0EA5E9);
      case VaultProofType.document: return const Color(0xFF4F46E5);
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// MAIN SCREEN
// ─────────────────────────────────────────────────────────────────────────────
class UserVaultScreen extends StatefulWidget {
  const UserVaultScreen({super.key});

  @override
  State<UserVaultScreen> createState() => _UserVaultScreenState();
}

class _UserVaultScreenState extends State<UserVaultScreen> with SingleTickerProviderStateMixin {
  bool _isUnlocked = false;
  final TextEditingController _pinController = TextEditingController();
  bool _pinError = false;

  final List<VaultProof> _proofs = [];
  int _selectedFilterIndex = 0;
  
  late AnimationController _pageAnimController;
  final _imagePicker = ImagePicker();

  final List<VaultProofType?> _filters = [
    null,
    VaultProofType.screenshot,
    VaultProofType.photo,
    VaultProofType.audio,
    VaultProofType.document,
  ];
  
  final List<String> _filterLabels = ["Tout", "Captures", "Photos", "Audio", "Documents"];

  @override
  void initState() {
    super.initState();
    _pageAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
    
    // Add dummy proofs to demonstrate the UI
    _proofs.addAll([
      VaultProof(
        id: '1',
        title: 'Capture WhatsApp',
        description: 'Menaces reçues le 12 mai à 14h30 de la part d\'un compte anonyme',
        type: VaultProofType.screenshot,
        addedAt: DateTime.now().subtract(const Duration(days: 2)),
        isFlagged: true,
      ),
      VaultProof(
        id: '2',
        title: 'Note vocale diffamatoire',
        description: 'Audio transféré sur le groupe de classe mentionnant mon nom',
        type: VaultProofType.audio,
        addedAt: DateTime.now().subtract(const Duration(days: 5)),
        fileSize: '1.2 Mo',
        fileName: 'audio_1452.m4a',
      ),
      VaultProof(
        id: '3',
        title: 'Signalement Instagram',
        description: 'Copie PDF du rapport de harcèlement envoyé au support',
        type: VaultProofType.document,
        addedAt: DateTime.now().subtract(const Duration(days: 10)),
        fileSize: '340 Ko',
        fileName: 'rapport_insta.pdf',
      ),
    ]);
  }

  @override
  void dispose() {
    _pageAnimController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  List<VaultProof> _filteredProofs() {
    if (_selectedFilterIndex == 0) return _proofs;
    return _proofs.where((p) => p.type == _filters[_selectedFilterIndex]).toList();
  }

  String _formatDate(DateTime dt) =>
      "${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year} ${dt.hour}h${dt.minute.toString().padLeft(2, '0')}";

  Future<void> _navigateToAddProofScreen() async {
    final result = await context.push<List<VaultProof>>('/userspacevalide/coffre/addvault');
    if (result != null && result.isNotEmpty) {
      setState(() {
        _proofs.insertAll(0, result);
      });
    }
  }

  void _showProofDetails(VaultProof p) {
    showDialog(context: context, builder: (_) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: Padding(padding: const EdgeInsets.all(28), child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: p.type.color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
              child: Icon(p.type.icon, color: p.type.color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(child: Text(p.title, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: _textDark))),
            IconButton(icon: const Icon(Icons.close_rounded), onPressed: () => Navigator.pop(context)),
          ]),
          const SizedBox(height: 16),
          if ((p.type == VaultProofType.screenshot || p.type == VaultProofType.photo) && p.file != null)
            ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.file(p.file!, width: double.infinity, height: 200, fit: BoxFit.contain)),
          if ((p.type == VaultProofType.screenshot || p.type == VaultProofType.photo) && p.file != null)
            const SizedBox(height: 20),
          Text("Description", style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 14, color: _textDark)),
          const SizedBox(height: 8),
          Text(p.description.isEmpty ? "Aucune description fournie." : p.description, style: GoogleFonts.inter(fontSize: 14, color: _textLight)),
          const SizedBox(height: 24),
          Row(children: [
            const Icon(Icons.access_time_rounded, size: 16, color: _textLight),
            const SizedBox(width: 8),
            Text("Ajouté le ${_formatDate(p.addedAt)}", style: GoogleFonts.inter(fontSize: 13, color: _textLight)),
          ]),
          if (p.fileSize != null || p.fileName != null) ...[
            const SizedBox(height: 12),
            Row(children: [
              if (p.fileName != null) ...[
                const Icon(Icons.attach_file_rounded, size: 16, color: _textLight),
                const SizedBox(width: 8),
                Expanded(child: Text(p.fileName!, style: GoogleFonts.inter(fontSize: 13, color: _textLight), overflow: TextOverflow.ellipsis)),
              ],
              if (p.fileSize != null) ...[
                const SizedBox(width: 16),
                const Icon(Icons.folder_rounded, size: 16, color: _textLight),
                const SizedBox(width: 8),
                Text(p.fileSize!, style: GoogleFonts.inter(fontSize: 13, color: _textLight)),
              ],
            ]),
          ],
          const SizedBox(height: 24),
          Center(
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: _primary,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: Text("Fermer", style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: Colors.white)),
            ),
          ),
        ])),
      ),
    ));
  }

  String _fileSizeLabel(File file) {
    final bytes = file.lengthSync();
    if (bytes < 1024) return "$bytes o";
    if (bytes < 1024 * 1024) return "${(bytes / 1024).toStringAsFixed(1)} Ko";
    return "${(bytes / (1024 * 1024)).toStringAsFixed(1)} Mo";
  }

  Future<void> _addScreenshot() async {
    final XFile? image = await _imagePicker.pickImage(source: ImageSource.gallery, imageQuality: 85);
    if (image == null) return;
    if (mounted) _showAddProofSheet(File(image.path), VaultProofType.screenshot, p.basename(image.path));
  }

  Future<void> _addPhoto() async {
    final XFile? image = await _imagePicker.pickImage(source: ImageSource.camera, imageQuality: 85);
    if (image == null) return;
    if (mounted) _showAddProofSheet(File(image.path), VaultProofType.photo, p.basename(image.path));
  }

  Future<void> _addAudio() async {
    final result = await FilePicker.pickFiles(type: FileType.audio);
    if (result == null || result.files.single.path == null) return;
    final file = File(result.files.single.path!);
    if (mounted) _showAddProofSheet(file, VaultProofType.audio, result.files.single.name);
  }

  Future<void> _addDocument() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'txt', 'odt', 'png', 'jpg'],
    );
    if (result == null || result.files.single.path == null) return;
    final file = File(result.files.single.path!);
    if (mounted) _showAddProofSheet(file, VaultProofType.document, result.files.single.name);
  }

  void _showAddProofSheet(File file, VaultProofType type, String fileName) {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: _cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.only(
            left: 25, right: 25, top: 25,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 30,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)),
              )),
              const SizedBox(height: 20),
              Row(children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: type.color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                  child: Icon(type.icon, color: type.color, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text("Documenter la preuve", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16, color: _textDark)),
                  Text(fileName, style: GoogleFonts.inter(fontSize: 11, color: _textLight), overflow: TextOverflow.ellipsis),
                ])),
              ]),
              const SizedBox(height: 20),
              _buildSheetInput(titleCtrl, "Titre de la preuve *", Icons.title_rounded),
              const SizedBox(height: 12),
              _buildSheetInput(descCtrl, "Contexte, date de l'incident, personnes impliquées...", Icons.notes_rounded, maxLines: 4),
              const SizedBox(height: 10),
              Text(
                "💡 Soyez précis : notez la date de l'incident, la plateforme (Instagram, WhatsApp...)\net le nom de l'auteur si vous le connaissez.",
                style: GoogleFonts.inter(fontSize: 11, color: _textLight, height: 1.5),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    if (titleCtrl.text.trim().isEmpty) return;
                    final proof = VaultProof(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      title: titleCtrl.text.trim(),
                      description: descCtrl.text.trim(),
                      type: type,
                      addedAt: DateTime.now(),
                      file: file,
                      fileName: fileName,
                      fileSize: _fileSizeLabel(file),
                    );
                    setState(() => _proofs.insert(0, proof));
                    Navigator.pop(ctx);
                    _showSuccessSnackbar(type);
                  },
                  icon: const Icon(Icons.lock_rounded, color: _cardColor, size: 18),
                  label: Text("Sauvegarder dans le Coffre", style: GoogleFonts.inter(color: _cardColor, fontWeight: FontWeight.w600)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSheetInput(TextEditingController ctrl, String hint, IconData icon, {int maxLines = 1}) {
    return Container(
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: TextField(
        controller: ctrl,
        maxLines: maxLines,
        style: GoogleFonts.inter(fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.inter(color: _textLight, fontSize: 13),
          prefixIcon: Padding(padding: EdgeInsets.only(top: maxLines > 1 ? 12 : 0), child: Icon(icon, color: _textLight, size: 19)),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
        ),
      ),
    );
  }

  void _showSuccessSnackbar(VaultProofType type) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(children: [
          const Icon(Icons.check_circle_rounded, color: Colors.white),
          const SizedBox(width: 10),
          Text("${type.label} ajoutée au coffre.", style: GoogleFonts.inter(color: Colors.white)),
        ]),
        backgroundColor: _success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  void _showDeleteConfirm(VaultProof proof) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text("Supprimer cette preuve ?", style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        content: Text("Cette action est irréversible. La preuve \"${proof.title}\" sera définitivement supprimée du coffre.", style: GoogleFonts.inter()),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Annuler", style: GoogleFonts.inter(color: _textLight))),
          ElevatedButton(
            onPressed: () {
              setState(() => _proofs.remove(proof));
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text("Supprimer", style: GoogleFonts.inter(color: _cardColor, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
  
  void _showAddBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: _cardColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)))),
            const SizedBox(height: 24),
            Text("Ajouter une preuve", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 20, color: _textDark)),
            const SizedBox(height: 8),
            Text("Quel type de preuve souhaitez-vous documenter ?", style: GoogleFonts.inter(fontSize: 14, color: _textLight)),
            const SizedBox(height: 24),
            _VaultOptionTile(icon: Icons.screenshot_monitor_rounded, label: "Capture d'écran (galerie)", sublabel: "Message, commentaire, publication...", color: const Color(0xFF1565C0), onTap: () { Navigator.pop(ctx); _addScreenshot(); }),
            _VaultOptionTile(icon: Icons.camera_alt_rounded, label: "Prendre une photo", sublabel: "Affiche, courrier, écran physique...", color: const Color(0xFF2E7D32), onTap: () { Navigator.pop(ctx); _addPhoto(); }),
            _VaultOptionTile(icon: Icons.mic_rounded, label: "Fichier audio", sublabel: "Voix, vocal WhatsApp, enregistrement...", color: const Color(0xFFE65100), onTap: () { Navigator.pop(ctx); _addAudio(); }),
            _VaultOptionTile(icon: Icons.description_rounded, label: "Document", sublabel: "PDF, courrier numérique, rapport...", color: const Color(0xFF4F46E5), onTap: () { Navigator.pop(ctx); _addDocument(); }),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(opacity: animation, child: child);
        },
        child: _isUnlocked ? _buildVaultContent() : _buildPinScreen(),
      ),
    );
  }

  Widget _buildPinScreen() {
    final isMobile = MediaQuery.of(context).size.width < 600;
    return Center(
      key: const ValueKey("pin_screen"),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 24 : 32),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 460),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 32, vertical: isMobile ? 36 : 48),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(isMobile ? 24 : 32),
              boxShadow: [
                BoxShadow(color: _primary.withOpacity(0.08), blurRadius: 40, offset: const Offset(0, 20)),
              ],
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(isMobile ? 16 : 20),
                  decoration: BoxDecoration(
                    color: _primary.withOpacity(0.08),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.lock_rounded, size: isMobile ? 40 : 48, color: _primary),
                ),
                const SizedBox(height: 24),
                Text("Coffre Sécurisé", style: GoogleFonts.outfit(fontSize: isMobile ? 22 : 28, fontWeight: FontWeight.bold, color: _textDark)),
                const SizedBox(height: 10),
                Text("Veuillez saisir votre code PIN pour accéder à vos preuves numériques.", 
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(color: _textLight, fontSize: isMobile ? 13 : 14, height: 1.5)),
                const SizedBox(height: 32),
            
            // Pin boxes
            Stack(
              alignment: Alignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(6, (index) {
                    final text = _pinController.text;
                    final isFilled = index < text.length;
                    final isActive = index == text.length && !_pinError;
                    
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      width: isMobile ? 40 : 48,
                      height: isMobile ? 48 : 56,
                      margin: EdgeInsets.only(right: index == 5 ? 0 : (isMobile ? 8 : 12)),
                      decoration: BoxDecoration(
                        color: _pinError ? Colors.red.withOpacity(0.05) : (isFilled ? _primary.withOpacity(0.05) : _bgColor),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _pinError 
                            ? Colors.red.withOpacity(0.5) 
                            : (isActive ? _primary : Colors.grey.withOpacity(0.15)),
                          width: isActive ? 2 : 1,
                        ),
                      ),
                      child: Center(
                        child: isFilled
                            ? Icon(Icons.circle, size: isMobile ? 12 : 14, color: _primary)
                            : null,
                      ),
                    );
                  }),
                ),
                Positioned.fill(
                  child: TextField(
                    autofocus: true,
                    controller: _pinController,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    showCursor: false,
                    style: const TextStyle(color: Colors.transparent),
                    decoration: const InputDecoration(
                      counterText: "",
                      border: InputBorder.none,
                      filled: false,
                    ),
                    onChanged: (val) {
                      setState(() { _pinError = false; });
                      if (val.length == 6) {
                        if (val == "098765") {
                          setState(() => _isUnlocked = true);
                        } else {
                          setState(() {
                            _pinError = true;
                            _pinController.clear();
                          });
                        }
                      }
                    },
                  ),
                ),
              ],
            ),
            if (_pinError) ...[
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline_rounded, color: Colors.red, size: 18),
                  const SizedBox(width: 8),
                  Text("Code PIN incorrect", style: GoogleFonts.inter(color: Colors.red, fontWeight: FontWeight.w600, fontSize: 14)),
                ],
              ),
            ] else const SizedBox(height: 42),
          ],
        ),
      ),
    ),
  ),
    );
  }

  Widget _buildVaultContent() {
    return AnimatedBuilder(
      key: const ValueKey("vault_content"),
      animation: _pageAnimController,
        builder: (context, child) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: _pageAnimController, curve: Curves.easeOut),
            child: SlideTransition(
              position: Tween<Offset>(begin: const Offset(0, 0.05), end: Offset.zero)
                  .animate(CurvedAnimation(parent: _pageAnimController, curve: Curves.easeOut)),
              child: child,
            ),
          );
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.all(context.isMobile ? 16 : 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Responsive
              LayoutBuilder(builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 600;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.all(isMobile ? 10 : 12),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [_primary, _primaryLight]),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.shield_rounded, color: _cardColor, size: isMobile ? 22 : 28),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Coffre Numérique', style: GoogleFonts.outfit(fontSize: isMobile ? 20 : 28, fontWeight: FontWeight.bold, color: _textDark)),
                              if (!isMobile)
                                Text('Vos preuves sont chiffrées, horodatées et sécurisées', style: GoogleFonts.inter(fontSize: 14, color: _textLight)),
                            ],
                          ),
                        ),
                        if (!isMobile)
                          ElevatedButton.icon(
                            onPressed: _navigateToAddProofScreen,
                            icon: const Icon(Icons.add_rounded, size: 18),
                            label: Text("Nouvelle Preuve", style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              elevation: 0,
                            ),
                          ),
                      ],
                    ),
                    if (isMobile) ...[
                      const SizedBox(height: 8),
                      Text('Vos preuves sont chiffrées, horodatées et sécurisées', style: GoogleFonts.inter(fontSize: 13, color: _textLight)),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _navigateToAddProofScreen,
                          icon: const Icon(Icons.add_rounded, size: 18),
                          label: Text("Nouvelle Preuve", style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            elevation: 0,
                          ),
                        ),
                      ),
                    ],
                  ],
                );
              }),
              
              const SizedBox(height: 32),
              
              // Stats Row
              LayoutBuilder(builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 600;
                if (isMobile) {
                  return Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: _buildStatCard("Total", _proofs.length.toString(), Icons.folder_zip_rounded, const Color(0xFF1565C0))),
                          const SizedBox(width: 12),
                          Expanded(child: _buildStatCard("Signalés", _proofs.where((p) => p.isFlagged).length.toString(), Icons.flag_rounded, Colors.red)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(child: _buildStatCard("Images", _proofs.where((p) => p.type == VaultProofType.photo || p.type == VaultProofType.screenshot).length.toString(), Icons.image_rounded, Colors.green)),
                          const SizedBox(width: 12),
                          Expanded(child: _buildStatCard("Audios", _proofs.where((p) => p.type == VaultProofType.audio).length.toString(), Icons.mic_rounded, const Color(0xFFE65100))),
                        ]
                      )
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(child: _buildStatCard("Total", _proofs.length.toString(), Icons.folder_zip_rounded, const Color(0xFF1565C0))),
                    const SizedBox(width: 16),
                    Expanded(child: _buildStatCard("Signalés", _proofs.where((p) => p.isFlagged).length.toString(), Icons.flag_rounded, Colors.red)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildStatCard("Images", _proofs.where((p) => p.type == VaultProofType.photo || p.type == VaultProofType.screenshot).length.toString(), Icons.image_rounded, Colors.green)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildStatCard("Audios", _proofs.where((p) => p.type == VaultProofType.audio).length.toString(), Icons.mic_rounded, const Color(0xFFE65100))),
                  ],
                );
              }),
              
              const SizedBox(height: 32),
              
              // Filters
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _filters.length,
                  itemBuilder: (ctx, i) {
                    final isSelected = _selectedFilterIndex == i;
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: ChoiceChip(
                        label: Text(_filterLabels[i], style: GoogleFonts.inter(fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500)),
                        selected: isSelected,
                        onSelected: (val) => setState(() => _selectedFilterIndex = i),
                        selectedColor: _primary,
                        backgroundColor: _cardColor,
                        side: BorderSide(color: isSelected ? _primary : Colors.grey.withOpacity(0.2)),
                        labelStyle: TextStyle(color: isSelected ? Colors.white : _textLight),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                    );
                  }
                )
              ),
              
              const SizedBox(height: 24),
              
              // Proofs Grid
              _buildProofsGrid(),
            ],
          ),
        ),
      );
  }
  
  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    final isMobile = context.isMobile;
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(isMobile ? 14 : 20),
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(isMobile ? 14 : 20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 5))],
          border: Border.all(color: Colors.grey.withOpacity(0.05)),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(isMobile ? 10 : 12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: isMobile ? 20 : 24),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.inter(fontSize: isMobile ? 12 : 14, color: _textLight, fontWeight: FontWeight.w500)),
                Text(value, style: GoogleFonts.outfit(fontSize: isMobile ? 18 : 24, fontWeight: FontWeight.bold, color: _textDark)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProofsGrid() {
    final filtered = _filteredProofs();
    if (filtered.isEmpty) return _buildEmptyState();

    return LayoutBuilder(builder: (context, constraints) {
      int cols = constraints.maxWidth > 1100 ? 3 : (constraints.maxWidth > 700 ? 2 : 1);
      double width = (constraints.maxWidth - (20 * (cols - 1))) / cols;
      
      return Wrap(
        spacing: 20,
        runSpacing: 20,
        children: filtered.map((p) => SizedBox(
          width: width,
          child: _AnimatedProofCard(
            proof: p,
            index: filtered.indexOf(p),
            formatDate: _formatDate,
            onDelete: () => _showDeleteConfirm(p),
            onFlag: () => setState(() => p.isFlagged = !p.isFlagged),
            onTap: () => _showProofDetails(p),
          )
        )).toList(),
      );
    });
  }
  
  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 60),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.2), style: BorderStyle.solid),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: _primary.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.folder_open_rounded, size: 60, color: _primary),
          ),
          const SizedBox(height: 24),
          Text("Aucune preuve trouvée", style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: _textDark)),
          const SizedBox(height: 12),
          Text("Ajoutez des captures d'écran, photos ou mémos vocaux\npour conserver vos preuves en toute sécurité.", 
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(fontSize: 15, color: _textLight)
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _navigateToAddProofScreen,
            icon: const Icon(Icons.add_rounded, size: 18),
            label: Text("Ajouter une preuve", style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
            style: ElevatedButton.styleFrom(
               backgroundColor: _cardColor,
               foregroundColor: _primary,
               side: const BorderSide(color: _primary),
               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
               elevation: 0,
            ),
          )
        ]
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// VAULT OPTION TILE (for bottom sheet)
// ─────────────────────────────────────────────────────────────────────────────
class _VaultOptionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String sublabel;
  final Color color;
  final VoidCallback onTap;

  const _VaultOptionTile({required this.icon, required this.label, required this.sublabel, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Row(children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 15, color: _textDark)),
            Text(sublabel, style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
          ])),
          Icon(Icons.chevron_right_rounded, color: color),
        ]),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ANIMATED PROOF CARD WRAPPER
// ─────────────────────────────────────────────────────────────────────────────
class _AnimatedProofCard extends StatefulWidget {
  final VaultProof proof;
  final int index;
  final String Function(DateTime) formatDate;
  final VoidCallback onDelete;
  final VoidCallback onFlag;
  final VoidCallback onTap;

  const _AnimatedProofCard({
    required this.proof,
    required this.index,
    required this.formatDate,
    required this.onDelete,
    required this.onFlag,
    required this.onTap,
  });

  @override
  State<_AnimatedProofCard> createState() => _AnimatedProofCardState();
}

class _AnimatedProofCardState extends State<_AnimatedProofCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _opacity = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    Future.delayed(Duration(milliseconds: widget.index * 60), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _slide,
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(20),
          child: _ProofCard(
            proof: widget.proof,
            formatDate: widget.formatDate,
            onDelete: widget.onDelete,
            onFlag: widget.onFlag,
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PROOF CARD
// ─────────────────────────────────────────────────────────────────────────────
class _ProofCard extends StatelessWidget {
  final VaultProof proof;
  final String Function(DateTime) formatDate;
  final VoidCallback onDelete;
  final VoidCallback onFlag;

  const _ProofCard({required this.proof, required this.formatDate, required this.onDelete, required this.onFlag});

  @override
  Widget build(BuildContext context) {
    final bool isImage = (proof.type == VaultProofType.screenshot || proof.type == VaultProofType.photo) && proof.file != null;
    final color = proof.type.color;

    return Container(
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(20),
        border: proof.isFlagged ? Border.all(color: Colors.red, width: 2) : Border.all(color: Colors.grey.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isImage)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Image.file(proof.file!, height: 160, width: double.infinity, fit: BoxFit.cover),
            ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Icon(proof.type.icon, color: color, size: 14),
                      const SizedBox(width: 6),
                      Text(proof.type.label, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: color)),
                    ]),
                  ),
                  if (proof.isFlagged) ...[
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(color: Colors.red.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.flag_rounded, color: Colors.red, size: 12),
                        const SizedBox(width: 4),
                        Text("Signalé", style: GoogleFonts.inter(fontSize: 11, color: Colors.red, fontWeight: FontWeight.w600)),
                      ]),
                    ),
                  ],
                  const Spacer(),
                  PopupMenuButton<String>(
                    icon: Icon(Icons.more_vert_rounded, color: _textLight, size: 22),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    onSelected: (v) {
                      if (v == 'flag') onFlag();
                      if (v == 'delete') onDelete();
                    },
                    itemBuilder: (_) => [
                      PopupMenuItem(value: 'flag', child: Row(children: [Icon(Icons.flag_rounded, color: Colors.teal, size: 18), const SizedBox(width: 10), Text(proof.isFlagged ? "Retirer le signalement" : "Marquer comme urgent", style: GoogleFonts.inter())])),
                      PopupMenuItem(value: 'delete', child: Row(children: [const Icon(Icons.delete_rounded, color: Colors.red, size: 18), const SizedBox(width: 10), Text("Supprimer", style: GoogleFonts.inter(color: Colors.red))])),
                    ],
                  ),
                ]),
                const SizedBox(height: 12),
                Text(proof.title, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16, color: _textDark)),
                if (proof.description.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(proof.description, style: GoogleFonts.inter(fontSize: 14, color: _textLight, height: 1.5), maxLines: 3, overflow: TextOverflow.ellipsis),
                ],
                const SizedBox(height: 16),
                Divider(color: Colors.grey.withOpacity(0.1)),
                const SizedBox(height: 12),
                Row(children: [
                  const Icon(Icons.access_time_rounded, size: 14, color: _textLight),
                  const SizedBox(width: 6),
                  Text("Ajouté le ${formatDate(proof.addedAt)}", style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
                ]),
                if (proof.fileSize != null || (proof.fileName != null && !isImage)) ...[
                  const SizedBox(height: 8),
                  Row(children: [
                    if (proof.fileSize != null) ...[
                      const Icon(Icons.folder_rounded, size: 14, color: _textLight),
                      const SizedBox(width: 6),
                      Text(proof.fileSize!, style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
                      const SizedBox(width: 16),
                    ],
                    if (proof.fileName != null && !isImage) ...[
                      const Icon(Icons.attach_file_rounded, size: 14, color: _textLight),
                      const SizedBox(width: 6),
                      Expanded(child: Text(proof.fileName!, style: GoogleFonts.inter(fontSize: 12, color: _textLight), overflow: TextOverflow.ellipsis)),
                    ],
                  ]),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
