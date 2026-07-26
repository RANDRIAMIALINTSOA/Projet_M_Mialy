import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'lessons/lesson_1_phishing.dart';
import 'lessons/lesson_2_social_engineering.dart';
import 'lessons/lesson_3_passwords.dart';
import 'lessons/lesson_4_fake_news.dart';
import 'lessons/lesson_5_socialwise_ai.dart';
import 'quiz_screen.dart';
import 'education_screen.dart';
import 'proof_vault_test_screen.dart';
import 'ai_analyzer_test_screen.dart';
import '../user_main_screen.dart';
import '../../../../core/theme/app_colors.dart';
import 'edu_data.dart';

const _primary = AppColors.sidebarTop;
const _textDark = AppColors.textDark;
const _textLight = AppColors.textLight;

// ─────────────────────────────────────────────────────────────────────────────
// Données de chaque module
// ─────────────────────────────────────────────────────────────────────────────
class _ModuleConfig {
  final List<Map<String, dynamic>> lessons;
  final List<Map<String, dynamic>>? quizQuestions;
  final _FunctionalTest? functionalTest;
  final int unlocksLevel; // niveau débloqué après succès

  const _ModuleConfig({
    required this.lessons,
    this.quizQuestions,
    this.functionalTest,
    required this.unlocksLevel,
  });
}

class _FunctionalTest {
  final String label;
  final String description;
  final IconData icon;
  final Widget page;

  const _FunctionalTest({
    required this.label,
    required this.description,
    required this.icon,
    required this.page,
  });
}

// ─────────────────────────────────────────────────────────────────────────────
_ModuleConfig _getConfig(String moduleId) {
  switch (moduleId) {
    case 'mod1':
      return _ModuleConfig(
        unlocksLevel: 2,
        lessons: [
          {'title': 'Commencement sur SocialWise', 'desc': 'Prise en main de la plateforme et de ses fonctionnalités.', 'duration': '8 min', 'icon': Icons.rocket_launch_rounded, 'page': const Lesson1PhishingScreen(), 'completed': true},
          {'title': 'Sécurité de votre compte', 'desc': 'Protéger ses accès avec un mot de passe robuste et le 2FA.', 'duration': '10 min', 'icon': Icons.password_rounded, 'page': const Lesson3PasswordsScreen(), 'completed': false},
          {'title': 'Identifier le phishing', 'desc': 'Reconnaître les tentatives d\'hameçonnage par e-mail et SMS.', 'duration': '12 min', 'icon': Icons.phishing_rounded, 'page': const Lesson1PhishingScreen(), 'completed': false},
        ],
        quizQuestions: [
          {
            'question': 'Quel est l\'objectif principal du phishing ?',
            'options': ['Améliorer votre connexion internet', 'Voler vos données personnelles ou bancaires', 'Vous envoyer des publicités ciblées', 'Tester votre antivirus'],
            'correctAnswer': 1,
          },
          {
            'question': 'Quelle est la meilleure pratique pour créer un mot de passe ?',
            'options': ['Utiliser sa date de naissance', 'Utiliser "azerty123"', 'Utiliser une longue phrase avec des caractères spéciaux', 'Écrire le mot de passe sur un Post-it'],
            'correctAnswer': 2,
          },
          {
            'question': 'Que signifie le "2FA" ?',
            'options': ['Deux Fichiers Anonymes', 'Double Authentification (Two-Factor Authentication)', 'Faux Antivirus', 'Formation Avancée'],
            'correctAnswer': 1,
          },
          {
            'question': 'Vous recevez un e-mail vous demandant de "confirmer votre mot de passe". Que faites-vous ?',
            'options': ['Vous répondez avec votre mot de passe', 'Vous cliquez sur le lien fourni', 'Vous ignorez et signalez cet e-mail', 'Vous transférez l\'e-mail à vos amis'],
            'correctAnswer': 2,
          },
        ],
      );

    case 'mod2':
      return _ModuleConfig(
        unlocksLevel: 3,
        lessons: [
          {'title': 'Reconnaître le cyberharcèlement', 'desc': 'Définition, formes et exemples concrets.', 'duration': '10 min', 'icon': Icons.warning_rounded, 'page': const Lesson2SocialEngineeringScreen(), 'completed': false},
          {'title': 'L\'ingénierie sociale', 'desc': 'Comment les manipulateurs exploitent la confiance en ligne.', 'duration': '12 min', 'icon': Icons.psychology_rounded, 'page': const Lesson2SocialEngineeringScreen(), 'completed': false},
          {'title': 'Réagir et se protéger', 'desc': 'Signaler, bloquer et conserver des preuves efficacement.', 'duration': '8 min', 'icon': Icons.shield_rounded, 'page': const Lesson2SocialEngineeringScreen(), 'completed': false},
        ],
        quizQuestions: [
          {
            'question': 'Lequel de ces comportements constitue du cyberharcèlement ?',
            'options': ['Commenter positivement une publication', 'Envoyer des messages menaçants répétés à quelqu\'un', 'Partager une actualité vérifiée', 'Liker une photo'],
            'correctAnswer': 1,
          },
          {
            'question': 'Qu\'est-ce que le "doxing" ?',
            'options': ['Un type de jeu vidéo en ligne', 'La publication malveillante d\'informations personnelles d\'une personne', 'Un logiciel de protection', 'Un réseau social privé'],
            'correctAnswer': 1,
          },
          {
            'question': 'Quelle est la PREMIÈRE chose à faire si vous êtes victime de cyberharcèlement ?',
            'options': ['Répondre aux messages pour vous défendre', 'Supprimer votre compte', 'Faire des captures d\'écran et conserver les preuves', 'Ignorer complètement'],
            'correctAnswer': 2,
          },
          {
            'question': 'L\'ingénierie sociale cible principalement :',
            'options': ['Les serveurs informatiques', 'Les logiciels obsolètes', 'La psychologie et la confiance des personnes', 'Les réseaux Wi-Fi publics'],
            'correctAnswer': 2,
          },
        ],
        functionalTest: const _FunctionalTest(
          label: 'Tester le Coffre de Preuve',
          description: 'Mettez en pratique ce que vous venez d\'apprendre.',
          icon: Icons.inventory_2_rounded,
          page: ProofVaultTestScreen(),
        ),
      );

    case 'mod3':
      return _ModuleConfig(
        unlocksLevel: 4,
        lessons: [
          {'title': 'Vos traces numériques', 'desc': 'Ce que vous laissez sur internet sans le savoir.', 'duration': '10 min', 'icon': Icons.fingerprint_rounded, 'page': const Lesson4FakeNewsScreen(), 'completed': false},
          {'title': 'RGPD et vos droits', 'desc': 'Vos droits légaux sur vos données personnelles en Europe.', 'duration': '15 min', 'icon': Icons.gavel_rounded, 'page': const Lesson4FakeNewsScreen(), 'completed': false},
          {'title': 'Paramètres de confidentialité', 'desc': 'Configurer correctement la vie privée de votre compte.', 'duration': '8 min', 'icon': Icons.tune_rounded, 'page': const Lesson4FakeNewsScreen(), 'completed': false},
        ],
        quizQuestions: [
          {
            'question': 'Qu\'est-ce qu\'un "cookie" dans un contexte web ?',
            'options': ['Un biscuit numérique qui améliore les performances', 'Un petit fichier qui trace votre comportement en ligne', 'Un virus informatique', 'Un type de connexion sécurisée'],
            'correctAnswer': 1,
          },
          {
            'question': 'Le RGPD vous donne le droit de :',
            'options': ['Naviguer sur internet sans publicité', 'Demander la suppression de vos données personnelles', 'Accéder gratuitement à n\'importe quel site', 'Bloquer tous les e-mails indésirables'],
            'correctAnswer': 1,
          },
          {
            'question': 'Quelle est la meilleure pratique pour les permissions d\'une application mobile ?',
            'options': ['Accepter toutes les permissions pour une meilleure expérience', 'Donner uniquement les permissions nécessaires à son fonctionnement', 'Refuser toutes les permissions', 'Les permissions ne sont pas importantes'],
            'correctAnswer': 1,
          },
        ],
      );

    case 'mod4':
      return _ModuleConfig(
        unlocksLevel: 5,
        lessons: [
          {'title': 'Vérifier ses sources', 'desc': 'Méthodes pour valider l\'authenticité d\'une information.', 'duration': '8 min', 'icon': Icons.search_rounded, 'page': const Lesson4FakeNewsScreen(), 'completed': false},
          {'title': 'Les mécanismes des Fake News', 'desc': 'Comment les fausses informations se propagent et pourquoi.', 'duration': '6 min', 'icon': Icons.view_timeline_rounded, 'page': const Lesson4FakeNewsScreen(), 'completed': false},
        ],
        quizQuestions: [
          {
            'question': 'Une information virale est-elle forcément vraie ?',
            'options': ['Oui, tout le monde la partage', 'Non, la viralité ne garantit pas la vérité', 'Seulement si elle a plus de 1000 likes'],
            'correctAnswer': 1,
          },
          {
            'question': 'Sur quoi jouent principalement les fake news ?',
            'options': ['La logique et le raisonnement', 'Sur les émotions (peur, colère)', 'Elles ne jouent sur rien de particulier'],
            'correctAnswer': 1,
          },
          {
            'question': 'Que signifie "vérification par recoupement" ?',
            'options': ['Lire plusieurs fois le même article', 'Confirmer l\'information sur plusieurs sources indépendantes', 'Chercher uniquement sur les réseaux sociaux'],
            'correctAnswer': 1,
          },
          {
            'question': 'Quelle technique permet de vérifier l\'origine d\'une image ?',
            'options': ['La recherche d\'image inversée (TinEye, Google Images)', 'Lire la description de l\'image', 'Demander à l\'auteur du post', 'Compter le nombre de pixels'],
            'correctAnswer': 0,
          },
        ],
        functionalTest: const _FunctionalTest(
          label: 'Tester l\'Analyse IA',
          description: 'Mettez en pratique ce que vous venez d\'apprendre.',
          icon: Icons.auto_awesome_rounded,
          page: AiAnalyzerTestScreen(),
        ),
      );

    default: // mod5
      return _ModuleConfig(
        unlocksLevel: 6,
        lessons: [
          {'title': 'Bien-être numérique', 'desc': 'Gérer son temps d\'écran et trouver l\'équilibre en ligne.', 'duration': '10 min', 'icon': Icons.favorite_rounded, 'page': const Lesson5SocialWiseAiScreen(), 'completed': false},
          {'title': 'Contribution positive', 'desc': 'Comment participer à une communauté numérique saine.', 'duration': '8 min', 'icon': Icons.groups_rounded, 'page': const Lesson5SocialWiseAiScreen(), 'completed': false},
          {'title': 'Votre identité numérique', 'desc': 'Construire et protéger son image en ligne.', 'duration': '12 min', 'icon': Icons.person_pin_rounded, 'page': const Lesson5SocialWiseAiScreen(), 'completed': false},
        ],
        quizQuestions: [
          {
            'question': 'Qu\'est-ce que le FOMO ?',
            'options': ['Un réseau social', 'La peur de rater quelque chose sur les réseaux (Fear Of Missing Out)', 'Un virus informatique', 'Un paramètre de confidentialité'],
            'correctAnswer': 1,
          },
          {
            'question': 'Quelle est une bonne pratique pour votre bien-être numérique ?',
            'options': ['Vérifier son téléphone dès le réveil', 'Désactiver les notifications non-essentielles', 'Augmenter le temps d\'écran le soir', 'Rester connecté 24h/24'],
            'correctAnswer': 1,
          },
          {
            'question': 'Votre "identité numérique" correspond à :',
            'options': ['Votre numéro de sécurité sociale', 'L\'ensemble de vos traces, contenus et comportements en ligne', 'Uniquement votre photo de profil', 'Votre adresse IP'],
            'correctAnswer': 1,
          },
          {
            'question': 'Pour contribuer positivement à une communauté en ligne, il faut :',
            'options': ['Partager uniquement des contenus qui font réagir', 'Rester en ligne le plus longtemps possible', 'Partager des informations vérifiées et respecter les autres', 'Ne jamais commenter les publications'],
            'correctAnswer': 2,
          },
        ],
      );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// L'ÉCRAN PRINCIPAL
// ─────────────────────────────────────────────────────────────────────────────
class ModuleDetailScreen extends StatelessWidget {
  final String title;
  final String category;
  final String moduleId;

  const ModuleDetailScreen({
    super.key,
    required this.title,
    required this.category,
    required this.moduleId,
  });

  @override
  Widget build(BuildContext context) {
    final config = _getConfig(moduleId);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5FF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: _textDark),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          title,
          style: GoogleFonts.outfit(color: _textDark, fontWeight: FontWeight.bold, fontSize: 18),
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (EduData.getById(moduleId)?.imagePath != null) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.asset(
                      EduData.getById(moduleId)!.imagePath,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
                // ── À propos de ce module ──
                Text('À propos de ce module', style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: _textDark)),
                const SizedBox(height: 6),
                Text(_moduleDescription(moduleId), style: GoogleFonts.inter(fontSize: 15, color: _textLight, height: 1.5)),
                const SizedBox(height: 32),

                // ── Cours disponibles ──
                Text('Cours disponibles', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
                const SizedBox(height: 16),
                ...config.lessons.map((lesson) => _buildLessonTile(context, lesson)).toList(),
                const SizedBox(height: 28),

                // ── Passer l'évaluation ──
                if (config.quizQuestions != null)
                  _buildEvaluationButton(context, config),

                // ── Test de fonctionnalité ──
                if (config.functionalTest != null) ...[
                  const SizedBox(height: 32),
                  Text('Test de Fonctionnalité', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
                  const SizedBox(height: 12),
                  _buildFunctionalTestTile(context, config.functionalTest!),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _moduleDescription(String id) {
    switch (id) {
      case 'mod1': return 'Démarrez votre parcours en toute sécurité. Apprenez à protéger votre compte et à identifier les premières menaces en ligne.';
      case 'mod2': return 'Développez votre vigilance face au cyberharcèlement. Comprenez ses mécanismes et apprenez à réagir efficacement.';
      case 'mod3': return 'Prenez le contrôle de vos données personnelles. Comprenez ce que vous partagez et comment vous protéger.';
      case 'mod4': return 'Développez votre esprit critique face aux contenus viraux. Apprenez à distinguer le vrai du faux.';
      default: return 'Adoptez des comportements numériques positifs pour vous et votre communauté. Clôturez votre parcours SocialWise.';
    }
  }

  Widget _buildLessonTile(BuildContext context, Map<String, dynamic> lesson) {
    final isCompleted = lesson['completed'] as bool;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {
          // On navigue vers la leçon en gardant une référence au module actuel
          final currentModule = ModuleDetailScreen(title: title, category: category, moduleId: moduleId);
          final lessonPage = lesson['page'] as Widget;
          // Si c'est un LessonBaseScreen, on passe le parentPage
          educationSubPage.value = lessonPage;
        },
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: isCompleted ? _primary.withOpacity(0.3) : Colors.grey.withOpacity(0.15)),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: const Offset(0, 3))],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(lesson['icon'] as IconData, color: _primary, size: 22),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(lesson['title'] as String, style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.bold, color: _textDark)),
                    const SizedBox(height: 3),
                    Text(lesson['desc'] as String, style: GoogleFonts.inter(fontSize: 13, color: _textLight)),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Row(
                children: [
                  Text(lesson['duration'] as String, style: GoogleFonts.inter(fontSize: 12, color: _textLight, fontWeight: FontWeight.w500)),
                  const SizedBox(width: 8),
                  Icon(Icons.play_circle_filled_rounded, color: _primary, size: 28),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEvaluationButton(BuildContext context, _ModuleConfig config) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          educationSubPage.value = QuizScreen(
            moduleTitle: title,
            questions: config.quizQuestions!,
            onPassed: () {
              globalUnlockedLevel.value = config.unlocksLevel;
              // Retourner à la liste des modules après succès
              educationSubPage.value = null;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Module ${config.unlocksLevel} débloqué !')),
              );
            },
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: _primary,
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 4,
          shadowColor: _primary.withOpacity(0.4),
        ),
        child: Text(
          'Passer l\'Évaluation',
          style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildFunctionalTestTile(BuildContext context, _FunctionalTest test) {
    return InkWell(
      onTap: () => educationSubPage.value = test.page,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _primary.withOpacity(0.2)),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: const Offset(0, 3))],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [_primary, Color(0xFF06B6D4)]),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(test.icon, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(test.label, style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.bold, color: _textDark)),
                  const SizedBox(height: 3),
                  Text(test.description, style: GoogleFonts.inter(fontSize: 13, color: _textLight)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: _primary),
          ],
        ),
      ),
    );
  }
}
