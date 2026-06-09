import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../models/education_data.dart';
import 'module_details_screen.dart';

class EducationScreen extends StatefulWidget {
  const EducationScreen({super.key});

  @override
  State<EducationScreen> createState() => _EducationScreenState();
}

class _EducationScreenState extends State<EducationScreen> {
  final List<EducationModule> _modules = List.from(mockModules);

  void _unlockNextModule(int currentId) {
    setState(() {
      int nextIndex = _modules.indexWhere((m) => m.id == currentId) + 1;
      if (nextIndex < _modules.length) {
        _modules[nextIndex].isLocked = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: Text(
          "Parcours Éducatif",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: _modules.length,
        itemBuilder: (context, index) {
          final module = _modules[index];
          return _ModuleCard(
            module: module,
            onTap: () {
              if (module.isLocked) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Vous devez valider le module précédent pour débloquer celui-ci."),
                    backgroundColor: Colors.orangeAccent,
                  ),
                );
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ModuleDetailsScreen(
                      module: module,
                      onModuleValidated: () => _unlockNextModule(module.id),
                    ),
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  final EducationModule module;
  final VoidCallback onTap;

  const _ModuleCard({required this.module, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: module.isLocked ? 0.6 : 1.0,
        child: Container(
          margin: const EdgeInsets.only(bottom: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
            border: module.isLocked 
              ? Border.all(color: Colors.grey.withOpacity(0.1))
              : Border.all(color: AppColors.accentPurple.withOpacity(0.1), width: 2),
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: module.isLocked 
                    ? Colors.grey[200] 
                    : AppColors.accentPurple.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  module.isLocked ? Icons.lock_outline_rounded : Icons.menu_book_rounded,
                  color: module.isLocked ? Colors.grey : AppColors.accentPurple,
                  size: 30,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Module ${module.id}",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.accentPurple,
                      ),
                    ),
                    Text(
                      module.title,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                  ],
                ),
              ),
              if (!module.isLocked)
                const Icon(Icons.chevron_right_rounded, color: AppColors.textLight),
            ],
          ),
        ),
      ),
    );
  }
}
