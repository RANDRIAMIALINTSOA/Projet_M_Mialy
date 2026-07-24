import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'education_screen.dart';
import '../user_main_screen.dart';
import '../../../../core/theme/app_colors.dart';

const _primary = AppColors.sidebarTop;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;

class ProofVaultTestScreen extends StatefulWidget {
  const ProofVaultTestScreen({super.key});

  @override
  State<ProofVaultTestScreen> createState() => _ProofVaultTestScreenState();
}

class _ProofVaultTestScreenState extends State<ProofVaultTestScreen> {
  int _step = 0; // 0: Init, 1: Uploading, 2: Done

  void _simulateUpload() {
    setState(() {
      _step = 1;
    });
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _step = 2;
        });
      }
    });
  }

  void _finishTest() {
    globalUnlockedLevel.value = 3; // Débloque le module 3
    educationSubPage.value = null;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Module 3 débloqué avec succès !')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5FF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: _textDark),
          onPressed: () => educationSubPage.value = null,
        ),
        title: Text(
          'Test de fonctionnalité',
          style: GoogleFonts.outfit(color: _textDark, fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(Icons.inventory_2_rounded, size: 80, color: _primary),
                const SizedBox(height: 24),
                Text(
                  'Le Coffre de Preuve',
                  style: GoogleFonts.outfit(fontSize: 32, fontWeight: FontWeight.bold, color: _textDark),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  'En cas de cyberharcèlement, il est crucial de conserver des preuves. Ce test vous montre comment sécuriser une capture d\'écran dans SocialWise.',
                  style: GoogleFonts.inter(fontSize: 16, color: _textLight, height: 1.5),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                // Interactive Content
                if (_step == 0)
                  _buildUploadBox()
                else if (_step == 1)
                  _buildLoadingState()
                else
                  _buildSuccessState(),

                const Spacer(),

                // Action Button
                if (_step == 2)
                  ElevatedButton(
                    onPressed: _finishTest,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primary,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: Text(
                      'Terminer et continuer',
                      style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUploadBox() {
    return InkWell(
      onTap: _simulateUpload,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _primary.withOpacity(0.3), style: BorderStyle.solid, width: 2),
        ),
        child: Column(
          children: [
            Icon(Icons.cloud_upload_rounded, size: 48, color: _primary.withOpacity(0.5)),
            const SizedBox(height: 16),
            Text(
              'Cliquez ici pour tester l\'import d\'une preuve dans le coffre',
              style: GoogleFonts.inter(color: _primary, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          const CircularProgressIndicator(color: _primary),
          const SizedBox(height: 24),
          Text(
            'Cryptage et horodatage de la preuve en cours...',
            style: GoogleFonts.inter(color: _textLight, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessState() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.green.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          const Icon(Icons.verified_user_rounded, size: 64, color: Colors.green),
          const SizedBox(height: 16),
          Text(
            'Preuve sécurisée !',
            style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.image_rounded, color: Colors.grey),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Capture_ecran_menace.png', style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: _textDark)),
                      Text('Horodaté le ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}', style: GoogleFonts.inter(fontSize: 12, color: _textLight)),
                    ],
                  ),
                ),
                const Icon(Icons.lock_rounded, color: Colors.green, size: 16),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Cette preuve possède désormais une empreinte numérique inaltérable. Vous pourrez l\'utiliser légalement si nécessaire.',
            style: GoogleFonts.inter(fontSize: 14, color: Colors.green[800], height: 1.5),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
