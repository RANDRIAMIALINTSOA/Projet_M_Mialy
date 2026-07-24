import 'package:flutter/material.dart';
import 'lesson_base_screen.dart';

class Lesson2SocialEngineeringScreen extends StatelessWidget {
  const Lesson2SocialEngineeringScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonBaseScreen(
      title: 'L\'Ingénierie Sociale',
      subtitle: 'Les bases de la cyber-fraude • Leçon 2',
      icon: Icons.psychology_outlined,
      onComplete: () {},
      content: const [
        LessonParagraph('L\'ingénierie sociale est l\'art de manipuler psychologiquement des personnes pour les amener à accomplir des actions ou à divulguer des informations confidentielles. Contrairement au piratage informatique classique qui exploite des failles logicielles, l\'ingénierie sociale exploite les failles humaines : la confiance, la naïveté, la peur ou l\'avidité.'),
        LessonHeading('Les tactiques courantes'),
        LessonParagraph('Les attaquants recueillent d\'abord des informations sur vous (via vos réseaux sociaux par exemple) pour rendre leur approche crédible. Ils peuvent :'),
        LessonHighlight(
          title: 'Exemples de manipulation',
          text: '- Le Faux Support Technique : Une personne vous appelle en se faisant passer pour Microsoft ou votre fournisseur internet, affirmant que votre ordinateur est infecté.\n- La Fraude au Président : Un escroc se fait passer pour le PDG d\'une entreprise et demande un virement urgent et confidentiel.\n- Le Baiting (L\'appât) : Offrir quelque chose d\'attirant (comme un film gratuit ou un faux concours) pour vous pousser à cliquer sur un lien infecté.',
          icon: Icons.groups_rounded,
          color: Colors.blue,
        ),
        LessonHeading('Comment réagir ?'),
        LessonParagraph('La règle d\'or face à l\'ingénierie sociale est le "Zéro Confiance" (Zero Trust). Si quelqu\'un vous demande des informations sensibles ou une action urgente, prenez le temps de vérifier son identité par un autre canal. Raccrochez et rappelez le numéro officiel de l\'entreprise.'),
        LessonHighlight(
          title: 'Gérez vos données avec SocialWise',
          text: 'Sur SocialWise, vous avez le contrôle total sur vos informations publiques. Dans la section Profil, vous pouvez limiter la visibilité de vos données pour empêcher les attaquants de constituer un profil sur vous. Moins vous exposez de détails personnels, moins l\'ingénierie sociale a de chances de fonctionner.',
          icon: Icons.visibility_off_rounded,
          color: Color(0xFF2563EB),
        ),
      ],
    );
  }
}
