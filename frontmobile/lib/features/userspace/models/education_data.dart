import 'package:flutter/material.dart';

// Decribes the type of functional test linked to a module
enum FunctionalTestType {
  aiScanner,    // Test the AI content analysis (Fake News / IA module)
  vaultTest,    // Test the Proof Vault (Cyberharcèlement module)
  none,
}

class Lesson {
  final String title;
  final String duration;
  final IconData icon;
  final String content;

  Lesson({
    required this.title,
    required this.duration,
    required this.icon,
    required this.content,
  });
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctOptionIndex;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctOptionIndex,
  });
}

class EducationModule {
  final int id;
  final String title;
  final String description;
  final List<Lesson> lessons;
  final List<QuizQuestion> questions;
  final FunctionalTestType functionalTest;
  final String? functionalTestTitle;
  final String? functionalTestDescription;
  bool isLocked;

  EducationModule({
    required this.id,
    required this.title,
    required this.description,
    required this.lessons,
    required this.questions,
    this.functionalTest = FunctionalTestType.none,
    this.functionalTestTitle,
    this.functionalTestDescription,
    this.isLocked = true,
  });
}

final List<EducationModule> mockModules = [
  EducationModule(
    id: 1,
    title: "Commencement & Sécurité",
    description: "Les bases d'une navigation saine et sécurisée sur les réseaux.",
    isLocked: false,
    lessons: [
      Lesson(
        title: "Bienvenue sur SocialWise",
        duration: "2 min",
        icon: Icons.handshake_outlined,
        content: "Bienvenue dans votre parcours de sensibilisation. SocialWise est une plateforme conçue pour vous aider à mieux comprendre les enjeux de la sécurité numérique. Dans ce module, nous allons explorer les bases de la protection en ligne et comment notre IA vous accompagne au quotidien.",
      ),
      Lesson(
        title: "Qu'est-ce que l'IA de modération ?",
        duration: "5 min",
        icon: Icons.psychology_outlined,
        content: "L'intelligence artificielle de SocialWise analyse vos publications en temps réel. Elle ne se contente pas de chercher des mots-clés, elle comprend le contexte, le ton et l'intention pour prévenir le harcèlement et la haine en ligne avant qu'ils ne causent des dommages.",
      ),
    ],
    questions: [
      QuizQuestion(
        question: "Quel est l'objectif principal de SocialWise ?",
        options: ["Vendre vos données", "Sécuriser votre navigation numérique", "Uniquement discuter avec des amis"],
        correctOptionIndex: 1,
      ),
      QuizQuestion(
        question: "Comment fonctionne l'IA de modération ?",
        options: ["Elle bloque tout aléatoirement", "Elle analyse le contexte et l'intention", "Elle ne fait rien"],
        correctOptionIndex: 1,
      ),
    ],
    // No functional test for this intro module
  ),
  EducationModule(
    id: 2,
    title: "Le Cyberharcèlement",
    description: "Reconnaître, prévenir et agir face au harcèlement en ligne.",
    functionalTest: FunctionalTestType.vaultTest,
    functionalTestTitle: "Tester le Coffre de Preuves",
    functionalTestDescription: "Mettez en pratique ce que vous avez appris. Le coffre de preuves vous permet de sauvegarder des captures d'écran de harcèlement en toute sécurité. Essayez-le maintenant.",
    lessons: [
      Lesson(
        title: "Identifier les comportements toxiques",
        duration: "6 min",
        icon: Icons.warning_amber_rounded,
        content: "Le cyberharcèlement peut prendre plusieurs formes : insultes répétées, propagation de rumeurs, exclusion de groupes ou usurpation d'identité. Il est crucial de reconnaître ces signes tôt pour intervenir.",
      ),
      Lesson(
        title: "Comment se protéger ?",
        duration: "4 min",
        icon: Icons.shield_outlined,
        content: "La première barrière est technique : masquez votre profil, utilisez des mots de passe robustes et ne partagez jamais d'informations sensibles. La seconde est humaine : sachez quand bloquer et quand parler à un proche.",
      ),
      Lesson(
        title: "Signaler efficacement",
        duration: "5 min",
        icon: Icons.report_problem_outlined,
        content: "Chaque plateforme offre des outils de signalement. Conservez toujours des preuves (captures d'écran datées) avant de supprimer un contenu abusif. Ces preuves peuvent servir dans une procédure légale.",
      ),
    ],
    questions: [
      QuizQuestion(
        question: "La propagation de rumeurs en ligne est-elle du cyberharcèlement ?",
        options: ["Oui, c'est une forme grave", "Non, c'est juste une blague", "Seulement si c'est répété 100 fois"],
        correctOptionIndex: 0,
      ),
      QuizQuestion(
        question: "Quelle est la première chose à faire en cas de harcèlement ?",
        options: ["Répondre par des insultes", "Garder les preuves et bloquer", "Supprimer son compte immédiatement"],
        correctOptionIndex: 1,
      ),
    ],
  ),
  EducationModule(
    id: 3,
    title: "Données & Vie Privée",
    description: "Maîtrisez votre empreinte numérique et vos informations.",
    lessons: [
      Lesson(
        title: "L'importance de la confidentialité",
        duration: "7 min",
        icon: Icons.lock_person_outlined,
        content: "Vos données sont votre propriété. Chaque photo, chaque commentaire et chaque 'like' contribue à votre empreinte numérique. Apprenez à configurer vos paramètres de confidentialité pour limiter qui peut voir votre contenu.",
      ),
      Lesson(
        title: "Paramétrer vos comptes",
        duration: "5 min",
        icon: Icons.settings_suggest_outlined,
        content: "Examinez régulièrement les applications tierces qui ont accès à votre compte. Révoquez les accès inutiles et utilisez l'authentification à deux facteurs pour protéger votre identité.",
      ),
    ],
    questions: [
      QuizQuestion(
        question: "Qu'est-ce qu'une empreinte numérique ?",
        options: ["La trace laissée sur votre écran", "L'ensemble de vos activités en ligne", "Un fichier protégé par mot de passe"],
        correctOptionIndex: 1,
      ),
    ],
  ),
  EducationModule(
    id: 4,
    title: "Fake News & Désinformation",
    description: "Développez votre esprit critique face aux contenus viraux.",
    functionalTest: FunctionalTestType.aiScanner,
    functionalTestTitle: "Tester l'Analyse IA",
    functionalTestDescription: "Mettez en pratique votre sens critique. Soumettez un texte à notre modèle d'IA et observez comment il détecte les contenus potentiellement trompeurs ou dangereux.",
    lessons: [
      Lesson(
        title: "Vérifier ses sources",
        duration: "8 min",
        icon: Icons.search_rounded,
        content: "Avant de partager, posez-vous trois questions : Qui est l'auteur ? Quel est le but de ce message ? L'information est-elle confirmée par un média de confiance ? Des sites comme AFP Factuel ou France24 Les Observateurs sont vos alliés.",
      ),
      Lesson(
        title: "Les mécanismes des Fake News",
        duration: "6 min",
        icon: Icons.newspaper_rounded,
        content: "Les fausses informations jouent sur les émotions (peur, colère, indignation). Méfiez-vous des titres chocs, des images hors-contexte et des statistiques sans source. L'IA de SocialWise analyse ces patterns en temps réel.",
      ),
    ],
    questions: [
      QuizQuestion(
        question: "Une information virale est-elle forcément vraie ?",
        options: ["Oui, tout le monde la partage", "Non, la viralité ne garantit pas la vérité", "Seulement si elle a plus de 1000 likes"],
        correctOptionIndex: 1,
      ),
      QuizQuestion(
        question: "Sur quoi jouent principalement les fake news ?",
        options: ["La logique et le raisonnement", "Sur les émotions (peur, colère)", "Elles ne jouent sur rien de particulier"],
        correctOptionIndex: 1,
      ),
    ],
  ),
  EducationModule(
    id: 5,
    title: "Culture Numérique Positive",
    description: "Contribuez à un environnement web bienveillant.",
    lessons: [
      Lesson(
        title: "L'empathie numérique",
        duration: "5 min",
        icon: Icons.favorite_outline_rounded,
        content: "Derrière chaque écran se trouve un humain. L'empathie numérique consiste à réfléchir avant de taper : 'Est-ce que je dirais cela en face de cette personne ?'. Ce simple réflexe peut transformer radicalement les interactions en ligne.",
      ),
      Lesson(
        title: "Être un allié en ligne",
        duration: "6 min",
        icon: Icons.group_add_outlined,
        content: "Un allié numérique ne reste pas passif face à l'injustice. Soutenir publiquement une victime de harcèlement, partager des ressources bienveillantes ou signaler des contenus abusifs sont des actes simples mais puissants.",
      ),
      Lesson(
        title: "Conclusion du parcours",
        duration: "5 min",
        icon: Icons.emoji_events_outlined,
        content: "Félicitations ! Vous avez terminé le parcours complet SocialWise. Vous possédez maintenant les outils pour naviguer de manière éclairée, sécurisée et bienveillante. La communauté SocialWise compte sur vous pour porter ces valeurs.",
      ),
    ],
    questions: [
      QuizQuestion(
        question: "Qu'est-ce que l'empathie numérique ?",
        options: ["Répondre à tous les messages", "Réfléchir à l'impact de nos mots sur les autres", "Ne jamais utiliser les réseaux sociaux"],
        correctOptionIndex: 1,
      ),
      QuizQuestion(
        question: "Comment agir face à une situation de harcèlement en ligne ?",
        options: ["Ignorer et continuer à scroller", "Soutenir la victime et signaler le contenu", "Partager la publication pour prévenir"],
        correctOptionIndex: 1,
      ),
    ],
  ),
];
