import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import 'auth_screen.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  // Palette violette/magenta (cohérente avec l'écran de connexion)
  final Color primary = AppColors.primaryPurple;
  final Color primaryLight = AppColors.blobPurple;
  final Color textDark = AppColors.textDark;
  final Color textLight = AppColors.textLight;
  // getter pour compatibilité avec les anciens usages
  Color get primaryBlue => primary;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 900;
    final isMobile = width < 600;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildNavBar(context, isDesktop, isMobile),
            _buildHeroSection(context, isDesktop, isMobile),
            _buildCompaniesSection(isMobile),
            _buildProblemSection(isDesktop, isMobile),
            _buildSolutionSection(isDesktop, isMobile),
            _buildTestimonialsSection(isDesktop, isMobile),
            _buildFinalCTA(context, isDesktop, isMobile),
            _buildFooter(isDesktop, isMobile),
          ],
        ),
      ),
    );
  }

  Widget _buildNavBar(BuildContext context, bool isDesktop, bool isMobile) {
    return SafeArea(
      child: Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 80, vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.security_rounded, color: primary, size: 20),
                ),
                const SizedBox(width: 10),
                Text(
                  'SocialWise',
                  style: GoogleFonts.outfit(
                    fontSize: isMobile ? 18 : 24,
                    fontWeight: FontWeight.bold,
                    color: textDark,
                  ),
                ),
              ],
            ),
            if (isDesktop)
              Row(
                children: [
                  _navLink('Fonctionnalités'),
                  const SizedBox(width: 40),
                  _navLink('Fonctionnement'),
                  const SizedBox(width: 40),
                  _navLink('À propos'),
                ],
              ),
            Row(
              children: [
                if (!isMobile)
                  OutlinedButton(
                    onPressed: () {
                      context.go('/login');
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFE5E7EB)),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Se connecter',
                      style: GoogleFonts.inter(
                        color: textDark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                if (!isMobile) const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    context.go('/register');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    elevation: 0,
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 16 : 24, 
                      vertical: isMobile ? 12 : 16
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    isMobile ? 'Connexion' : 'S\'inscrire',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _navLink(String title) {
    return Text(
      title,
      style: GoogleFonts.inter(
        fontSize: 16,
        color: textLight,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context, bool isDesktop, bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : (isDesktop ? 80 : 40), 
        vertical: isMobile ? 32 : 60
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFEFEFFE),
            Colors.white,
          ],
        ),
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 5, child: _buildHeroText(context, isDesktop, isMobile)),
                const SizedBox(width: 60),
                Expanded(flex: 5, child: _buildHeroImage(isMobile)),
              ],
            )
          : Column(
              children: [
                _buildHeroText(context, isDesktop, isMobile),
                const SizedBox(height: 32),
                _buildHeroImage(isMobile),
              ],
            ),
    );
  }

  Widget _buildHeroText(BuildContext context, bool isDesktop, bool isMobile) {
    return Column(
      crossAxisAlignment: isDesktop ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: primaryBlue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            'Nouveau : IA CamemBERT Intégrée',
            style: GoogleFonts.inter(
              color: const Color(0xFF0284C7),
              fontWeight: FontWeight.w600,
              fontSize: isMobile ? 12 : 14,
            ),
          ),
        ),
        const SizedBox(height: 20),
        RichText(
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
          text: TextSpan(
            style: GoogleFonts.outfit(
              fontSize: isMobile ? 28 : 48,
              fontWeight: FontWeight.w800,
              color: textDark,
              height: 1.1,
            ),
            children: [
              const TextSpan(text: 'Naviguez sur les réseaux avec '),
              TextSpan(
                text: 'confiance',
                style: TextStyle(color: const Color(0xFF0284C7)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Apprenez les bonnes pratiques numériques, protégez-vous avec notre assistant IA et conservez vos preuves en toute sécurité.',
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: isMobile ? 14 : 17,
            color: textLight,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 24),
        Flex(
          direction: isMobile ? Axis.vertical : Axis.horizontal,
          mainAxisAlignment: isDesktop ? MainAxisAlignment.start : MainAxisAlignment.center,
          children: [
            SizedBox(
              width: isMobile ? double.infinity : null,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushNamed('/register');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary,
                  elevation: isMobile ? 2 : 10,
                  shadowColor: primary.withOpacity(0.3),
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: isMobile ? 14 : 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: Text(
                  'Créer un compte',
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            SizedBox(height: isMobile ? 12 : 0, width: isMobile ? 0 : 16),
            SizedBox(
              width: isMobile ? double.infinity : null,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.of(context).pushNamed('/login');
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFE5E7EB)),
                  backgroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: isMobile ? 14 : 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: Text(
                  'Se connecter',
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    color: textDark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: isDesktop ? MainAxisAlignment.start : MainAxisAlignment.center,
          children: [
            _buildStatItem('100%', 'Sécurisé', isMobile),
            const SizedBox(width: 32),
            _buildStatItem('IA', 'Prédictive', isMobile),
          ],
        ),
      ],
    );
  }

  Widget _buildHeroImage(bool isMobile) {
    return Container(
      height: isMobile ? 220 : 500,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                'assets/images/heroImage.jpeg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            top: isMobile ? 8 : 40,
            left: isMobile ? 8 : -20,
            child: _buildFloatingBadge(Icons.check_circle, 'Contenu validé par l\'IA', isMobile),
          ),
          Positioned(
            bottom: isMobile ? 8 : 40,
            right: isMobile ? 8 : -20,
            child: _buildFloatingBadge(Icons.shield, 'Preuve sauvegardée', isMobile),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String title, String subtitle, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.outfit(
            fontSize: isMobile ? 24 : 32,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
        Text(
          subtitle,
          style: GoogleFonts.inter(
            fontSize: isMobile ? 12 : 14,
            color: textLight,
          ),
        ),
      ],
    );
  }

  Widget _buildFloatingBadge(IconData icon, String text, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 10 : 16, vertical: isMobile ? 6 : 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: const Color(0xFF10B981), size: isMobile ? 14 : 20),
          const SizedBox(width: 6),
          Text(
            text,
            style: GoogleFonts.inter(
              fontSize: isMobile ? 11 : 14,
              fontWeight: FontWeight.w600,
              color: textDark,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompaniesSection(bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: isMobile ? 20 : 40, horizontal: 20),
      color: Colors.white,
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: isMobile ? 30 : 60,
        runSpacing: 20,
        children: [
          _companyLogo('Forbes', isMobile),
          _companyLogo('TechCrunch', isMobile),
          _companyLogo('Wired', isMobile),
          _companyLogo('FastCompany', isMobile),
        ],
      ),
    );
  }

  Widget _companyLogo(String name, bool isMobile) {
    return Text(
      name,
      style: GoogleFonts.outfit(
        fontSize: isMobile ? 18 : 24,
        fontWeight: FontWeight.bold,
        color: Colors.grey.shade400,
      ),
    );
  }

  Widget _buildProblemSection(bool isDesktop, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : (isDesktop ? 80 : 40), 
        vertical: isMobile ? 32 : 80
      ),
      child: Column(
        children: [
          Text(
            'Les réseaux sociaux peuvent être dangereux',
            style: GoogleFonts.outfit(
              fontSize: isMobile ? 22 : 36,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isMobile ? 12 : 16),
          Text(
            'Découvrez comment SocialWise vous protège au quotidien.',
            style: GoogleFonts.inter(
              fontSize: isMobile ? 14 : 18,
              color: textLight,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isMobile ? 24 : 40),
          isDesktop
            ? Row(
                children: [
                  Expanded(child: _buildFeatureCard(isMobile, Icons.warning_amber_rounded, 'Cyberharcèlement', 'Notre IA détecte les comportements toxiques avant qu\'ils ne vous atteignent.')),
                  const SizedBox(width: 24),
                  Expanded(child: _buildFeatureCard(isMobile, Icons.lock_outline_rounded, 'Sécurité des données', 'Vos informations personnelles sont chiffrées et gardées en sécurité.')),
                  const SizedBox(width: 24),
                  Expanded(child: _buildFeatureCard(isMobile, Icons.school_outlined, 'Éducation numérique', 'Apprenez à mieux gérer votre présence en ligne avec nos modules interactifs.')),
                ],
              )
            : Column(
                children: [
                  _buildFeatureCard(isMobile, Icons.warning_amber_rounded, 'Cyberharcèlement', 'Notre IA détecte les comportements toxiques avant qu\'ils ne vous atteignent.'),
                  SizedBox(height: isMobile ? 16 : 24),
                  _buildFeatureCard(isMobile, Icons.lock_outline_rounded, 'Sécurité des données', 'Vos informations personnelles sont chiffrées et gardées en sécurité.'),
                  SizedBox(height: isMobile ? 16 : 24),
                  _buildFeatureCard(isMobile, Icons.school_outlined, 'Éducation numérique', 'Apprenez à mieux gérer votre présence en ligne avec nos modules interactifs.'),
                ],
              ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(bool isMobile, IconData icon, String title, String description) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 20 : 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(isMobile ? 12 : 16),
            decoration: BoxDecoration(
              color: primaryBlue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: primaryBlue, size: isMobile ? 24 : 32),
          ),
          SizedBox(height: isMobile ? 16 : 24),
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: isMobile ? 18 : 22,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
          ),
          SizedBox(height: isMobile ? 8 : 12),
          Text(
            description,
            style: GoogleFonts.inter(
              fontSize: isMobile ? 14 : 16,
              color: textLight,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSolutionSection(bool isDesktop, bool isMobile) {
    final imageWidget = Container(
      height: isMobile ? 200 : 400,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: AssetImage('assets/images/azerty.jpeg'),
          fit: BoxFit.cover,
        ),
      ),
    );

    final textWidget = Column(
      crossAxisAlignment: isDesktop ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Text(
          'La solution tout-en-un pour votre sécurité',
          style: GoogleFonts.outfit(
            fontSize: isMobile ? 22 : 36,
            fontWeight: FontWeight.bold,
            color: textDark,
            height: 1.2,
          ),
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
        ),
        SizedBox(height: isMobile ? 16 : 24),
        Text(
          'SocialWise combine une IA avancée avec des modules d\'éducation pour vous offrir une expérience en ligne sereine.',
          style: GoogleFonts.inter(
            fontSize: isMobile ? 14 : 18,
            color: textLight,
            height: 1.5,
          ),
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
        ),
        SizedBox(height: isMobile ? 24 : 32),
        _buildBulletPoint('Analyse prédictive des messages'),
        SizedBox(height: isMobile ? 12 : 16),
        _buildBulletPoint('Coffre-fort numérique sécurisé'),
        SizedBox(height: isMobile ? 12 : 16),
        _buildBulletPoint('Accompagnement psychologique'),
      ],
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : (isDesktop ? 80 : 40), 
        vertical: isMobile ? 32 : 80
      ),
      color: Colors.white,
      child: isDesktop
          ? Row(
              children: [
                Expanded(child: imageWidget),
                const SizedBox(width: 60),
                Expanded(child: textWidget),
              ],
            )
          : Column(
              children: [
                imageWidget,
                const SizedBox(height: 32),
                textWidget,
              ],
            ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.check_circle_rounded, color: primaryBlue, size: 20),
        const SizedBox(width: 10),
        Flexible(
          child: Text(
            text,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: textDark,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTestimonialsSection(bool isDesktop, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : (isDesktop ? 80 : 40), 
        vertical: isMobile ? 32 : 80
      ),
      child: Column(
        children: [
          Text(
            'Ce que nos utilisateurs disent',
            style: GoogleFonts.outfit(
              fontSize: isMobile ? 22 : 36,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isMobile ? 24 : 40),
          isDesktop
            ? Row(
                children: [
                  Expanded(child: _buildTestimonialCard(isMobile, 'Un outil indispensable', 'SocialWise a changé ma façon d\'utiliser les réseaux sociaux.', 'Marie D.')),
                  const SizedBox(width: 24),
                  Expanded(child: _buildTestimonialCard(isMobile, 'Sécurité avant tout', 'Le coffre-fort numérique est une fonctionnalité incroyable.', 'Thomas L.')),
                  const SizedBox(width: 24),
                  Expanded(child: _buildTestimonialCard(isMobile, 'Très éducatif', 'Les modules d\'apprentissage sont très bien faits et utiles.', 'Sophie M.')),
                ],
              )
            : Column(
                children: [
                  _buildTestimonialCard(isMobile, 'Un outil indispensable', 'SocialWise a changé ma façon d\'utiliser les réseaux sociaux.', 'Marie D.'),
                  SizedBox(height: isMobile ? 16 : 24),
                  _buildTestimonialCard(isMobile, 'Sécurité avant tout', 'Le coffre-fort numérique est une fonctionnalité incroyable.', 'Thomas L.'),
                  SizedBox(height: isMobile ? 16 : 24),
                  _buildTestimonialCard(isMobile, 'Très éducatif', 'Les modules d\'apprentissage sont très bien faits et utiles.', 'Sophie M.'),
                ],
              ),
        ],
      ),
    );
  }

  Widget _buildTestimonialCard(bool isMobile, String title, String content, String author) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 20 : 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(5, (index) => Icon(Icons.star_rounded, color: Colors.cyan, size: isMobile ? 16 : 20)),
          ),
          SizedBox(height: isMobile ? 12 : 16),
          Text(
            title,
            style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: isMobile ? 16 : 18, color: textDark),
          ),
          SizedBox(height: isMobile ? 8 : 12),
          Text(
            content,
            style: GoogleFonts.inter(color: textLight, height: 1.5, fontSize: isMobile ? 13 : 15),
          ),
          SizedBox(height: isMobile ? 16 : 24),
          Text(
            author,
            style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: textDark),
          ),
        ],
      ),
    );
  }

  Widget _buildFinalCTA(BuildContext context, bool isDesktop, bool isMobile) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : (isDesktop ? 80 : 40), 
        vertical: isMobile ? 16 : 40
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40, 
        vertical: isMobile ? 32 : 60
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primary, primaryLight],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(
            'Prêt à naviguer en toute sécurité ?',
            style: GoogleFonts.outfit(
              fontSize: isMobile ? 22 : 40,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isMobile ? 16 : 24),
          Text(
            'Rejoignez des milliers d\'utilisateurs qui font confiance à SocialWise.',
            style: GoogleFonts.inter(
              fontSize: isMobile ? 14 : 18,
              color: Colors.white.withOpacity(0.9),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isMobile ? 24 : 40),
          SizedBox(
            width: isMobile ? double.infinity : null,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushNamed('/register');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: isMobile ? 14 : 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: Text(
                'Commencer maintenant',
                style: GoogleFonts.inter(
                  fontSize: 15,
                  color: primaryBlue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(bool isDesktop, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : (isDesktop ? 80 : 40), 
        vertical: 32
      ),
      color: Colors.white,
      child: !isDesktop
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'SocialWise',
                  style: GoogleFonts.outfit(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Votre partenaire de sécurité numérique.',
                  style: GoogleFonts.inter(color: textLight, fontSize: 13),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 20,
                  runSpacing: 12,
                  children: [
                    _footerLink('Mentions légales'),
                    _footerLink('Confidentialité'),
                    _footerLink('Contact'),
                  ],
                ),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SocialWise',
                      style: GoogleFonts.outfit(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Votre partenaire de sécurité numérique.',
                      style: GoogleFonts.inter(color: textLight),
                    ),
                  ],
                ),
                Row(
                  children: [
                    _footerLink('Mentions légales'),
                    const SizedBox(width: 24),
                    _footerLink('Confidentialité'),
                    const SizedBox(width: 24),
                    _footerLink('Contact'),
                  ],
                )
              ],
            ),
    );
  }

  Widget _footerLink(String text) {
    return Text(
      text,
      style: GoogleFonts.inter(
        color: textLight,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
