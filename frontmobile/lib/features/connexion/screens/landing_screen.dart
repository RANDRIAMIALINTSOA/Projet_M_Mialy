import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_button.dart';
import 'auth_screen.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background soft gradients/blobs for a modern feel
          Positioned(
            top: -150,
            right: -100,
            child: _Blob(color: AppColors.blobPurple.withOpacity(0.15)),
          ),
          Positioned(
            top: 400,
            left: -150,
            child: _Blob(color: AppColors.blobPink.withOpacity(0.1)),
          ),
          Positioned(
            bottom: -150,
            right: -50,
            child: _Blob(color: AppColors.blobBlue.withOpacity(0.1)),
          ),
          
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // --- Header Component ---
                  _buildHeader(context),

                  // --- Hero Section ---
                  _buildHero(context),

                  // --- Statistics/Impact Section ---
                  _buildImpactStats(),

                  // --- Features/Benefits Section ---
                  _buildFeatures(),

                  // --- How it Works Section ---
                  _buildProcessSteps(),

                  // --- Mission Section ---
                  _buildMission(),

                  // --- Footer ---
                  _buildFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.accentPurple.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.shield_rounded, color: AppColors.accentPurple, size: 24),
              ),
              const SizedBox(width: 10),
              Text(
                "SocialWise",
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AuthScreen(initialIsLogin: true)),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentPurple,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
            child: Text(
              "Connexion",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.accentPurple.withOpacity(0.1),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              "L'IA au service de l'humain",
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.accentPurple,
              ),
            ),
          ),
          const SizedBox(height: 25),
          Text(
            "Réinventons la sécurité sur les réseaux sociaux",
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              "SocialWise utilise l'intelligence artificielle pour filtrer les contenus toxiques et vous éduquer aux bonnes pratiques.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: AppColors.textLight,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 40),
          Hero(
            tag: 'hero-img',
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 300,
                  height: 300,
                  decoration: BoxDecoration(
                    color: AppColors.accentPurple.withOpacity(0.05),
                    shape: BoxShape.circle,
                  ),
                ),
                Image.asset(
                  'assets/images/hero_illustration.png',
                  height: 320,
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ),
          const SizedBox(height: 50),
          SizedBox(
            width: double.infinity,
            child: CustomButton(
              text: "Créer un compte gratuitement",
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AuthScreen(initialIsLogin: false)),
                );
              },
            ),
          ),
          const SizedBox(height: 15),
          Text(
            "Rejoignez plus de 10,000 utilisateurs conscients",
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: AppColors.textLight.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImpactStats() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStatItem("98%", "Contenus sûrs"),
          _buildStatItem("24/7", "Surveillance IA"),
          _buildStatItem("0€", "Coût utilisateur"),
        ],
      ),
    );
  }

  Widget _buildStatItem(String val, String label) {
    return Column(
      children: [
        Text(val, style: GoogleFonts.outfit(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.accentPurple)),
        Text(label, style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight)),
      ],
    );
  }

  Widget _buildFeatures() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackground.withOpacity(0.3),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(50)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionTitle(title: "Nos fonctionnalités Clés"),
          const SizedBox(height: 30),
          const _FeatureItem(
            icon: Icons.auto_graph_rounded,
            title: "Analyse prédictive IA",
            description: "Détecte le sentiment et l'intention avant même que vous ne cliquiez sur 'Publier'.",
            iconColor: Colors.blue,
          ),
          const SizedBox(height: 30),
          const _FeatureItem(
            icon: Icons.vpn_key_rounded,
            title: "Coffre de preuves crypté",
            description: "Gardez une trace indélébile des interactions en cas de harcèlement, stockée de manière sécurisée.",
            iconColor: Colors.indigo,
          ),
          const SizedBox(height: 30),
          const _FeatureItem(
            icon: Icons.verified_user_rounded,
            title: "Certification éducative",
            description: "Passez des tests et validez vos connaissances pour débloquer de nouvelles libertés sur l'app.",
            iconColor: Colors.teal,
          ),
        ],
      ),
    );
  }

  Widget _buildProcessSteps() {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionTitle(title: "Comment ça marche ?"),
          const SizedBox(height: 30),
          _buildStep(1, "Inscription & Évaluation", "Évaluez votre niveau de conscience numérique dès le départ."),
          _buildStep(2, "Apprentissage Continu", "Consultez des modules interactifs pour une navigation saine."),
          _buildStep(3, "Communication Sécurisée", "Publiez l'esprit tranquille grâce à notre protection IA."),
        ],
      ),
    );
  }

  Widget _buildStep(int num, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 15,
            backgroundColor: AppColors.accentPurple,
            child: Text(num.toString(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(desc, style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textLight)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMission() {
    return Container(
      margin: const EdgeInsets.all(25),
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.accentPurple, AppColors.accentPurple.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          const Icon(Icons.favorite_rounded, color: Colors.white, size: 40),
          const SizedBox(height: 20),
          Text(
            "Notre Mission",
            style: GoogleFonts.outfit(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          Text(
            "Donner à chacun le pouvoir de naviguer sur Internet sans crainte, en transformant chaque interaction en une opportunité de croissance.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(color: Colors.white.withOpacity(0.9), fontSize: 14, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
      child: Column(
        children: [
          const Divider(),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSocialIcon(Icons.facebook),
              const SizedBox(width: 20),
              _buildSocialIcon(Icons.camera_alt_outlined),
              const SizedBox(width: 20),
              _buildSocialIcon(Icons.alternate_email_rounded),
            ],
          ),
          const SizedBox(height: 30),
          Text(
            "SocialWise Education System v1.2",
            style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight, fontWeight: FontWeight.w600),
          ),
          Text(
            "© 2026 SocialWise. Conscious Digital Future.",
            style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textLight.withOpacity(0.6)),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 20,
            children: const [
              _FooterLink(text: "Confidentialité"),
              _FooterLink(text: "Conditions"),
              _FooterLink(text: "Support"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackground,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppColors.textLight, size: 20),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.outfit(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 40,
          height: 4,
          decoration: BoxDecoration(
            color: AppColors.accentPurple,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color iconColor;

  const _FeatureItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(icon, color: iconColor, size: 30),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: AppColors.textLight,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String text;
  const _FooterLink({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: 13,
        color: AppColors.textLight,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  final Color color;
  const _Blob({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 450,
      height: 450,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

