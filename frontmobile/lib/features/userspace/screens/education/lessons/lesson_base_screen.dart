import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../user_main_screen.dart';
import '../../../../../core/theme/app_colors.dart';

const _primary = AppColors.sidebarTop;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;

class LessonBaseScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<Widget> content;
  final VoidCallback onComplete;
  final Widget? parentPage;

  const LessonBaseScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.content,
    required this.onComplete,
    this.parentPage,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: _textDark),
          onPressed: () {
            if (parentPage != null) {
              educationSubPage.value = parentPage;
            } else {
              educationSubPage.value = null;
            }
          },
        ),
        title: Text(
          'Cours SocialWise',
          style: GoogleFonts.outfit(color: _textDark, fontWeight: FontWeight.bold, fontSize: 16),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.teal.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.local_fire_department_rounded, color: Colors.teal, size: 16),
                    const SizedBox(width: 4),
                    Text('+50 XP', style: GoogleFonts.inter(color: Colors.teal, fontWeight: FontWeight.bold, fontSize: 12)),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon and Title
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: _primary.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                      child: Icon(icon, color: _primary, size: 32),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(subtitle, style: GoogleFonts.inter(color: _textLight, fontWeight: FontWeight.w600, fontSize: 14)),
                          const SizedBox(height: 4),
                          Text(title, style: GoogleFonts.outfit(color: _textDark, fontWeight: FontWeight.bold, fontSize: 28)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                
                // Actual Content
                ...content,

                const SizedBox(height: 60),
                const Divider(),
                const SizedBox(height: 30),

                // Complete Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      onComplete();
                      if (parentPage != null) {
                        educationSubPage.value = parentPage;
                      } else {
                        educationSubPage.value = null;
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Cours terminé ! Vous avez gagné 50 XP.'), backgroundColor: Colors.green),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primary,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: Text('Terminer et valider le cours', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Widget utilitaire pour afficher des paragraphes de texte
class LessonParagraph extends StatelessWidget {
  final String text;
  const LessonParagraph(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        text,
        style: GoogleFonts.inter(fontSize: 16, color: _textDark, height: 1.6),
      ),
    );
  }
}

// Widget utilitaire pour afficher un sous-titre
class LessonHeading extends StatelessWidget {
  final String text;
  const LessonHeading(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 16),
      child: Text(
        text,
        style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: _textDark),
      ),
    );
  }
}

// Widget utilitaire pour afficher une information mise en avant (ex: Astuce)
class LessonHighlight extends StatelessWidget {
  final String title;
  final String text;
  final IconData icon;
  final Color color;

  const LessonHighlight({
    super.key,
    required this.title,
    required this.text,
    this.icon = Icons.info_outline_rounded,
    this.color = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
                const SizedBox(height: 8),
                Text(text, style: GoogleFonts.inter(fontSize: 15, color: _textDark, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
