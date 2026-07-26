import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../widgets/login_form.dart';
import '../widgets/register_form.dart';
import 'landing_screen.dart';

class AuthScreen extends StatefulWidget {
  final bool initialIsLogin;
  const AuthScreen({super.key, this.initialIsLogin = true});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  late bool _isLogin;

  @override
  void initState() {
    super.initState();
    _isLogin = widget.initialIsLogin;
  }

  void _toggleAuth() => setState(() => _isLogin = !_isLogin);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isDesktop = w > 900;
    final isTablet = w > 600 && w <= 900;

    return Scaffold(
      backgroundColor: Colors.white,
      body: isDesktop
          ? _buildDesktopLayout()
          : isTablet
              ? _buildTabletLayout()
              : _buildMobileLayout(),
    );
  }

  // ─────────────────────────────  MOBILE  ──────────────────────────────────
  Widget _buildMobileLayout() {
    return SafeArea(
      child: Stack(
        children: [
          Positioned(
            top: -100, right: -50,
            child: _Blob(color: AppColors.blobPurple.withOpacity(0.12), size: 350),
          ),
          Positioned(
            bottom: -50, left: -100,
            child: _Blob(color: AppColors.blobPink.withOpacity(0.08), size: 400),
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Row(children: [
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.arrow_back_ios_new_rounded,
                        color: AppColors.textDark, size: 20),
                    style: IconButton.styleFrom(
                      minimumSize: const Size(40, 40),
                    ),
                  ),
                ]),
              ),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _buildSharedContent(showLogo: true),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────  TABLET  ──────────────────────────────────
  Widget _buildTabletLayout() {
    return SafeArea(
      child: Stack(
        children: [
          Positioned(
            top: -100, right: -50,
            child: _Blob(color: AppColors.blobPurple.withOpacity(0.12), size: 450),
          ),
          Positioned(
            bottom: -50, left: -100,
            child: _Blob(color: AppColors.blobPink.withOpacity(0.08), size: 500),
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(children: [
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.arrow_back_ios_new_rounded,
                        color: AppColors.textDark, size: 20),
                    style: IconButton.styleFrom(
                      minimumSize: const Size(40, 40),
                    ),
                  ),
                ]),
              ),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: _buildSharedContent(showLogo: true),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────  DESKTOP  ─────────────────────────────────
  Widget _buildDesktopLayout() {
    return Row(
      children: [
        // ── LEFT PANEL ────────────────────────────────────────────────────
        Expanded(
          flex: 45,
          child: Container(
            color: Colors.white,
            child: Stack(
              fit: StackFit.expand,   // ← Stack fills the Expanded
              children: [
                // Decorative blobs
                Positioned(
                  top: -80, left: -80,
                  child: _Blob(color: AppColors.blobPurple.withOpacity(0.10), size: 320),
                ),
                Positioned(
                  bottom: -60, right: -60,
                  child: _Blob(color: AppColors.blobPink.withOpacity(0.08), size: 280),
                ),

                // Main content — Positioned.fill so Column gets bounded height
                Positioned.fill(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Logo top-left
                      Padding(
                        padding: const EdgeInsets.fromLTRB(48, 36, 48, 0),
                        child: _buildLogoRow(),
                      ),

                      // Scrollable form — fills remaining space
                      Expanded(
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 420),
                            child: ScrollConfiguration(
                              behavior: ScrollConfiguration.of(context)
                                  .copyWith(scrollbars: false),
                              child: SingleChildScrollView(
                                physics: const BouncingScrollPhysics(),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 24, vertical: 32),
                                child: _buildDesktopForm(),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // ── RIGHT PANEL ───────────────────────────────────────────────────
        Expanded(
          flex: 55,
          child: _buildRightPanel(),
        ),
      ],
    );
  }

  // ─── Logo row ────────────────────────────────────────────────────────────
  Widget _buildLogoRow() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          context.go('/');
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.accentPurple.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.security_rounded,
                  color: AppColors.accentPurple, size: 18),
            ),
            const SizedBox(width: 10),
            Text('SocialWise',
                style: GoogleFonts.outfit(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark)),
          ],
        ),
      ),
    );
  }

  // ─── Desktop form content ────────────────────────────────────────────────
  Widget _buildDesktopForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 350),
          child: Column(
            key: ValueKey(_isLogin),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _isLogin ? 'Bon retour !' : 'Créez un compte',
                style: GoogleFonts.outfit(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                    letterSpacing: -0.5),
              ),
              const SizedBox(height: 8),
              Text(
                _isLogin
                    ? 'Ravi de vous revoir sur SocialWise.\nVeuillez entrer vos informations.'
                    : 'Rejoignez la communauté SocialWise.',
                style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: AppColors.textLight,
                    height: 1.55),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),

        // Social buttons
        Row(
          children: [
            Expanded(child: _SocialBtn(icon: Icons.g_mobiledata_rounded,
                color: const Color(0xFFDB4437), label: 'Google')),
            const SizedBox(width: 12),
            Expanded(child: _SocialBtn(icon: Icons.facebook_rounded,
                color: const Color(0xFF1877F2), label: 'Facebook')),
          ],
        ),
        const SizedBox(height: 22),

        // Divider
        Row(children: [
          const Expanded(child: Divider(color: Color(0xFFE5E5E5), thickness: 1)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text('ou avec votre email',
                style: GoogleFonts.poppins(
                    fontSize: 12, color: AppColors.textLight)),
          ),
          const Expanded(child: Divider(color: Color(0xFFE5E5E5), thickness: 1)),
        ]),
        const SizedBox(height: 22),

        // Form (login or register)
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, anim) => FadeTransition(
            opacity: anim,
            child: SlideTransition(
              position: Tween<Offset>(
                      begin: const Offset(0, 0.06), end: Offset.zero)
                  .animate(anim),
              child: child,
            ),
          ),
          child: _isLogin
              ? LoginForm(key: const ValueKey('lf'), onToggle: _toggleAuth, desktopMode: true)
              : RegisterForm(key: const ValueKey('rf'), onToggle: _toggleAuth, desktopMode: true),
        ),
      ],
    );
  }

  // ─── Right dark panel ─────────────────────────────────────────────────────
  Widget _buildRightPanel() {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Background photo
        Image.asset(
          'assets/images/bg.jpeg',
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF1A1A2E), Color(0xFF2D1B69)],
              ),
            ),
          ),
        ),
        // Dark overlay
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xAA0D0D1A), Color(0x88111122), Color(0xCC0D0D1A)],
            ),
          ),
        ),
        // Text content
        Center(
          child: Padding(
            padding: const EdgeInsets.all(60.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // White brand row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.security_rounded,
                          color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Text('SocialWise',
                        style: GoogleFonts.outfit(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                  ],
                ),
                const SizedBox(height: 44),

                Text(
                  'Gérez votre présence\nsociale intelligemment.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -0.5,
                      height: 1.2),
                ),
                const SizedBox(height: 18),

                Text(
                  'Analysez, optimisez et protégez\nvotre impact sur les réseaux sociaux.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                      fontSize: 14.5,
                      color: Colors.white.withOpacity(0.70),
                      height: 1.65),
                ),
                const SizedBox(height: 40),

                // Feature badges
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  alignment: WrapAlignment.center,
                  children: const [
                    _Badge(icon: Icons.psychology_rounded, label: 'Analyse IA'),
                    _Badge(icon: Icons.star_rounded,       label: 'Réputation'),
                    _Badge(icon: Icons.dashboard_rounded,  label: 'Dashboard'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ─── Shared mobile / tablet content ──────────────────────────────────────
  Widget _buildSharedContent({required bool showLogo}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (showLogo) ...[
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
                color: AppColors.accentPurple.withOpacity(0.1),
                shape: BoxShape.circle),
            child: const Icon(Icons.security_rounded,
                color: AppColors.accentPurple, size: 40),
          ),
          const SizedBox(height: 12),
          Text('SocialWise',
              style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
          const SizedBox(height: 24),
        ],
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          child: Column(
            key: ValueKey(_isLogin),
            children: [
              Text(_isLogin ? 'Bon retour !' : 'Créez un compte',
                  style: GoogleFonts.outfit(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark),
                  textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text(
                _isLogin
                    ? 'Ravi de vous revoir sur SocialWise.'
                    : 'Rejoignez la communauté SocialWise.',
                style: GoogleFonts.poppins(
                    fontSize: 14, color: AppColors.textLight),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, anim) => FadeTransition(opacity: anim, child: child),
          child: _isLogin
              ? LoginForm(key: const ValueKey('lf'), onToggle: _toggleAuth)
              : RegisterForm(key: const ValueKey('rf'), onToggle: _toggleAuth),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

// ─── Social button (desktop) ─────────────────────────────────────────────────
class _SocialBtn extends StatefulWidget {
  final IconData icon;
  final Color color;
  final String label;
  const _SocialBtn({required this.icon, required this.color, required this.label});

  @override
  State<_SocialBtn> createState() => _SocialBtnState();
}

class _SocialBtnState extends State<_SocialBtn> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          color: _hovered ? const Color(0xFFF5F5F5) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: _hovered ? const Color(0xFFCCCCCC) : const Color(0xFFE5E5E5),
              width: 1.2),
          boxShadow: _hovered
              ? [BoxShadow(color: Colors.black.withOpacity(0.06),
                  blurRadius: 10, offset: const Offset(0, 4))]
              : [],
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(widget.icon, color: widget.color, size: 22),
          const SizedBox(width: 8),
          Text(widget.label,
              style: GoogleFonts.poppins(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textDark)),
        ]),
      ),
    );
  }
}

// ─── Feature badge (right panel) ─────────────────────────────────────────────
class _Badge extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Badge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.25), width: 1),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: Colors.white.withOpacity(0.9), size: 16),
        const SizedBox(width: 7),
        Text(label,
            style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Colors.white.withOpacity(0.9))),
      ]),
    );
  }
}

// ─── Blob ─────────────────────────────────────────────────────────────────────
class _Blob extends StatelessWidget {
  final Color color;
  final double size;
  const _Blob({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
