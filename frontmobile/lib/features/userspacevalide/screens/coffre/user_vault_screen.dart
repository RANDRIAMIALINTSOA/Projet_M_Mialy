import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import '../../../../core/theme/app_colors.dart';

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
      case VaultProofType.audio: return const Color(0xFFBF360C);
      case VaultProofType.document: return const Color(0xFF6A1B9A);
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

class _UserVaultScreenState extends State<UserVaultScreen>
    with SingleTickerProviderStateMixin {
  final List<VaultProof> _proofs = [];
  late TabController _tabController;
  final _imagePicker = ImagePicker();

  final List<VaultProofType> _tabs = [
    VaultProofType.screenshot,
    VaultProofType.photo,
    VaultProofType.audio,
    VaultProofType.document,
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this); // all + 4 types
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<VaultProof> _filteredProofs(int tabIndex) {
    if (tabIndex == 0) return _proofs;
    return _proofs.where((p) => p.type == _tabs[tabIndex - 1]).toList();
  }

  String _formatDate(DateTime dt) =>
      "${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year} ${dt.hour}h${dt.minute.toString().padLeft(2, '0')}";

  String _fileSizeLabel(File file) {
    final bytes = file.lengthSync();
    if (bytes < 1024) return "$bytes o";
    if (bytes < 1024 * 1024) return "${(bytes / 1024).toStringAsFixed(1)} Ko";
    return "${(bytes / (1024 * 1024)).toStringAsFixed(1)} Mo";
  }

  Future<void> _addScreenshot() async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (image == null) return;
    _showAddProofSheet(File(image.path), VaultProofType.screenshot, p.basename(image.path));
  }

  Future<void> _addPhoto() async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );
    if (image == null) return;
    _showAddProofSheet(File(image.path), VaultProofType.photo, p.basename(image.path));
  }

  Future<void> _addAudio() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.audio);
    if (result == null || result.files.single.path == null) return;
    final file = File(result.files.single.path!);
    _showAddProofSheet(file, VaultProofType.audio, result.files.single.name);
  }

  Future<void> _addDocument() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'txt', 'odt', 'png', 'jpg'],
    );
    if (result == null || result.files.single.path == null) return;
    final file = File(result.files.single.path!);
    _showAddProofSheet(file, VaultProofType.document, result.files.single.name);
  }

  void _showAddProofSheet(File file, VaultProofType type, String fileName) {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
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
                  Text("Documenter la preuve", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textDark)),
                  Text(fileName, style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textLight), overflow: TextOverflow.ellipsis),
                ])),
              ]),
              const SizedBox(height: 20),
              _buildSheetInput(titleCtrl, "Titre de la preuve *", Icons.title_rounded),
              const SizedBox(height: 12),
              _buildSheetInput(descCtrl, "Contexte, date de l'incident, personnes impliquées...", Icons.notes_rounded, maxLines: 4),
              const SizedBox(height: 10),
              Text(
                "💡 Soyez précis : notez la date de l'incident, la plateforme (Instagram, WhatsApp...)\net le nom de l'auteur si vous le connaissez.",
                style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textLight, height: 1.5),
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
                  icon: const Icon(Icons.lock_rounded, color: Colors.white, size: 18),
                  label: Text("Sauvegarder dans le Coffre", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF293241),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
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
        color: AppColors.scaffoldBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: TextField(
        controller: ctrl,
        maxLines: maxLines,
        style: GoogleFonts.poppins(fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.poppins(color: AppColors.textLight, fontSize: 13),
          prefixIcon: Padding(padding: EdgeInsets.only(top: maxLines > 1 ? 12 : 0), child: Icon(icon, color: AppColors.textLight, size: 19)),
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
          Text("${type.label} ajoutée au coffre.", style: GoogleFonts.poppins(color: Colors.white)),
        ]),
        backgroundColor: const Color(0xFF293241),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }

  void _showDeleteConfirm(VaultProof proof) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text("Supprimer cette preuve ?", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        content: Text("Cette action est irréversible. La preuve \"${proof.title}\" sera définitivement supprimée du coffre.", style: GoogleFonts.poppins()),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Annuler", style: GoogleFonts.poppins())),
          TextButton(
            onPressed: () {
              setState(() => _proofs.remove(proof));
              Navigator.pop(ctx);
            },
            child: Text("Supprimer", style: GoogleFonts.poppins(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: const Color(0xFF293241),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF3D5A80), Color(0xFF293241)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(25, 60, 25, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          const Icon(Icons.shield_rounded, color: Colors.white, size: 28),
                          const SizedBox(width: 10),
                          Text("Coffre de Preuves", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22)),
                        ]),
                        const SizedBox(height: 8),
                        Text(
                          "${_proofs.length} preuve${_proofs.length > 1 ? 's' : ''} sécurisée${_proofs.length > 1 ? 's' : ''}",
                          style: GoogleFonts.poppins(color: Colors.white.withOpacity(0.7), fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            bottom: TabBar(
              controller: _tabController,
              isScrollable: true,
              indicatorColor: Colors.white,
              indicatorWeight: 3,
              labelStyle: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12),
              unselectedLabelStyle: GoogleFonts.poppins(fontSize: 12),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white.withOpacity(0.55),
              tabs: const [
                Tab(text: "Tout"),
                Tab(text: "Captures"),
                Tab(text: "Photos"),
                Tab(text: "Audio"),
                Tab(text: "Documents"),
              ],
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: List.generate(5, (tabIndex) {
            final filtered = _filteredProofs(tabIndex);
            if (filtered.isEmpty) return _buildEmptyState(tabIndex);
            return ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: filtered.length,
              itemBuilder: (ctx, i) => _ProofCard(
                proof: filtered[i],
                formatDate: _formatDate,
                onDelete: () => _showDeleteConfirm(filtered[i]),
                onFlag: () => setState(() => filtered[i].isFlagged = !filtered[i].isFlagged),
              ),
            );
          }),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddBottomSheet,
        backgroundColor: const Color(0xFF3D5A80),
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: Text("Ajouter une preuve", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _buildEmptyState(int tabIndex) {
    final labels = ["preuve", "capture d'écran", "photo", "fichier audio", "document"];
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.folder_open_rounded, color: Colors.grey[300], size: 70),
            const SizedBox(height: 20),
            Text("Aucune ${labels[tabIndex]}", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 8),
            Text(
              "Appuyez sur \"Ajouter une preuve\" pour documenter un incident de harcèlement ou de violence.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textLight, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)))),
            const SizedBox(height: 20),
            Text("Ajouter une preuve", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.textDark)),
            const SizedBox(height: 5),
            Text("Quel type de preuve souhaitez-vous documenter ?", style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textLight)),
            const SizedBox(height: 20),
            _VaultOptionTile(icon: Icons.screenshot_monitor_rounded, label: "Capture d'écran (galerie)", sublabel: "Message, commentaire, publication...", color: const Color(0xFF1565C0), onTap: () { Navigator.pop(ctx); _addScreenshot(); }),
            _VaultOptionTile(icon: Icons.camera_alt_rounded, label: "Prendre une photo", sublabel: "Affiche, courrier, écran physique...", color: const Color(0xFF2E7D32), onTap: () { Navigator.pop(ctx); _addPhoto(); }),
            _VaultOptionTile(icon: Icons.mic_rounded, label: "Fichier audio", sublabel: "Voix, vocal WhatsApp, enregistrement...", color: const Color(0xFFBF360C), onTap: () { Navigator.pop(ctx); _addAudio(); }),
            _VaultOptionTile(icon: Icons.description_rounded, label: "Document", sublabel: "PDF, courrier numérique, rapport...", color: const Color(0xFF6A1B9A), onTap: () { Navigator.pop(ctx); _addDocument(); }),
            const SizedBox(height: 10),
          ],
        ),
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
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Row(children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 15),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textDark)),
            Text(sublabel, style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textLight)),
          ])),
          Icon(Icons.chevron_right_rounded, color: color),
        ]),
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
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 6))],
        border: proof.isFlagged ? Border.all(color: Colors.red, width: 2) : Border.all(color: color.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isImage)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
              child: Image.file(proof.file!, height: 180, width: double.infinity, fit: BoxFit.cover),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Icon(proof.type.icon, color: color, size: 13),
                      const SizedBox(width: 5),
                      Text(proof.type.label, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: color)),
                    ]),
                  ),
                  if (proof.isFlagged) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: Colors.red.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.flag_rounded, color: Colors.red, size: 12),
                        const SizedBox(width: 4),
                        Text("Signalé", style: GoogleFonts.poppins(fontSize: 10, color: Colors.red, fontWeight: FontWeight.bold)),
                      ]),
                    ),
                  ],
                  const Spacer(),
                  PopupMenuButton<String>(
                    icon: Icon(Icons.more_vert_rounded, color: AppColors.textLight, size: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    onSelected: (v) {
                      if (v == 'flag') onFlag();
                      if (v == 'delete') onDelete();
                    },
                    itemBuilder: (_) => [
                      PopupMenuItem(value: 'flag', child: Row(children: [Icon(Icons.flag_rounded, color: Colors.orange, size: 18), const SizedBox(width: 10), Text(proof.isFlagged ? "Retirer le signalement" : "Marquer comme urgent", style: GoogleFonts.poppins())])),
                      PopupMenuItem(value: 'delete', child: Row(children: [const Icon(Icons.delete_rounded, color: Colors.red, size: 18), const SizedBox(width: 10), Text("Supprimer", style: GoogleFonts.poppins(color: Colors.red))])),
                    ],
                  ),
                ]),
                const SizedBox(height: 10),
                Text(proof.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textDark)),
                if (proof.description.isNotEmpty) ...[
                  const SizedBox(height: 5),
                  Text(proof.description, style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textLight, height: 1.4), maxLines: 3, overflow: TextOverflow.ellipsis),
                ],
                const SizedBox(height: 12),
                Divider(color: Colors.grey.withOpacity(0.1)),
                const SizedBox(height: 8),
                Row(children: [
                  const Icon(Icons.access_time_rounded, size: 13, color: AppColors.textLight),
                  const SizedBox(width: 4),
                  Text("Ajouté le ${formatDate(proof.addedAt)}", style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textLight)),
                  if (proof.fileSize != null) ...[
                    const SizedBox(width: 12),
                    const Icon(Icons.folder_rounded, size: 13, color: AppColors.textLight),
                    const SizedBox(width: 4),
                    Text(proof.fileSize!, style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textLight)),
                  ],
                ]),
                if (proof.fileName != null && !isImage) ...[
                  const SizedBox(height: 6),
                  Row(children: [
                    const Icon(Icons.attach_file_rounded, size: 13, color: AppColors.textLight),
                    const SizedBox(width: 4),
                    Expanded(child: Text(proof.fileName!, style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textLight), overflow: TextOverflow.ellipsis)),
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
