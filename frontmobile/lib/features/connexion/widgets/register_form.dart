import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../features/userspace/screens/user_main_screen.dart';

class RegisterForm extends StatefulWidget {
  final VoidCallback onToggle;
  final bool desktopMode;

  const RegisterForm({
    super.key,
    required this.onToggle,
    this.desktopMode = false,
  });

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _nameCtrl     = TextEditingController();
  final _emailCtrl    = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscure      = true;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _register() {
    Navigator.of(context).pushReplacementNamed('/userspace', arguments: {'initialIsValidated': false});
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
        // ── Name ───────────────────────────────────────────────────────────
        _label('Nom complet'),
        const SizedBox(height: 7),
        _field(
          ctrl: _nameCtrl,
          hint: 'John Doe',
          icon: Icons.person_outline_rounded,
        ),
        const SizedBox(height: 16),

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
        const SizedBox(height: 28),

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
                    const TextSpan(text: 'Déjà un compte ? '),
                    TextSpan(
                      text: 'Se connecter',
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
        onTap: _register,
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
            "S'inscrire",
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
            child: _mobileField(ctrl: _nameCtrl, hint: 'Nom complet',
                icon: Icons.person_outline_rounded),
          ),
        ),
        const SizedBox(height: 16),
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
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: SizedBox(
              height: 54,
              child: CustomButton(text: "S'inscrire", onPressed: _register),
            ),
          ),
        ),
        const SizedBox(height: 32),
        Row(children: [
          const Expanded(child: Divider(color: Color(0xFFE5E5E5), thickness: 1)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text("ou s'inscrire avec",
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
                const TextSpan(text: "Déjà un compte ? "),
                TextSpan(
                    text: "Se connecter",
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
