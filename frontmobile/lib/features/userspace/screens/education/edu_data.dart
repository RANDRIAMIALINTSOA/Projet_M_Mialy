// Données centralisées pour tous les modules éducatifs
class EduData {
  static const List<ModuleData> modules = [
    ModuleData(
      id: 'mod1',
      title: 'Commencement et sécurité',
      category: 'Introduction',
      description: 'Démarrez votre parcours en toute sécurité. Protégez votre compte et identifiez les premières menaces.',
      colorHex: 0xFFFF6B35,
      iconName: 'shield',
      imagePath: 'assets/images/security.png',
      lessons: [
        LessonData('Bienvenue sur SocialWise', 'Prise en main de la plateforme et de ses fonctionnalités.', 8),
        LessonData('Sécurité de votre compte', 'Protégez vos accès avec un mot de passe robuste et le 2FA.', 10),
        LessonData('Identifier le phishing', 'Reconnaître les tentatives d\'hameçonnage par e-mail et SMS.', 12),
      ],
      quizQuestions: [
        QuizQuestion('Quel est l\'objectif principal du phishing ?', ['Améliorer votre connexion', 'Voler vos données personnelles', 'Envoyer des publicités', 'Tester votre antivirus'], 1),
        QuizQuestion('Meilleure pratique pour un mot de passe ?', ['Utiliser sa date de naissance', 'Utiliser "azerty123"', 'Une longue phrase avec caractères spéciaux', 'L\'écrire sur un Post-it'], 2),
        QuizQuestion('Que signifie "2FA" ?', ['Deux Fichiers Anonymes', 'Double Authentification', 'Faux Antivirus', 'Formation Avancée'], 1),
        QuizQuestion('Vous recevez un email demandant votre mot de passe. Que faites-vous ?', ['Vous répondez', 'Vous cliquez sur le lien', 'Vous ignorez et signalez', 'Vous transférez à vos amis'], 2),
      ],
      functionalTest: null,
      unlocksNext: 'mod2',
    ),
    ModuleData(
      id: 'mod2',
      title: 'Le cyberharcèlement',
      category: 'Protection',
      description: 'Comprenez les mécanismes du cyberharcèlement et apprenez à réagir efficacement pour vous protéger.',
      colorHex: 0xFFE53935,
      iconName: 'warning',
      imagePath: 'assets/images/cyberBulluing.jpeg',
      lessons: [
        LessonData('Reconnaître le cyberharcèlement', 'Définition, formes et exemples concrets.', 10),
        LessonData('L\'ingénierie sociale', 'Comment les manipulateurs exploitent la confiance en ligne.', 12),
        LessonData('Réagir et se protéger', 'Signaler, bloquer et conserver des preuves.', 8),
      ],
      quizQuestions: [
        QuizQuestion('Lequel constitue du cyberharcèlement ?', ['Commenter positivement', 'Envoyer des messages menaçants répétés', 'Partager une actualité vérifiée', 'Liker une photo'], 1),
        QuizQuestion('Qu\'est-ce que le "doxing" ?', ['Un jeu vidéo', 'La publication malveillante d\'infos personnelles', 'Un logiciel de protection', 'Un réseau social'], 1),
        QuizQuestion('PREMIÈRE chose à faire si victime de cyberharcèlement ?', ['Répondre pour se défendre', 'Supprimer votre compte', 'Faire des captures d\'écran et garder les preuves', 'Ignorer complètement'], 2),
        QuizQuestion('L\'ingénierie sociale cible principalement :', ['Les serveurs informatiques', 'Les logiciels obsolètes', 'La psychologie et la confiance des personnes', 'Les réseaux Wi-Fi publics'], 2),
      ],
      functionalTest: FunctionalTestData(
        label: 'Tester le Coffre de Preuve',
        description: 'Mettez en pratique la conservation de preuves numériques.',
        type: FunctionalTestType.proofVault,
      ),
      unlocksNext: 'mod3',
    ),
    ModuleData(
      id: 'mod3',
      title: 'Données et vie privée',
      category: 'Confidentialité',
      description: 'Prenez le contrôle de vos données personnelles. Comprenez ce que vous partagez et comment vous protéger.',
      colorHex: 0xFF1E88E5,
      iconName: 'fingerprint',
      imagePath: 'assets/images/dataPrivacy.jpeg',
      lessons: [
        LessonData('Vos traces numériques', 'Ce que vous laissez sur internet sans le savoir.', 10),
        LessonData('RGPD et vos droits', 'Vos droits légaux sur vos données en Europe.', 15),
        LessonData('Paramètres de confidentialité', 'Configurer correctement la vie privée de votre compte.', 8),
      ],
      quizQuestions: [
        QuizQuestion('Qu\'est-ce qu\'un "cookie" ?', ['Un biscuit numérique', 'Un fichier qui trace votre comportement en ligne', 'Un virus', 'Un type de connexion sécurisée'], 1),
        QuizQuestion('Le RGPD vous donne le droit de :', ['Naviguer sans publicité', 'Demander la suppression de vos données', 'Accéder gratuitement à tout site', 'Bloquer tous les e-mails'], 1),
        QuizQuestion('Bonne pratique pour les permissions d\'une app ?', ['Accepter toutes les permissions', 'Donner uniquement les permissions nécessaires', 'Refuser toutes les permissions', 'Les permissions ne sont pas importantes'], 1),
      ],
      functionalTest: null,
      unlocksNext: 'mod4',
    ),
    ModuleData(
      id: 'mod4',
      title: 'Fake news et désinformation',
      category: 'Esprit critique',
      description: 'Développez votre esprit critique face aux contenus viraux. Apprenez à distinguer le vrai du faux.',
      colorHex: 0xFF00897B,
      iconName: 'newspaper',
      imagePath: 'assets/images/FakeNews.jpeg',
      lessons: [
        LessonData('Vérifier ses sources', 'Méthodes pour valider l\'authenticité d\'une information.', 8),
        LessonData('Les mécanismes des Fake News', 'Comment les fausses informations se propagent.', 6),
      ],
      quizQuestions: [
        QuizQuestion('Une information virale est-elle forcément vraie ?', ['Oui, tout le monde la partage', 'Non, la viralité ne garantit pas la vérité', 'Seulement si elle a plus de 1000 likes'], 1),
        QuizQuestion('Sur quoi jouent principalement les fake news ?', ['La logique et le raisonnement', 'Sur les émotions (peur, colère)', 'Elles ne jouent sur rien de particulier'], 1),
        QuizQuestion('Que signifie "vérification par recoupement" ?', ['Lire plusieurs fois le même article', 'Confirmer sur plusieurs sources indépendantes', 'Chercher uniquement sur les réseaux'], 1),
        QuizQuestion('Outil pour vérifier l\'origine d\'une image ?', ['La recherche d\'image inversée (TinEye, Google)', 'Lire la description', 'Demander à l\'auteur', 'Compter les pixels'], 0),
      ],
      functionalTest: FunctionalTestData(
        label: 'Tester l\'Analyse IA',
        description: 'Analysez un texte avec l\'intelligence artificielle SocialWise.',
        type: FunctionalTestType.aiAnalyzer,
      ),
      unlocksNext: 'mod5',
    ),
    ModuleData(
      id: 'mod5',
      title: 'Culture numérique positive',
      category: 'Bien-être',
      description: 'Adoptez des comportements numériques positifs pour vous et votre communauté en ligne.',
      colorHex: 0xFFE91E63,
      iconName: 'favorite',
      imagePath: 'assets/images/cultureNumerique.jpeg',
      lessons: [
        LessonData('Bien-être numérique', 'Gérer son temps d\'écran et trouver l\'équilibre en ligne.', 10),
        LessonData('Contribution positive', 'Participer à une communauté numérique saine.', 8),
        LessonData('Votre identité numérique', 'Construire et protéger son image en ligne.', 12),
      ],
      quizQuestions: [
        QuizQuestion('Qu\'est-ce que le FOMO ?', ['Un réseau social', 'La peur de rater quelque chose sur les réseaux', 'Un virus', 'Un paramètre de confidentialité'], 1),
        QuizQuestion('Bonne pratique pour votre bien-être numérique ?', ['Vérifier son téléphone dès le réveil', 'Désactiver les notifications non-essentielles', 'Augmenter le temps d\'écran le soir', 'Rester connecté 24h/24'], 1),
        QuizQuestion('Votre "identité numérique" correspond à :', ['Votre numéro de sécurité sociale', 'L\'ensemble de vos traces et comportements en ligne', 'Uniquement votre photo de profil', 'Votre adresse IP'], 1),
        QuizQuestion('Pour contribuer positivement en ligne, il faut :', ['Partager des contenus qui font réagir', 'Rester en ligne le plus longtemps possible', 'Partager des informations vérifiées et respecter les autres', 'Ne jamais commenter'], 2),
      ],
      functionalTest: null,
      unlocksNext: null,
    ),
  ];

  static ModuleData? getById(String id) {
    try { return modules.firstWhere((m) => m.id == id); } catch (_) { return null; }
  }
}

class ModuleData {
  final String id;
  final String title;
  final String category;
  final String description;
  final int colorHex;
  final String iconName;
  final String imagePath;
  final List<LessonData> lessons;
  final List<QuizQuestion> quizQuestions;
  final FunctionalTestData? functionalTest;
  final String? unlocksNext;

  const ModuleData({
    required this.id, required this.title, required this.category,
    required this.description, required this.colorHex, required this.iconName,
    required this.imagePath,
    required this.lessons, required this.quizQuestions,
    required this.functionalTest, required this.unlocksNext,
  });
}

class LessonData {
  final String title;
  final String description;
  final int durationMin;
  const LessonData(this.title, this.description, this.durationMin);
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctAnswer;
  const QuizQuestion(this.question, this.options, this.correctAnswer);
}

enum FunctionalTestType { proofVault, aiAnalyzer }

class FunctionalTestData {
  final String label;
  final String description;
  final FunctionalTestType type;
  const FunctionalTestData({required this.label, required this.description, required this.type});
}
