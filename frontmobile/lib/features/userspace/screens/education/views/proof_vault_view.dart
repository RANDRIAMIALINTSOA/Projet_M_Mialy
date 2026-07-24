import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../edu_nav.dart';
import '../edu_data.dart';
import '../education_content.dart';

class ProofVaultView extends StatefulWidget {
  final ModuleData module;
  const ProofVaultView({super.key, required this.module});

  @override
  State<ProofVaultView> createState() => _ProofVaultViewState();
}

class _ProofVaultViewState extends State<ProofVaultView> {
  int _step = 0; // 0: idle, 1: processing, 2: done

  void _startUpload() {
    setState(() => _step = 1);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _step = 2);
    });
  }

  void _finish() {
    final idx = EduData.modules.indexWhere((m) => m.id == widget.module.id);
    if (idx + 1 > unlockedLevel.value - 1) unlockedLevel.value = idx + 2;
    EduNav.pop();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(40, 36, 40, 40),
      child: Column(
        children: [
          _BreadcrumbTest(moduleTitle: widget.module.title, testLabel: 'Coffre de Preuve'),
          const SizedBox(height: 32),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Column(
                children: [
                  // Header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [kPrimary, kAccent]),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(16)),
                          child: const Icon(Icons.inventory_2_rounded, color: Colors.white, size: 32),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Coffre de Preuve', style: GoogleFonts.outfit(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 6),
                              Text('En cas de cyberharcèlement, conservez vos preuves de façon sécurisée et horodatée.', style: GoogleFonts.inter(color: Colors.white.withOpacity(0.9), fontSize: 14, height: 1.5)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Interactive zone
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 16)],
                    ),
                    child: _step == 0 ? _buildUpload() : _step == 1 ? _buildProcessing() : _buildSuccess(),
                  ),

                  if (_step == 2) ...[
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _finish,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimary,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: Text('Terminer le test et continuer →', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpload() {
    return Column(
      children: [
        const Icon(Icons.cloud_upload_rounded, size: 56, color: kPrimary),
        const SizedBox(height: 16),
        Text('Tester le dépôt d\'une preuve', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: kDark)),
        const SizedBox(height: 8),
        Text('Cliquez sur le bouton ci-dessous pour tester l\'import sécurisé d\'une capture d\'écran dans votre Coffre de Preuve.', style: GoogleFonts.inter(fontSize: 14, color: kMuted, height: 1.6), textAlign: TextAlign.center),
        const SizedBox(height: 28),
        OutlinedButton.icon(
          onPressed: _startUpload,
          icon: const Icon(Icons.upload_file_rounded),
          label: const Text('Importer une preuve'),
          style: OutlinedButton.styleFrom(
            foregroundColor: kPrimary,
            side: const BorderSide(color: kPrimary),
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
        ),
      ],
    );
  }

  Widget _buildProcessing() {
    return Column(
      children: [
        const CircularProgressIndicator(color: kPrimary),
        const SizedBox(height: 20),
        Text('Sécurisation de la preuve...', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: kDark)),
        const SizedBox(height: 8),
        Text('Cryptage et horodatage certifié en cours.', style: GoogleFonts.inter(fontSize: 14, color: kMuted)),
      ],
    );
  }

  Widget _buildSuccess() {
    return Column(
      children: [
        const Icon(Icons.verified_user_rounded, size: 64, color: Colors.green),
        const SizedBox(height: 16),
        Text('Preuve sécurisée !', style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green[700]!)),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.withOpacity(0.15))),
          child: Row(
            children: [
              const Icon(Icons.image_rounded, color: Colors.grey),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('capture_preuve_${DateTime.now().millisecondsSinceEpoch}.png', style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: kDark, fontSize: 13)),
                    Text('Horodaté le ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year} — Certifié inaltérable', style: GoogleFonts.inter(fontSize: 12, color: kMuted)),
                  ],
                ),
              ),
              const Icon(Icons.lock_rounded, color: Colors.green, size: 18),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text('Cette preuve possède une empreinte numérique certifiée. Elle peut être présentée aux autorités si nécessaire.', style: GoogleFonts.inter(fontSize: 13, color: kMuted, height: 1.6), textAlign: TextAlign.center),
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
      child: Row(
        children: [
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
        ],
      ),
    );
  }
}
