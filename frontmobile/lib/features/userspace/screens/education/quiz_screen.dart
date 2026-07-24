import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../user_main_screen.dart';
import '../../../../core/theme/app_colors.dart';

const _primary = AppColors.sidebarTop;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;

class QuizScreen extends StatefulWidget {
  final String moduleTitle;
  final List<Map<String, dynamic>> questions;
  final VoidCallback onPassed;

  const QuizScreen({
    super.key,
    required this.moduleTitle,
    required this.questions,
    required this.onPassed,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  int _score = 0;
  bool _showResult = false;
  int? _selectedAnswer;

  void _answerQuestion(int index) {
    setState(() {
      _selectedAnswer = index;
    });

    Future.delayed(const Duration(milliseconds: 600), () {
      if (widget.questions[_currentIndex]['correctAnswer'] == index) {
        _score++;
      }
      
      if (_currentIndex < widget.questions.length - 1) {
        setState(() {
          _currentIndex++;
          _selectedAnswer = null;
        });
      } else {
        setState(() {
          _showResult = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_showResult) {
      return _buildResultScreen();
    }

    final question = widget.questions[_currentIndex];
    final options = question['options'] as List<String>;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5FF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: _textDark),
          onPressed: () => educationSubPage.value = null,
        ),
        title: Text(
          'Évaluation : ${widget.moduleTitle}',
          style: GoogleFonts.outfit(color: _textDark, fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Question ${_currentIndex + 1} / ${widget.questions.length}',
                      style: GoogleFonts.inter(color: _textLight, fontWeight: FontWeight.w600),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: _primary.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                      child: Text('Score : $_score', style: GoogleFonts.inter(color: _primary, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: (_currentIndex + 1) / widget.questions.length,
                  backgroundColor: Colors.grey[200],
                  color: _primary,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(6),
                ),
                const SizedBox(height: 40),
                Text(
                  question['question'] as String,
                  style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: _textDark),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                ...List.generate(options.length, (index) {
                  final isSelected = _selectedAnswer == index;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: InkWell(
                      onTap: _selectedAnswer == null ? () => _answerQuestion(index) : null,
                      borderRadius: BorderRadius.circular(16),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: isSelected ? _primary.withOpacity(0.1) : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: isSelected ? _primary : Colors.grey.withOpacity(0.2), width: isSelected ? 2 : 1),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: isSelected ? _primary : Colors.grey, width: 2),
                                color: isSelected ? _primary : Colors.transparent,
                              ),
                              child: isSelected ? const Icon(Icons.check, size: 16, color: Colors.white) : null,
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                options[index],
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                  color: isSelected ? _primary : _textDark,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultScreen() {
    final passed = _score >= (widget.questions.length / 2).ceil();
    return Scaffold(
      backgroundColor: passed ? const Color(0xFFF0FDF4) : const Color(0xFFFEF2F2),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: passed ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  passed ? Icons.emoji_events_rounded : Icons.sentiment_dissatisfied_rounded,
                  size: 80,
                  color: passed ? Colors.green : Colors.red,
                ),
              ),
              const SizedBox(height: 30),
              Text(
                passed ? 'Félicitations !' : 'Oups, presque...',
                style: GoogleFonts.outfit(fontSize: 32, fontWeight: FontWeight.bold, color: _textDark),
              ),
              const SizedBox(height: 10),
              Text(
                'Vous avez obtenu $_score sur ${widget.questions.length}.',
                style: GoogleFonts.inter(fontSize: 18, color: _textLight),
              ),
              const SizedBox(height: 20),
              if (passed)
                Text(
                  'Vous avez débloqué le module suivant !',
                  style: GoogleFonts.inter(fontSize: 16, color: Colors.green, fontWeight: FontWeight.w600),
                )
              else
                Text(
                  'Vous devez avoir au moins la moyenne pour passer. Révisez et réessayez !',
                  style: GoogleFonts.inter(fontSize: 16, color: Colors.red, fontWeight: FontWeight.w600),
                  textAlign: TextAlign.center,
                ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  if (passed) {
                    widget.onPassed();
                    educationSubPage.value = null;
                  } else {
                    setState(() {
                      _currentIndex = 0;
                      _score = 0;
                      _showResult = false;  
                      _selectedAnswer = null;
                    });
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: passed ? _primary : Colors.red,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: Text(
                  passed ? 'Continuer' : 'Réessayer',
                  style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
              if (passed)
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text('Retourner aux cours', style: GoogleFonts.inter(color: _textLight)),
                )
              else
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text('Quitter', style: GoogleFonts.inter(color: _textLight)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
