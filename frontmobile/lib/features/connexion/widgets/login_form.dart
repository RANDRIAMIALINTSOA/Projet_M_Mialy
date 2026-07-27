import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../features/userspace/screens/user_main_screen.dart';
import '../../../features/adminSpace/screens/admin_main_screen.dart';

class LoginForm extends StatefulWidget {
  final VoidCallback onToggle;
  final bool desktopMode;

  const LoginForm({
    super.key,
    required this.onToggle,
    this.desktopMode = false,
  });

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _emailCtrl    = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscure      = true;
  bool _rememberMe   = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _login() {
    final email = _emailCtrl.text.trim();
    final pass  = _passwordCtrl.text.trim();

    if (email == 'user@gmail.com' && pass == 'azerty') {
      context.go('/userspace');
    } else if (email == 'uservalide@gmail.com' && pass == 'azerty') {
      context.go('/userspacevalide');
    } else if (email == 'admin@gmail.com' && pass == 'azerty') {
      context.go('/adminspace');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
            "Identifiants incorrects (user@gmail.com, uservalide@gmail.com ou admin@gmail.com)"),
        backgroundColor: Colors.redAccent,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.desktopMode ? _desktop() : _mobile();
  }

  // ════════════════════════════  DESKTOP  ═══════════════════════════════════
  Widget _desktop() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Email ──────────────────────────────────────────────────────────
        _label('Adresse Email'),
        const SizedBox(height: 7),
        _field(
          ctrl: _emailCtrl,
          hint: 'exemple@email.com',
          icon: Icons.alternate_email_rounded,
        ),
        const SizedBox(height: 16),

        // ── Password ───────────────────────────────────────────────────────
        _label('Mot de passe'),
        const SizedBox(height: 7),
        _field(
          ctrl: _passwordCtrl,
          hint: '••••••••',
          icon: Icons.lock_outline_rounded,
          isPassword: true,
          obscure: _obscure,
          onToggle: () => setState(() => _obscure = !_obscure),
        ),
        const SizedBox(height: 12),

        // ── Remember me + Forgot password ─────────────────────────────────
        Row(
          children: [
            // Checkbox
            SizedBox(
              width: 20,
              height: 20,
              child: Checkbox(
                value: _rememberMe,
                onChanged: (v) => setState(() => _rememberMe = v ?? false),
                activeColor: AppColors.accentPurple,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4)),
                side: const BorderSide(color: Color(0xFFCCCCCC), width: 1.5),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
            const SizedBox(width: 8),
            Text('Se souvenir de moi',
                style: GoogleFonts.poppins(
                    fontSize: 12.5, color: AppColors.textLight)),
            const Spacer(),
            GestureDetector(
              onTap: () {},
              child: Text('Mot de passe oublié ?',
                  style: GoogleFonts.poppins(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.accentPurple)),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // ── Gradient button ────────────────────────────────────────────────
        _gradientButton(),
        const SizedBox(height: 20),

        // ── Footer toggle ──────────────────────────────────────────────────
        Center(
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: widget.onToggle,
              child: RichText(
                text: TextSpan(
                  style: GoogleFonts.poppins(
                      fontSize: 13, color: AppColors.textLight),
                  children: [
                    const TextSpan(text: 'Pas encore de compte ? '),
                    TextSpan(
                      text: 'Créer un compte',
                      style: GoogleFonts.poppins(
                          color: AppColors.accentPurple,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _label(String text) => Text(
        text,
        style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark),
      );

  Widget _field({
    required TextEditingController ctrl,
    required String hint,
    required IconData icon,
    bool isPassword = false,
    bool obscure    = false,
    VoidCallback? onToggle,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E2E2), width: 1.2),
      ),
      child: TextField(
        controller: ctrl,
        obscureText: obscure,
        style: GoogleFonts.poppins(fontSize: 13.5, color: AppColors.textDark),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.poppins(
              fontSize: 13.5,
              color: AppColors.textLight.withOpacity(0.45)),
          prefixIcon:
              Icon(icon, color: const Color(0xFFAAAAAA), size: 18),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    obscure
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: AppColors.textLight,
                    size: 18,
                  ),
                  onPressed: onToggle,
                )
              : null,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  Widget _gradientButton() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: _login,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF2563EB), Color(0xFF06B6D4)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                color: AppColors.accentPurple.withOpacity(0.40),
                blurRadius: 18,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            'Se connecter',
            style: GoogleFonts.outfit(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                letterSpacing: 0.3),
          ),
        ),
      ),
    );
  }

  // ════════════════════════════  MOBILE  ════════════════════════════════════
  Widget _mobile() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: _mobileField(ctrl: _emailCtrl, hint: 'Adresse Email',
                icon: Icons.alternate_email_rounded),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: _mobileField(
                ctrl: _passwordCtrl,
                hint: 'Mot de passe',
                icon: Icons.lock_outline_rounded,
                isPassword: true,
                obscure: _obscure,
                onToggle: () => setState(() => _obscure = !_obscure)),
          ),
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              foregroundColor: AppColors.accentPurple,
              padding: EdgeInsets.zero,
            ),
            child: Text('Mot de passe oublié ?',
                style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500)),
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: SizedBox(
              height: 54,
              child: CustomButton(text: 'Se connecter', onPressed: _login),
            ),
          ),
        ),
        const SizedBox(height: 32),
        Row(children: [
          const Expanded(child: Divider(color: Color(0xFFE5E5E5), thickness: 1)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text('ou continuer avec',
                style: GoogleFonts.poppins(
                    color: AppColors.textLight, fontSize: 12)),
          ),
          const Expanded(child: Divider(color: Color(0xFFE5E5E5), thickness: 1)),
        ]),
        const SizedBox(height: 24),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          _MobileSocialBtn(icon: Icons.g_mobiledata_rounded,
              color: const Color(0xFFDB4437), onTap: () {}),
          const SizedBox(width: 25),
          _MobileSocialBtn(icon: Icons.facebook_rounded,
              color: const Color(0xFF1877F2), onTap: () {}),
        ]),
        const SizedBox(height: 32),
        GestureDetector(
          onTap: widget.onToggle,
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: GoogleFonts.poppins(
                  color: AppColors.textLight, fontSize: 14),
              children: [
                const TextSpan(text: "Pas de compte ? "),
                TextSpan(
                    text: "S'inscrire",
                    style: GoogleFonts.poppins(
                        color: AppColors.accentPurple,
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _mobileField({
    required TextEditingController ctrl,
    required String hint,
    required IconData icon,
    bool isPassword = false,
    bool obscure    = false,
    VoidCallback? onToggle,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackground.withOpacity(0.5),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: TextField(
        controller: ctrl,
        obscureText: obscure,
        style: GoogleFonts.poppins(fontSize: 14, color: AppColors.textDark),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.poppins(
              color: AppColors.textLight.withOpacity(0.5)),
          prefixIcon:
              Icon(icon, color: AppColors.accentPurple, size: 20),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    obscure ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.textLight,
                    size: 18,
                  ),
                  onPressed: onToggle,
                )
              : null,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        ),
      ),
    );
  }
}

// ─── Mobile social button ─────────────────────────────────────────────────────
class _MobileSocialBtn extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _MobileSocialBtn(
      {required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04),
              blurRadius: 10, offset: const Offset(0, 4))],
          border: Border.all(color: Colors.grey.withOpacity(0.1)),
        ),
        child: Icon(icon, color: color, size: 30),
      ),
    );
  }
}
