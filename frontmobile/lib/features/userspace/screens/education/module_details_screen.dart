import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../models/education_data.dart';
import 'quiz_screen.dart';
import 'lesson_content_screen.dart';
import 'functional_test_screen.dart';

class ModuleDetailsScreen extends StatelessWidget {
  final EducationModule module;
  final VoidCallback onModuleValidated;

  const ModuleDetailsScreen({
    super.key,
    required this.module,
    required this.onModuleValidated,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: Text(module.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "À propos de ce module",
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              module.description,
              style: GoogleFonts.poppins(color: AppColors.textLight, height: 1.5),
            ),
            const SizedBox(height: 30),
            Text(
              "Cours disponibles",
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 15),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: module.lessons.length,
              itemBuilder: (context, index) {
                final lesson = module.lessons[index];
                return _LessonTile(lesson: lesson);
              },
            ),
            const SizedBox(height: 40),
            CustomButton(
              text: "Passer l'Évaluation",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QuizScreen(
                      module: module,
                      onValidated: onModuleValidated,
                    ),
                  ),
                );
              },
            ),
            if (module.functionalTest != FunctionalTestType.none) ..._buildFunctionalTestCard(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildFunctionalTestCard(BuildContext context) {
    return [
      const SizedBox(height: 30),
      Divider(color: Colors.grey.withOpacity(0.2)),
      const SizedBox(height: 20),
      Row(
        children: [
          const Icon(Icons.science_rounded, color: AppColors.accentPurple, size: 20),
          const SizedBox(width: 8),
          Text(
            "Test de Fonctionnalité",
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16, color: AppColors.textDark),
          ),
        ],
      ),
      const SizedBox(height: 12),
      GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FunctionalTestScreen(module: module),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.accentPurple.withOpacity(0.1),
                AppColors.blobPurple.withOpacity(0.15),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.accentPurple.withOpacity(0.2)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.accentPurple,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(Icons.play_circle_outline_rounded, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      module.functionalTestTitle ?? "Test pratique",
                      style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.textDark),
                    ),
                    Text(
                      "Mettez en pratique ce que vous venez d'apprendre.",
                      style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppColors.accentPurple),
            ],
          ),
        ),
      ),
    ];
  }
}

class _LessonTile extends StatelessWidget {
  final Lesson lesson;
  const _LessonTile({required this.lesson});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LessonContentScreen(lesson: lesson),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.accentPurple.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(lesson.icon, color: AppColors.accentPurple, size: 24),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lesson.title,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    lesson.duration,
                    style: GoogleFonts.poppins(color: AppColors.textLight, fontSize: 12),
                  ),
                ],
              ),
            ),
            const Icon(Icons.play_circle_fill_rounded, color: AppColors.accentPurple),
          ],
        ),
      ),
    );
  }
}
