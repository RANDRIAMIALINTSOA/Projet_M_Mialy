import 'package:flutter/material.dart';
import 'lesson_base_screen.dart';

class Lesson1PhishingScreen extends StatelessWidget {
  const Lesson1PhishingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonBaseScreen(
      title: 'Introduction au Phishing',
      subtitle: 'Les bases de la cyber-fraude • Leçon 1',
      icon: Icons.email_outlined,
      onComplete: () {},
      content: const [
        LessonParagraph('Le phishing, ou hameçonnage, est l\'une des attaques cybernétiques les plus courantes et les plus efficaces. Le principe est simple : un attaquant se fait passer pour une entité de confiance (votre banque, un service public, ou même SocialWise) afin de vous soutirer des informations sensibles (mots de passe, numéros de carte bancaire).'),
        LessonHeading('Comment fonctionne une attaque de phishing ?'),
        LessonParagraph('Généralement, l\'attaque commence par un email, un SMS ou un message sur les réseaux sociaux. Ce message utilise souvent l\'urgence ou la peur pour vous pousser à agir rapidement. Par exemple : "Votre compte sera suspendu dans 24h si vous ne vérifiez pas vos informations."'),
        LessonHighlight(
          title: 'Signes révélateurs d\'un email de phishing',
          text: '1. L\'adresse de l\'expéditeur est étrange (ex: service@paypal-securite-update.com au lieu de service@paypal.com).\n2. Le message contient des fautes d\'orthographe.\n3. On vous demande des informations confidentielles directement.\n4. Le lien pointe vers un site qui ressemble à l\'original mais avec une adresse différente.',
          icon: Icons.warning_amber_rounded,
          color: Colors.teal,
        ),
        LessonHeading('Comment se protéger ?'),
        LessonParagraph('Ne cliquez jamais sur un lien dans un email suspect. Si vous avez un doute, ouvrez votre navigateur et tapez vous-même l\'adresse du site officiel. De plus, ne téléchargez jamais de pièces jointes inattendues, même si l\'expéditeur semble être quelqu\'un que vous connaissez (son compte a pu être piraté).'),
        LessonHighlight(
          title: 'L\'outil d\'Analyse SocialWise',
          text: 'SocialWise intègre un Assistant IA capable de détecter les liens frauduleux. En cas de doute sur un email ou un lien, copiez-le et soumettez-le à notre IA dans la page "Assistant IA". Elle vous dira instantanément si le lien est sécurisé ou s\'il s\'agit d\'une tentative de phishing.',
          icon: Icons.security_rounded,
          color: Color(0xFF2563EB),
        ),
      ],
    );
  }
}
