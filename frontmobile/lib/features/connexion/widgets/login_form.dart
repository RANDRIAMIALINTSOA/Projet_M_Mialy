import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../features/userspace/screens/user_main_screen.dart';
import '../../../features/adminSpace/screens/admin_main_screen.dart';

class LoginForm extends StatefulWidget {
  final VoidCallback onToggle;

  const LoginForm({super.key, required this.onToggle});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  void _handleLogin() {
    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();

    if (email == 'user@gmail.com' && password == 'azerty') {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const UserMainScreen(initialIsValidated: false)),
      );
    } else if (email == 'uservalide@gmail.com' && password == 'azerty') {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const UserMainScreen(initialIsValidated: true)),
      );
    } else if (email == 'admin@gmail.com' && password == 'azerty') {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const AdminMainScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Identifiants incorrects (user@gmail.com, uservalide@gmail.com ou admin@gmail.com)"),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('login_form'),
      children: [
        // Email Field
        _buildInputField(
          controller: _emailController,
          hint: "Adresse Email",
          icon: Icons.alternate_email_rounded,
        ),
        const SizedBox(height: 20),
        
        // Password Field
        _buildInputField(
          controller: _passwordController,
          hint: "Mot de passe",
          icon: Icons.lock_outline_rounded,
          isPassword: true,
          obscure: _obscurePassword,
          onToggleObscure: () => setState(() => _obscurePassword = !_obscurePassword),
        ),
        
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(foregroundColor: AppColors.textLight),
            child: Text(
              "Mot de passe oublié ?",
              style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),
        ),
        const SizedBox(height: 30),

        // Main Login Button
        SizedBox(
          width: double.infinity,
          child: CustomButton(
            text: "Se connecter",
            onPressed: _handleLogin,
          ),
        ),
        const SizedBox(height: 40),
        
        // Social Login Divider
        Row(
          children: [
            const Expanded(child: Divider()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                "ou continuer avec",
                style: GoogleFonts.poppins(color: AppColors.textLight, fontSize: 13),
              ),
            ),
            const Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: 30),

        // Social Buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _SocialButton(
              iconPath: 'assets/icons/google.png',
              onTap: () {},
              icon: Icons.g_mobiledata_rounded,
              color: Colors.red,
            ),
            const SizedBox(width: 25),
            _SocialButton(
              iconPath: 'assets/icons/facebook.png',
              onTap: () {},
              icon: Icons.facebook_rounded,
              color: Colors.blue[800]!,
            ),
          ],
        ),
        const SizedBox(height: 50),

        // Footer Toggle
        GestureDetector(
          onTap: widget.onToggle,
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.poppins(color: AppColors.textLight, fontSize: 14),
              children: [
                const TextSpan(text: "Pas de compte ? "),
                TextSpan(
                  text: "S'inscrire",
                  style: GoogleFonts.poppins(
                    color: AppColors.accentPurple,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isPassword = false,
    bool obscure = false,
    VoidCallback? onToggleObscure,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackground.withOpacity(0.5),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        style: GoogleFonts.poppins(fontSize: 14, color: AppColors.textDark),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.poppins(color: AppColors.textLight.withOpacity(0.5)),
          prefixIcon: Icon(icon, color: AppColors.accentPurple, size: 20),
          suffixIcon: isPassword 
            ? IconButton(
                icon: Icon(obscure ? Icons.visibility_off : Icons.visibility, color: AppColors.textLight, size: 18),
                onPressed: onToggleObscure,
              )
            : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String? iconPath;
  final VoidCallback onTap;

  const _SocialButton({
    required this.icon,
    required this.color,
    this.iconPath,
    required this.onTap,
  });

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
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: Colors.grey.withOpacity(0.1)),
        ),
        child: Icon(icon, color: color, size: 30),
      ),
    );
  }
}

