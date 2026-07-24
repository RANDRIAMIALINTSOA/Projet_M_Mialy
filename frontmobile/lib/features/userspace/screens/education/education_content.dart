import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'edu_nav.dart';
import 'edu_data.dart';
import 'views/modules_list_view.dart';
import 'views/module_detail_view.dart';
import 'views/lesson_view.dart';
import 'views/quiz_view.dart';
import 'views/proof_vault_view.dart';
import 'views/ai_analyzer_view.dart';

// Niveau débloqué global (1 = seul mod1 accessible)
final ValueNotifier<int> unlockedLevel = ValueNotifier<int>(1);

const kPrimary = Color(0xFF2563EB);
const kAccent  = Color(0xFF06B6D4);
const kBg      = Color(0xFFF8F5FF);
const kDark    = Color(0xFF1E1E24);
const kMuted   = Color(0xFF6B7280);

/// Widget racine de l'espace éducation — écoute le stack EduNav
/// et affiche la vue correspondante dans le même layout (avec sidebar).
class EducationContent extends StatelessWidget {
  const EducationContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<EduPage>>(
      valueListenable: EduNav.stack,
      builder: (context, stack, _) {
        final page = stack.last;
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: KeyedSubtree(
            key: ValueKey(page.view.name + page.moduleId + page.lessonIndex.toString()),
            child: _buildView(page),
          ),
        );
      },
    );
  }

  Widget _buildView(EduPage page) {
    switch (page.view) {
      case EduView.moduleList:
        return const ModulesListView();
      case EduView.moduleDetail:
        final module = EduData.getById(page.moduleId);
        if (module == null) return const ModulesListView();
        return ModuleDetailView(module: module);
      case EduView.lesson:
        final module = EduData.getById(page.moduleId);
        if (module == null) return const ModulesListView();
        return LessonView(module: module, lessonIndex: page.lessonIndex);
      case EduView.quiz:
        final module = EduData.getById(page.moduleId);
        if (module == null) return const ModulesListView();
        return QuizView(module: module);
      case EduView.functionalTest:
        final module = EduData.getById(page.moduleId);
        if (module == null) return const ModulesListView();
        final testType = module.functionalTest?.type;
        if (testType == FunctionalTestType.proofVault) return ProofVaultView(module: module);
        if (testType == FunctionalTestType.aiAnalyzer) return AiAnalyzerView(module: module);
        return const ModulesListView();
    }
  }
}
