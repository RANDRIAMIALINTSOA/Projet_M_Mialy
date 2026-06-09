import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../models/education_data.dart';
import '../../../connexion/screens/auth_screen.dart';

class QuizScreen extends StatefulWidget {
  final EducationModule module;
  final VoidCallback onValidated;

  const QuizScreen({
    super.key,
    required this.module,
    required this.onValidated,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int? _selectedOptionIndex;
  int _score = 0;
  bool _showResult = false;

  void _submitAnswer() {
    if (_selectedOptionIndex == null) return;

    if (_selectedOptionIndex == widget.module.questions[_currentQuestionIndex].correctOptionIndex) {
      _score++;
    }

    if (_currentQuestionIndex < widget.module.questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedOptionIndex = null;
      });
    } else {
      setState(() {
        _showResult = true;
      });
    }
  }

  void _finishQuiz() {
    if (_score >= widget.module.questions.length / 2) {
      widget.onValidated();
      _showSuccessDialog();
    } else {
      _showFailureDialog();
    }
  }

  void _showSuccessDialog() {
    bool isLastModule = widget.module.id == 5;
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Icon(Icons.check_circle_rounded, color: Colors.green, size: 60),
        content: Text(
          "Félicitations ! Vous avez réussi l'évaluation avec un score de $_score/${widget.module.questions.length}.",
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(),
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () {
                Navigator.pop(context); // Pop Success Dialog
                if (isLastModule) {
                  _showFinalTransitionDialog();
                } else {
                  Navigator.pop(context); // Pop QuizScreen
                  Navigator.pop(context); // Pop ModuleDetails
                }
              },
              child: Text(
                isLastModule ? "Voir mon nouveau statut" : "Continuer",
                style: GoogleFonts.poppins(color: AppColors.accentPurple, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showFinalTransitionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        title: Column(
          children: [
            const Icon(Icons.stars_rounded, color: Colors.orange, size: 60),
            const SizedBox(height: 15),
            Text(
              "Compte Validé !",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Text(
          "Vous avez terminé tout le parcours éducatif. Vous êtes désormais un utilisateur validé !\n\nVeuillez vous reconnecter pour passer à votre nouvel espace.",
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(color: AppColors.textLight, fontSize: 13),
        ),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const AuthScreen()),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentPurple,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: Text("Se reconnecter", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  void _showFailureDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Icon(Icons.error_outline_rounded, color: Colors.red, size: 60),
        content: Text(
          "Votre score ($_score/${widget.module.questions.length}) est insuffisant. Relisez les cours et réessayez !",
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(),
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Réessayer", style: GoogleFonts.poppins(color: AppColors.accentPurple, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.module.questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: Text("Quiz : ${widget.module.title}", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: _showResult ? _buildResultStats() : _buildQuizContent(question),
      ),
    );
  }

  Widget _buildQuizContent(QuizQuestion question) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(
          value: (_currentQuestionIndex + 1) / widget.module.questions.length,
          backgroundColor: Colors.grey[200],
          valueColor: const AlwaysStoppedAnimation(AppColors.accentPurple),
          borderRadius: BorderRadius.circular(10),
        ),
        const SizedBox(height: 30),
        Text(
          "Question ${_currentQuestionIndex + 1}/${widget.module.questions.length}",
          style: GoogleFonts.poppins(color: AppColors.accentPurple, fontWeight: FontWeight.bold, fontSize: 12),
        ),
        const SizedBox(height: 10),
        Text(
          question.question,
          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
        ),
        const SizedBox(height: 30),
        ...List.generate(question.options.length, (index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: GestureDetector(
              onTap: () => setState(() => _selectedOptionIndex = index),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: _selectedOptionIndex == index ? AppColors.accentPurple.withOpacity(0.1) : Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: _selectedOptionIndex == index ? AppColors.accentPurple : Colors.black.withOpacity(0.05),
                    width: 2,
                  ),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 12,
                      backgroundColor: _selectedOptionIndex == index ? AppColors.accentPurple : Colors.grey[200],
                      child: Text(
                        String.fromCharCode(65 + index),
                        style: TextStyle(color: _selectedOptionIndex == index ? Colors.white : Colors.grey, fontSize: 10),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        question.options[index],
                        style: GoogleFonts.poppins(
                          color: _selectedOptionIndex == index ? AppColors.accentPurple : AppColors.textDark,
                          fontWeight: _selectedOptionIndex == index ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
        const Spacer(),
        CustomButton(
          text: _currentQuestionIndex == widget.module.questions.length - 1 ? "Terminer" : "Suivant",
          onPressed: _selectedOptionIndex != null ? _submitAnswer : () {},
        ),
      ],
    );
  }

  Widget _buildResultStats() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Quiz Terminé !", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text("Analyse de vos connaissances en cours...", style: GoogleFonts.poppins(color: AppColors.textLight)),
          const SizedBox(height: 40),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 150,
                height: 150,
                child: CircularProgressIndicator(
                  value: _score / widget.module.questions.length,
                  strokeWidth: 10,
                  backgroundColor: Colors.grey[200],
                  valueColor: const AlwaysStoppedAnimation(AppColors.accentPurple),
                ),
              ),
              Text(
                "${(_score / widget.module.questions.length * 100).toInt()}%",
                style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.accentPurple),
              ),
            ],
          ),
          const SizedBox(height: 50),
          CustomButton(
            text: "Voir le résultat",
            onPressed: _finishQuiz,
          ),
        ],
      ),
    );
  }
}
