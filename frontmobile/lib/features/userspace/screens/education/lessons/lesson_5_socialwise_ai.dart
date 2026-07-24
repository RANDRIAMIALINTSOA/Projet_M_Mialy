import 'package:flutter/material.dart';
import 'lesson_base_screen.dart';

class Lesson5SocialWiseAiScreen extends StatelessWidget {
  const Lesson5SocialWiseAiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonBaseScreen(
      title: 'Bien-être numérique',
      subtitle: 'Culture numérique positive • Leçon 1',
      icon: Icons.favorite_rounded,
      onComplete: () {},
      content: const [
        LessonParagraph('Le numérique fait partie intégrante de nos vies. S\'il apporte d\'immenses bénéfices, une consommation excessive ou non encadrée peut générer du stress, de l\'anxiété, ou un sentiment d\'isolement.'),
        LessonHeading('Qu\'est-ce que le bien-être numérique ?'),
        LessonParagraph('Il s\'agit de trouver un équilibre sain dans l\'utilisation de la technologie. Le but n\'est pas de supprimer les écrans, mais de reprendre le contrôle pour qu\'ils restent un outil et non une contrainte.'),
        LessonHighlight(
          title: 'Le concept du FOMO (Fear Of Missing Out)',
          text: 'C\'est l\'anxiété liée à la peur de rater une information importante sur les réseaux sociaux si l\'on se déconnecte. Ce sentiment pousse à vérifier son téléphone constamment. Pour lutter contre le FOMO, commencez par désactiver les notifications non-essentielles.',
          icon: Icons.notifications_off_rounded,
          color: Colors.teal,
        ),
        LessonHeading('Bonnes pratiques au quotidien'),
        LessonHighlight(
          title: '1. Instaurez des "Zones sans écran"',
          text: 'Par exemple, la chambre à coucher ou la table à manger. Cela favorise le sommeil et les vraies interactions sociales.',
          icon: Icons.bed_rounded,
          color: Colors.teal,
        ),
        LessonHighlight(
          title: '2. Auditez votre temps d\'écran',
          text: 'Utilisez les paramètres de votre téléphone pour voir combien de temps vous passez sur chaque application. Fixez-vous des limites de temps pour les réseaux sociaux les plus chronophages.',
          icon: Icons.timer_rounded,
          color: Colors.blue,
        ),
        LessonHeading('SocialWise et le bien-être'),
        LessonParagraph('L\'algorithme de SocialWise est conçu pour vous informer sans vous rendre dépendant. Nous ne vous bombardons pas de notifications intrusives, et notre priorité reste votre apprentissage et votre sécurité. Prenez le temps de vous déconnecter !'),
      ],
    );
  }
}
