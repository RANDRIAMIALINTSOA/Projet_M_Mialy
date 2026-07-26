import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive.dart';

const _primary = AppColors.sidebarTop;
const _primaryLight = AppColors.sidebarBottom;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;
const _bgColor = AppColors.scaffoldBackground;
const _cardColor = AppColors.cardBackground;
const _success = Color(0xFF10B981);
const _error = Color(0xFFEF4444);
const _warning = Color(0xFFF59E0B);

enum CreationStep { composing, analyzing, success, rejected }

class CreationScreen extends StatefulWidget {
  const CreationScreen({super.key});

  @override
  State<CreationScreen> createState() => _CreationScreenState();
}

class _CreationScreenState extends State<CreationScreen> with SingleTickerProviderStateMixin {
  CreationStep _currentStep = CreationStep.composing;
  final TextEditingController _textController = TextEditingController();
  
  String _proposedCorrection = "";
  List<String> _flaggedWords = [];
  late AnimationController _pulseController;
  
  XFile? _selectedImage;
  final ImagePicker _picker = ImagePicker();
  
  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _textController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _analyzeContent() async {
    if (_textController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Veuillez entrer du texte pour votre publication.', style: GoogleFonts.inter()),
          backgroundColor: _warning,
        )
      );
      return;
    }
    
    setState(() {
      _currentStep = CreationStep.analyzing;
    });

    await Future.delayed(const Duration(seconds: 2)); // Simulate AI analysis

    if (!mounted) return;

    String content = _textController.text.toLowerCase();
    
    // Simple dummy logic for demonstration: flagging specific words
    final badWords = ["arnaque", "violence", "idiot", "fake", "haine", "insulte"];
    _flaggedWords = badWords.where((w) => content.contains(w)).toList();
    
    if (_flaggedWords.isNotEmpty) {
      setState(() {
        _currentStep = CreationStep.rejected;
        
        // Mock correction
        String corrected = _textController.text;
        for (var word in _flaggedWords) {
          corrected = corrected.replaceAll(RegExp(word, caseSensitive: false), '[terme filtré]');
        }
        _proposedCorrection = corrected;
      });
    } else {
      setState(() {
        _currentStep = CreationStep.success;
      });
    }
  }

  void _acceptCorrection() {
    setState(() {
      _textController.text = _proposedCorrection;
      _currentStep = CreationStep.composing;
    });
  }

  void _rejectCorrection() {
    setState(() {
      _currentStep = CreationStep.composing;
    });
  }

  void _publish(String platform) {
     ScaffoldMessenger.of(context).showSnackBar(
       SnackBar(
         content: Row(
           children: [
             const Icon(Icons.check_circle, color: Colors.white),
             const SizedBox(width: 12),
             Expanded(
               child: Text(
                 'Publication envoyée vers $platform avec succès !', 
                 style: GoogleFonts.inter(fontWeight: FontWeight.w500)
               ),
             ),
           ],
         ),
         backgroundColor: _success,
         behavior: SnackBarBehavior.floating,
         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
       )
     );
     // Reset
     setState(() {
       _textController.clear();
       _selectedImage = null;
       _currentStep = CreationStep.composing;
     });
  }

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = image;
      });
    }
  }

  void _showEmojiBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SizedBox(
          height: 300,
          child: EmojiPicker(
            onEmojiSelected: (category, emoji) {
              setState(() {
                _textController.text = _textController.text + emoji.emoji;
              });
            },
          ),
        );
      }
    );
  }

  Widget _buildStepIndicator(bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: isMobile ? 12 : 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildStepDot(isMobile, 0, isMobile ? 'Créer' : 'Création', _currentStep != CreationStep.composing),
          _buildStepLine(0),
          _buildStepDot(isMobile, 1, 'Analyse', _currentStep == CreationStep.success || _currentStep == CreationStep.rejected),
          _buildStepLine(1),
          _buildStepDot(isMobile, 2, 'Publier', _currentStep == CreationStep.success),
        ],
      ),
    );
  }

  Widget _buildStepDot(bool isMobile, int index, String label, bool isCompleted) {
    bool isActive = false;
    if (index == 0 && _currentStep == CreationStep.composing) isActive = true;
    if (index == 1 && _currentStep == CreationStep.analyzing) isActive = true;
    if (index == 2 && _currentStep == CreationStep.success) isActive = true;

    Color color = isCompleted ? _primary : (isActive ? _primaryLight : Colors.grey.withOpacity(0.3));
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: isActive ? [BoxShadow(color: color.withOpacity(0.5), blurRadius: 10)] : null,
          ),
          child: Icon(
            isCompleted ? Icons.check : _getStepIcon(index),
            color: _cardColor,
            size: 16,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: isMobile ? 10 : 12,
            fontWeight: isActive || isCompleted ? FontWeight.w600 : FontWeight.w400,
            color: isActive || isCompleted ? _textDark : _textLight,
          ),
        )
      ],
    );
  }

  IconData _getStepIcon(int index) {
    switch (index) {
      case 0: return Icons.edit;
      case 1: return Icons.smart_toy;
      case 2: return Icons.rocket_launch;
      default: return Icons.circle;
    }
  }

  Widget _buildStepLine(int index) {
    bool isCompleted = false;
    if (index == 0 && _currentStep != CreationStep.composing) isCompleted = true;
    if (index == 1 && (_currentStep == CreationStep.success || _currentStep == CreationStep.rejected)) isCompleted = true;

    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 15),
        alignment: Alignment.topCenter,
        color: isCompleted ? _primary : Colors.grey.withOpacity(0.2),
      ),
    );
  }

  Widget _buildComposingView() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Nouvelle Publication',
            style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: _textDark),
          ),
          const SizedBox(height: 8),
          Text(
            'Rédigez votre contenu. L\'IA de SocialWise l\'analysera avant publication pour s\'assurer qu\'il respecte les normes.',
            style: GoogleFonts.inter(fontSize: 14, color: _textLight),
          ),
          const SizedBox(height: 24),
          if (_selectedImage != null)
            Stack(
              children: [
                Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image: DecorationImage(
                      image: kIsWeb 
                          ? NetworkImage(_selectedImage!.path) as ImageProvider
                          : FileImage(File(_selectedImage!.path)),
                      fit: BoxFit.cover,
                    )
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.white, size: 18),
                      onPressed: () {
                        setState(() {
                          _selectedImage = null;
                        });
                      }
                    ),
                  )
                )
              ]
            ),
          Container(
            decoration: BoxDecoration(
              color: _bgColor,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.grey.withOpacity(0.2)),
            ),
            child: TextField(
              controller: _textController,
              maxLines: 8,
              style: GoogleFonts.inter(fontSize: 15, color: _textDark),
              decoration: InputDecoration(
                hintText: 'Quoi de neuf ? (Essayez de taper "arnaque" ou "fake" pour voir l\'IA en action)',
                hintStyle: GoogleFonts.inter(color: Colors.grey),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(20),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              IconButton(
                onPressed: _pickImage,
                icon: const Icon(Icons.image_outlined, color: _primary),
                tooltip: 'Ajouter une image',
              ),
              IconButton(
                onPressed: _showEmojiBottomSheet,
                icon: const Icon(Icons.tag_faces_rounded, color: _primary),
                tooltip: 'Ajouter un emoji',
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: _analyzeContent,
                icon: const Icon(Icons.auto_awesome, size: 18),
                label: Text('Analyser et Continuer', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildAnalyzingView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                return Transform.scale(
                  scale: 1.0 + (_pulseController.value * 0.1),
                  child: Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _primary.withOpacity(0.1),
                    ),
                    child: const Icon(Icons.smart_toy, size: 60, color: _primary),
                  ),
                );
              },
            ),
            const SizedBox(height: 30),
            Text(
              'Analyse en cours...',
              style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: _textDark),
            ),
            const SizedBox(height: 12),
            Text(
              'Notre IA vérifie la conformité de votre contenu\npour vous protéger des risques.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(fontSize: 15, color: _textLight, height: 1.5),
            ),
            const SizedBox(height: 40),
            const CircularProgressIndicator(color: _primary),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessView() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _success.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(color: _success.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Icon(Icons.check_circle, size: 80, color: _success),
          const SizedBox(height: 20),
          Text(
            'Contenu Conforme !',
            style: GoogleFonts.outfit(fontSize: 26, fontWeight: FontWeight.bold, color: _textDark),
          ),
          const SizedBox(height: 12),
          Text(
            'Votre publication respecte toutes les normes de sécurité.\nVous pouvez maintenant la partager en toute sérénité.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(fontSize: 15, color: _textLight, height: 1.5),
          ),
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: _bgColor,
              borderRadius: BorderRadius.circular(15),
            ),
            width: double.infinity,
            child: Text(
              _textController.text,
              style: GoogleFonts.inter(fontSize: 15, color: _textDark, fontStyle: FontStyle.italic),
            ),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSocialButton('Facebook', Icons.facebook, const Color(0xFF1877F2)),
              const SizedBox(width: 20),
              _buildSocialButton('Instagram', Icons.camera_alt, const Color(0xFFE4405F)),
            ],
          ),
          const SizedBox(height: 20),
          TextButton(
            onPressed: () {
              setState(() {
                _currentStep = CreationStep.composing;
              });
            },
            child: Text('Modifier le contenu', style: GoogleFonts.inter(color: _primary, fontWeight: FontWeight.w600)),
          )
        ],
      ),
    );
  }
  
  Widget _buildSocialButton(String label, IconData icon, Color color) {
    return ElevatedButton.icon(
      onPressed: () => _publish(label),
      icon: Icon(icon, color: _cardColor, size: 20),
      label: Text('Publier sur $label', style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: Colors.white)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
      ),
    );
  }

  Widget _buildRejectedView() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _error.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(color: _error.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _error.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.warning_rounded, size: 30, color: _error),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  'Attention : Contenu risqué',
                  style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: _textDark),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'L\'IA a détecté des termes ou formulations qui pourraient enfreindre les règles de bien-être numérique ou nuire à votre réputation.',
            style: GoogleFonts.inter(fontSize: 15, color: _textLight, height: 1.5),
          ),
          const SizedBox(height: 24),
          Text('Problèmes détectés :', style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16, color: _textDark)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _flaggedWords.map((w) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _error,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(w, style: GoogleFonts.inter(color: _cardColor, fontSize: 13, fontWeight: FontWeight.w600)),
            )).toList(),
          ),
          const SizedBox(height: 30),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: _primary.withOpacity(0.05),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: _primary.withOpacity(0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.auto_fix_high, color: _primary, size: 20),
                    const SizedBox(width: 10),
                    Text('Suggestion de l\'IA', style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: _primary, fontSize: 15)),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  _proposedCorrection,
                  style: GoogleFonts.inter(fontSize: 15, color: _textDark, fontStyle: FontStyle.italic, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: _rejectCorrection,
                child: Text('Ignorer et modifier manuellement', style: GoogleFonts.inter(color: _textLight, fontWeight: FontWeight.w600)),
              ),
              const SizedBox(width: 16),
              ElevatedButton(
                onPressed: _acceptCorrection,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: Text('Accepter la correction', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
              ),
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return SingleChildScrollView(
      padding: context.pagePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(isMobile ? 10 : 12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [_primary, _primaryLight]),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(Icons.create_rounded, color: _cardColor, size: isMobile ? 22 : 28),
              ),
              SizedBox(width: isMobile ? 12 : 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Créer une Publication', style: GoogleFonts.outfit(fontSize: context.titleFontSize, fontWeight: FontWeight.bold, color: _textDark)),
                    Text('Rédigez, analysez et publiez en toute sécurité', style: GoogleFonts.inter(fontSize: context.subtitleFontSize, color: _textLight)),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 8 : 10),
          _buildStepIndicator(isMobile),
          const SizedBox(height: 20),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            transitionBuilder: (Widget child, Animation<double> animation) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(begin: const Offset(0.0, 0.05), end: Offset.zero).animate(animation),
                  child: child,
                ),
              );
            },
            child: KeyedSubtree(
              key: ValueKey<CreationStep>(_currentStep),
              child: _currentStep == CreationStep.composing
                  ? _buildComposingView()
                  : _currentStep == CreationStep.analyzing
                      ? _buildAnalyzingView()
                      : _currentStep == CreationStep.success
                          ? _buildSuccessView()
                          : _buildRejectedView(),
            ),
          ),
        ],
      ),
    );
  }
}
